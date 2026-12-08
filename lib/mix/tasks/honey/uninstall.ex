defmodule Mix.Tasks.Honey.Uninstall do
  @moduledoc """
  Unload an eBPF program from the kernel.

  Usage:
      mix honey.uninstall --program HelloWorld

  This command:
  1. Finds running instances of the eBPF program
  2. Terminates them using sudo
  3. Provides feedback on success/failure

  The program must be currently loaded for this to work.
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
          Logger.error("Program name required: mix honey.uninstall --program <name>")
          exit(1)

        program ->
          uninstall(program)
      end
    end
  end

  defp uninstall(program) do
    Logger.info("Uninstalling eBPF program: #{program}")

    case find_binary(program) do
      {:ok, path} ->
        Logger.info("Uninstalling requires elevated privileges")
        terminate_program(path, program)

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

  defp terminate_program(path, program) do
    # Find processes running this binary
    case System.cmd("pgrep", ["-f", path], stderr_to_stdout: true) do
      {pids, 0} ->
        pids
        |> String.split("\n")
        |> Enum.reject(&(String.trim(&1) == ""))
        |> Enum.each(fn pid ->
          pid = String.trim(pid)
          Logger.info("Terminating process #{pid}")
          
          case System.cmd("sudo", ["-A", "kill", pid], stderr_to_stdout: true) do
            {_, 0} -> Logger.debug("   Process #{pid} terminated")
            {error, _} -> Logger.warning("   Error terminating #{pid}: #{error}")
          end
        end)

        Logger.info("Successfully uninstalled #{program}")

      {_, _} ->
        Logger.warning("  Program does not appear to be running")
        Logger.info(" Use 'mix honey.list' to check loaded programs")
    end
  end

  defp print_help do
    IO.puts("""
    Usage: mix honey.uninstall [options]

    Unload an eBPF program from the kernel.

    Options:
      --program <name>  Name of the program to uninstall (required)
      --help            Show this help message

    Example:
      mix honey.uninstall --program HelloWorld

    Notes:
      - Requires sudo access
      - Only works if program is currently running
      - Use 'mix honey.list' to see which programs are loaded
    """)
  end
end
