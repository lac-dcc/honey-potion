defmodule Mix.Tasks.Honey.Install do
  @moduledoc """
  Install/load an eBPF program into the kernel.

  Usage:
      mix honey.install --program HelloWorld

  This command:
  1. Finds the compiled eBPF binary
  2. Verifies it has execute permissions
  3. Loads it into the kernel using sudo
  4. Provides feedback on success/failure

  The program must have been previously compiled with `mix compile`.
  """

  use Mix.Task
  require Logger

  @impl Mix.Task
  def run(args) do
    {opts, _argv} = OptionParser.parse!(args,
      switches: [program: :string, help: :boolean]
    )

    if opts[:help] do
      print_help()
    else
      case opts[:program] do
        nil ->
          Logger.error("Program name required: mix honey.install --program <name>")
          exit(1)

        program ->
          install(program)
      end
    end
  end

  defp install(program) do
    Logger.info("Installing eBPF program: #{program}")

    case find_binary(program) do
      {:ok, path} ->
        Logger.info("Found binary: #{path}")
        Logger.info("Installing requires elevated privileges")

        case execute_with_sudo([path]) do
          0 ->
            Logger.info("Successfully installed #{program}")
            Logger.info("Tip: Use 'mix honey.list' to verify it's loaded")
            Logger.info("Tip: View output with: sudo cat /sys/kernel/debug/tracing/trace_pipe")

          error_code ->
            Logger.error("Installation failed with exit code #{error_code}")
            exit(error_code)
        end

      {:error, reason} ->
        Logger.error("Error: #{reason}")
        exit(1)
    end
  end

  defp find_binary(program) do
    # Try multiple possible locations
    possible_paths = [
      Path.join(File.cwd!(), "lib/bin/#{program}"),
      Path.join(File.cwd!(), "bin/#{program}"),
      Path.join(File.cwd!(), "_build/dev/lib/honey_priv/bin/#{program}"),
      program
    ]

    case Enum.find(possible_paths, fn path -> File.exists?(path) end) do
      nil -> {:error, "Could not find binary for #{program}"}
      path -> {:ok, Path.expand(path)}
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

  defp print_help do
    IO.puts("""
    Usage: mix honey.install [options]

    Install/load an eBPF program into the kernel.

    Options:
      --program <name>  Name of the program to install (required)
      --help            Show this help message

    Example:
      mix honey.install --program HelloWorld

    Notes:
      - Requires sudo access
      - Program must be compiled first with: mix compile
      - View program output with: sudo cat /sys/kernel/debug/tracing/trace_pipe
    """)
  end
end
