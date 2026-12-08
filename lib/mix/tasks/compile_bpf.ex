defmodule Mix.Tasks.CompileBpf do
  @shortdoc "Compile eBPF programs using pure Elixir or Clang, LLC and bpftool"
  use Mix.Task
  require Logger

  @impl Mix.Task
  def run(args) do
    {opts, _args} = OptionParser.parse!(args, 
      switches: [target: :string, makefile: :boolean, help: :boolean]
    )

    if opts[:help] do
      print_help()
      exit(0)
    end

    target = opts[:target] || "prog"
    use_makefile = opts[:makefile] || false

    if use_makefile do
      System.put_env("HONEY_USE_MAKEFILE", "true")
      Logger.info("Compilation mode: Makefile-based")
    else
      Logger.info("Compilation mode: Pure Elixir")
    end

    Logger.info("Starting compilation for target: #{target}")
  end

  defp print_help do
    IO.puts("""
    Usage: mix compile_bpf [options]

    Options:
      --target <name>   Name of the eBPF program target (default: prog)
      --makefile        Use Makefile-based compilation instead of pure Elixir
      --help           Show this help message

    Examples:
      mix compile_bpf                    # Compile with pure Elixir
      mix compile_bpf --target HelloWorld  # Specify target module
      mix compile_bpf --makefile         # Use traditional Makefile approach

    Environment Variables:
      HONEY_USE_MAKEFILE  Set to "true" to use Makefile-based compilation
    """)
  end
end

