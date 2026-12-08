defmodule Mix.Tasks.Honey.List do
  @moduledoc """
  List all currently loaded eBPF programs.

  Usage:
      mix honey.list

  This command:
  1. Queries the kernel for loaded eBPF programs
  2. Shows program details (ID, type, etc.)
  3. Provides information about their state

  Useful for debugging and monitoring eBPF programs.
  """

  use Mix.Task
  require Logger

  @impl Mix.Task
  def run(args) do
    {opts, _argv} = OptionParser.parse!(args,
      switches: [help: :boolean, json: :boolean]
    )

    if opts[:help] do
      print_help()
    else
      list_programs(opts[:json] || false)
    end
  end

  defp list_programs(json_mode) do
    Logger.info("Currently loaded eBPF programs:")
    Logger.info("")

    case System.cmd("sudo", ["-A", "bpftool", "prog", "list"], stderr_to_stdout: true) do
      {output, 0} ->
        if String.trim(output) == "" do
          Logger.info("   (No eBPF programs loaded)")
        else
          if json_mode do
            # Try to get JSON output for better parsing
            case System.cmd("sudo", ["-A", "bpftool", "prog", "list", "-j"], stderr_to_stdout: true) do
              {json_output, 0} ->
                IO.puts(json_output)

              {_, _} ->
                # Fallback to regular output
                IO.puts(output)
            end
          else
            IO.puts(output)
          end
        end

      {error, _code} ->
        Logger.warning("Could not list programs: #{error}")
        Logger.warning("Make sure:")
        Logger.warning("- bpftool is installed: sudo apt-get install bpf-tools")
        Logger.warning("- You have sudo access")
        Logger.warning("- Kernel eBPF support is enabled")
    end
  end

  defp print_help do
    IO.puts("""
    Usage: mix honey.list [options]

    List all currently loaded eBPF programs.

    Options:
      --json    Output in JSON format for parsing
      --help    Show this help message

    Examples:
      # Show loaded programs in human-readable format
      mix honey.list

      # Show loaded programs in JSON format
      mix honey.list --json

    Output includes:
      - Program ID
      - Program type (tracepoint, XDP, etc.)
      - Load time
      - Attached location

    Notes:
      - Requires sudo access
      - Requires bpftool to be installed
      - Only shows programs loaded by root or current user
    """)
  end
end
