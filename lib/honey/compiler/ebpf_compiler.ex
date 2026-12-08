defmodule Honey.Compiler.EbpfCompiler do
  @moduledoc """
  Pure Elixir eBPF compiler that replaces the need for Makefiles.
  
  This module handles the compilation pipeline:
  1. Clang: Compiles eBPF C code to LLVM IR
  2. LLC: Compiles LLVM IR to eBPF object files
  3. Bpftool: Generates skeleton headers
  4. GCC: Compiles the userspace frontend code with the skeleton
  """

  require Logger
  alias Honey.Utils.Directories
  alias Honey.Utils.Core

  @doc """
  Compiles an eBPF program from source files.
  
  Takes the module's environment and compiles both the eBPF backend 
  and the C frontend code, producing a binary in the bin/ directory.
  """
  def compile(env) do
    mod_name = Core.module_name(env)
    userdir = Directories.userdir(env)
    libsdir = Directories.libsdir()
    privdir = :code.priv_dir(:honey)
    c_boilerplates = Path.join(privdir, "c_boilerplates")

    ensure_directories(userdir)

    with :ok <- compile_bpf_to_llvm(userdir, mod_name, c_boilerplates),
         :ok <- compile_llvm_to_object(userdir, mod_name),
         :ok <- generate_skeleton(userdir, mod_name),
         :ok <- compile_frontend(userdir, mod_name, c_boilerplates, libsdir),
         :ok <- compress_bpf(userdir, mod_name) do
      Logger.info("Successfully compiled eBPF program: #{mod_name}")
      {System.get_env("COMPILE_CMD", "elixir"), 0}
    else
      {:error, step, details} ->
        Logger.error("Compilation failed at #{step}: #{details}")
        {step, 1}
    end
  end

  # Creates required directories: src/, obj/, and bin/
  defp ensure_directories(userdir) do
    File.mkdir_p!(Path.join(userdir, "src"))
    File.mkdir_p!(Path.join(userdir, "obj"))
    File.mkdir_p!(Path.join(userdir, "bin"))
  end

  # Step 1: Compile eBPF C to LLVM IR using clang
  defp compile_bpf_to_llvm(userdir, mod_name, c_boilerplates) do
    src = Path.join(userdir, "src/#{mod_name}.bpf.c")
    ll_output = Path.join(userdir, "obj/#{mod_name}.bpf.ll")
    obj_folder = Path.join(userdir, "obj")

    Logger.info("Compiling eBPF to LLVM: #{mod_name}")

    args = [
      "-S",
      "-target", "bpf",
      "-D__BPF_TRACING__",
      "-I#{obj_folder}",
      "-I#{c_boilerplates}",
      "-O2",
      "-emit-llvm",
      "-c",
      "-g",
      src,
      "-o", ll_output
    ]

    case System.cmd("clang", args, stderr_to_stdout: true) do
      {_output, 0} ->
        Logger.debug("Clang compilation successful")
        :ok

      {error, _code} ->
        {:error, "clang_compilation", "clang failed: #{error}"}
    end
  end

  # Step 2: Compile LLVM IR to eBPF object file using llc
  defp compile_llvm_to_object(userdir, mod_name) do
    ll_file = Path.join(userdir, "obj/#{mod_name}.bpf.ll")
    obj_output = Path.join(userdir, "obj/#{mod_name}.bpf.o")

    Logger.info("Compiling LLVM to eBPF object: #{mod_name}")

    args = [
      "-march=bpf",
      "-filetype=obj",
      "-o", obj_output,
      ll_file
    ]

    case System.cmd("llc", args, stderr_to_stdout: true) do
      {_output, 0} ->
        Logger.debug("LLC compilation successful")
        :ok

      {error, _code} ->
        {:error, "llc_compilation", "llc failed: #{error}"}
    end
  end

  # Step 3: Generate skeleton header using bpftool
  defp generate_skeleton(userdir, mod_name) do
    input = Path.join(userdir, "obj/#{mod_name}.bpf.o")
    output = Path.join(userdir, "obj/#{mod_name}.skel.h")

    Logger.info("Generating skeleton: #{mod_name}")

    args = ["gen", "skeleton", input]

    case System.cmd("bpftool", args, stderr_to_stdout: true) do
      {skeleton_content, 0} ->
        File.write!(output, skeleton_content)
        Logger.debug("Skeleton generation successful")
        :ok

      {error, _code} ->
        {:error, "skeleton_generation", "bpftool failed: #{error}"}
    end
  end

  # Step 4: Compile userspace frontend with gcc
  defp compile_frontend(userdir, mod_name, c_boilerplates, libsdir) do
    src = Path.join(userdir, "src/#{mod_name}.c")
    output = Path.join(userdir, "bin/#{mod_name}")
    obj_folder = Path.join(userdir, "obj")

    Logger.info("Compiling frontend binary: #{mod_name}")

    args = [
      "-I#{obj_folder}",
      "-I#{c_boilerplates}",
      "-I/usr/include",
      "-o", output,
      src,
      "-Wl,-rpath=#{libsdir}",
      "-L/usr/lib/x86_64-linux-gnu",
      "-lbpf",
      "-lelf",
      "-lz"
    ]

    case System.cmd("gcc", args, stderr_to_stdout: true) do
      {_output, 0} ->
        Logger.debug("Frontend compilation successful")
        :ok

      {error, _code} ->
        {:error, "frontend_compilation", "gcc failed: #{error}"}
    end
  end

  # Optional: Compress the eBPF code for analysis
  defp compress_bpf(userdir, mod_name) do
    src = Path.join(userdir, "src/#{mod_name}.bpf.c")
    compress_dir = Path.join(userdir, "compress")
    temp1 = Path.join(compress_dir, "bpf.nocomm.temp.c")
    temp2 = Path.join(compress_dir, "bpf.nospace.temp.c")
    gz_file = Path.join(compress_dir, "bpf.gz")

    File.mkdir_p!(compress_dir)

    # Remove comments
    case System.cmd("gcc", ["-fpreprocessed", "-dD", "-E", "-P", src, "-o", temp1],
           stderr_to_stdout: true) do
      {_output, 0} ->
        # Remove extra spaces
        {_output2, 0} = System.cmd("sed", ["-e", "s/\\s\\s\\s*/ /g", temp1],
          into: File.stream!(temp2), stderr_to_stdout: true)

        # Gzip
        {_output3, 0} = System.cmd("gzip", ["-c", temp2],
          into: File.stream!(gz_file), stderr_to_stdout: true)

        # Cleanup
        File.rm!([temp1, temp2])
        Logger.debug("Compression successful")
        :ok

      {error, _code} ->
        Logger.warning("Compression skipped: #{error}")
        :ok
    end
  end
end
