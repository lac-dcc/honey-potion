defmodule Mix.Tasks.Honey.Run do
  @moduledoc """
  Execute an eBPF program with logging.

  Usage:
      mix honey.run --program HelloWorld
      mix honey.run --program HelloWorld --time 30

  This command:
  1. Finds the compiled eBPF binary
  2. Runs it with optional time limit
  3. Streams program output to console
  4. Shows execution status

  The program must have been previously compiled with `mix compile`.
  """

  use Mix.Task
  require Logger

  @impl Mix.Task
  def run(args) do
    {opts, _argv} = OptionParser.parse!(args,
      switches: [program: :string, time: :string, help: :boolean]
    )

    if opts[:help] do
      print_help()
    else
      case opts[:program] do
        nil ->
          Logger.error("Program name required: mix honey.run --program <name>")
          exit(1)

        program ->
          run_program(program, opts[:time])
      end
    end
  end

  defp run_program(program, time) do
    Logger.info("Running eBPF program: #{program}")

    case find_binary(program) do
      {:ok, path} ->
        Logger.info("Found binary: #{path}")

        time_opt =
          if time do
            ["-t", time]
          else
            []
          end

        Logger.info("Executing: #{path} #{Enum.join(time_opt, " ")}")
        Logger.info("Press Ctrl+C to stop")
        Logger.info("")

        execute_program(path, time_opt)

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

  defp execute_program(path, args) do
    # Run with sudo since eBPF programs typically need CAP_BPF or root
    full_args = ["-A", path] ++ args

    case System.cmd("sudo", full_args, into: IO.stream(:stdio, :line)) do
      {_, 0} ->
        Logger.info("")
        Logger.info("Program finished successfully")

      {_, code} ->
        Logger.warning("")
        Logger.warning("Program exited with code #{code}")
        exit(code)
    end
  end

  defp print_help do
    IO.puts("""
    Usage: mix honey.run [options]

    Execute an eBPF program with logging.

    Options:
      --program <name>   Name of the program to run (required)
      --time <seconds>   Duration to run the program (optional)
      --help             Show this help message

    Examples:
      # Run program indefinitely
      mix honey.run --program HelloWorld

      # Run program for 10 seconds
      mix honey.run --program HelloWorld --time 10

    Notes:
      - Requires sudo access or appropriate capabilities
      - Program must be compiled first with: mix compile
      - Output may be in /sys/kernel/debug/tracing/trace_pipe
      - Use Ctrl+C to interrupt execution
      - Automatically cleans up resources on exit
    """)
  end
end
