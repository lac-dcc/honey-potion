defmodule Mix.Tasks.Honey do
  @moduledoc """
  Manage eBPF programs compiled with Honey Potion.

  This task provides commands to install, uninstall, run, and monitor eBPF programs.

  ## Subcommands

  - `mix honey.install` - Install/load an eBPF program into the kernel
  - `mix honey.uninstall` - Unload an eBPF program from the kernel
  - `mix honey.run` - Run an eBPF program with logging
  - `mix honey.list` - List currently loaded eBPF programs

  ## Options

  All subcommands accept:
  - `--program <name>` - Name of the program to manage (required for most commands)
  - `--time <seconds>` - How long to run the program (for run command)
  - `--help` - Show this help message

  ## Examples

      mix honey.install --program HelloWorld
      mix honey.uninstall --program HelloWorld
      mix honey.run --program HelloWorld --time 10
      mix honey.list
  """

  use Mix.Task
  require Logger

  @impl Mix.Task
  def run(args) do
    {opts, argv} = OptionParser.parse!(args,
      switches: [program: :string, time: :string, help: :boolean]
    )

    if opts[:help] do
      print_help()
      exit(0)
    end

    command = get_command(argv)

    case command do
      "install" -> install(opts[:program])
      "uninstall" -> uninstall(opts[:program])
      "run" -> run_program(opts[:program], opts[:time])
      "list" -> list_programs()
      nil -> print_help()
      cmd -> handle_unknown_command(cmd)
    end
  end

  defp get_command([cmd | _]), do: cmd
  defp get_command([]), do: nil

  defp install(nil) do
    Logger.error("Program name required: mix honey.install --program <name>")
    exit(1)
  end

  defp install(program) do
    Logger.info("Installing eBPF program: #{program}")

    binary_path = find_binary(program)

    case binary_path do
      {:ok, path} ->
        Logger.info("Found binary: #{path}")
        install_program(path, program)

      {:error, reason} ->
        Logger.error("Error #{reason}")
        exit(1)
    end
  end

  defp uninstall(nil) do
    Logger.error("Program name required: mix honey.uninstall --program <name>")
    exit(1)
  end

  defp uninstall(program) do
    Logger.info("Uninstalling eBPF program: #{program}")

    binary_path = find_binary(program)

    case binary_path do
      {:ok, path} ->
        uninstall_program(path, program)

      {:error, reason} ->
        Logger.error("Error #{reason}")
        exit(1)
    end
  end

  defp run_program(nil, _time) do
    Logger.error("Program name required: mix honey.run --program <name>")
    exit(1)
  end

  defp run_program(program, time) do
    Logger.info("Running eBPF program: #{program}")

    binary_path = find_binary(program)

    case binary_path do
      {:ok, path} ->
        time_opt =
          if time do
            ["-t", time]
          else
            []
          end

        Logger.info("Executing: #{path} #{Enum.join(time_opt, " ")}")
        
        # Run with sudo since eBPF programs need CAP_BPF or root
        execute_with_sudo([path] ++ time_opt)

      {:error, reason} ->
        Logger.error("Error #{reason}")
        exit(1)
    end
  end

  defp list_programs do
    Logger.info("Currently loaded eBPF programs:")

    case System.cmd("sudo", ["-A", "bpftool", "prog", "list"], stderr_to_stdout: true) do
      {output, 0} ->
        if String.trim(output) == "" do
          Logger.info("   (No eBPF programs loaded)")
        else
          IO.puts(output)
        end

      {error, _code} ->
        Logger.warning("Could not list programs: #{error}")
        Logger.warning("Make sure bpftool is installed")
    end
  end

  defp find_binary(program) do
    # Try multiple possible locations
    possible_paths = [
      Path.join(File.cwd!(), "lib/bin/#{program}"),
      Path.join(File.cwd!(), "bin/#{program}"),
      Path.join(File.cwd!(), "_build/dev/lib/honey_priv/bin/#{program}"),
      program  # Might be in PATH
    ]

    case Enum.find(possible_paths, fn path -> File.exists?(path) end) do
      nil -> {:error, "Could not find binary for #{program}"}
      path -> {:ok, path}
    end
  end

  defp install_program(path, program) do
    Logger.info("Installing requires elevated privileges")

    # Create a wrapper script that executes the program in background
    case execute_with_sudo([path]) do
      0 ->
        Logger.info("Successfully installed #{program}")
        Logger.info(" Tip: Use 'mix honey.list' to verify it's loaded")
        Logger.info(" Tip: Use 'mix honey.uninstall --program #{program}' to remove it")

      error_code ->
        Logger.error("Installation failed with exit code #{error_code}")
        exit(error_code)
    end
  end

  defp uninstall_program(path, program) do
    Logger.info("Uninstalling requires elevated privileges")

    # Try to find and kill the running process
    case System.cmd("pgrep", ["-f", path], stderr_to_stdout: true) do
      {pids, 0} ->
        pids
        |> String.split("\n")
        |> Enum.reject(&(String.trim(&1) == ""))
        |> Enum.each(fn pid ->
          Logger.info("Terminating process #{String.trim(pid)}")
          execute_with_sudo(["kill", String.trim(pid)])
        end)

        Logger.info("Successfully uninstalled #{program}")

      {_, _} ->
        Logger.warning("Program may not be running")
    end
  end

  defp execute_with_sudo(args) do
    case System.cmd("sudo", ["-A"] ++ args, stderr_to_stdout: true) do
      {output, 0} ->
        Logger.debug(output)
        0

      {error, code} ->
        Logger.error("Error: #{error}")
        code
    end
  end

  defp handle_unknown_command(cmd) do
    Logger.error("Unknown command: #{cmd}")
    Logger.info("Run 'mix honey --help' for available commands")
    exit(1)
  end

  defp print_help do
    IO.puts("""
    Usage: mix honey <command> [options]

    Commands:

      install      Install/load an eBPF program into the kernel
                   Usage: mix honey.install --program <name>

      uninstall    Unload an eBPF program from the kernel
                   Usage: mix honey.uninstall --program <name>

      run          Execute an eBPF program with logging output
                   Usage: mix honey.run --program <name> [--time <seconds>]

      list         List all currently loaded eBPF programs
                   Usage: mix honey.list

    Options:

      --program    Name of the eBPF program (required for install, uninstall, run)
      --time       Duration in seconds to run the program (optional for run)
      --help       Show this help message

    Examples:

      # Compile and install HelloWorld program
      mix compile
      mix honey.install --program HelloWorld

      # Run the program for 30 seconds
      mix honey.run --program HelloWorld --time 30

      # List loaded programs
      mix honey.list

      # Uninstall the program
      mix honey.uninstall --program HelloWorld

    Notes:

      - All install/uninstall commands require sudo
      - Set up passwordless sudo or configure SSH_ASKPASS for seamless operation
      - Use 'sudo cat /sys/kernel/debug/tracing/trace_pipe' to see output
      - Use 'bpftool prog list' to verify programs are loaded
    """)
  end
end
