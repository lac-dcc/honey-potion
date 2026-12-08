# Mix Commands Cheatsheet

Quick reference for Mix task commands.

## Compilation

```bash
# Compile Elixir and eBPF programs
mix compile

# Clean build artifacts
mix clean

# Format code
mix format
```

## Program Management

```bash
# Install all programs into kernel
mix honey.install

# Install specific program
mix honey.install hello_world

# Install from custom directory
mix honey.install --bin ./custom/bin
```

## Program Execution

```bash
# Run program with live output
mix honey.run hello_world --follow

# Run for limited time (seconds)
mix honey.run hello_world --time 30

# Show only last N lines
mix honey.run hello_world --lines 10

# Show buffered output once (no streaming)
mix honey.run hello_world --no-follow

# From custom binary directory
mix honey.run hello_world --bin ./custom/bin
```

## Program Inspection

```bash
# List all loaded eBPF programs
mix honey.list

# List from custom directory
mix honey.list --bin ./custom/bin
```

## Program Uninstall

```bash
# Uninstall all programs
mix honey.uninstall

# Uninstall specific program
mix honey.uninstall hello_world

# Force uninstall
mix honey.uninstall --force
```

## Testing

```bash
# Run tests
mix test

# Run specific test file
mix test test/honey/compiler_test.exs

# Run with verbose output
mix test --verbose
```

## Documentation

```bash
# Generate documentation
mix docs

# View documentation locally
# (opens in docs/index.html)
```

## Dependency Management

```bash
# Get dependencies
mix deps.get

# Update dependencies
mix deps.update

# Check for outdated dependencies
mix deps.outdated

# Compile dependencies
mix deps.compile
```

## Development

```bash
# Start interactive shell
iex -S mix

# View available tasks
mix help

# View help for specific task
mix help honey.install
```

## Useful Environment Variables

```bash
# Enable debug output
MIX_DEBUG=true mix compile

# Use legacy Makefile compilation
HONEY_USE_MAKEFILE=true mix compile

# Custom binary directory
HONEY_BIN_DIR=./bin mix honey.install

# Skip sudo
HONEY_NO_SUDO=true mix honey.install
```

## Common Workflows

### Complete Development Cycle

```bash
# 1. Write program in lib/my_program.ex
# 2. Format and compile
mix format
mix compile

# 3. Install into kernel
mix honey.install

# 4. Watch output
mix honey.run my_program --follow

# 5. When done, uninstall
mix honey.uninstall
```

### Testing a Program

```bash
mix compile              # Compile
mix honey.uninstall      # Remove old version
mix honey.install        # Load new version
mix honey.run prog --time 10   # Test for 10 seconds
```

### Debugging

```bash
# Check if compiled
ls -la _build/dev/bin/

# List loaded programs
mix honey.list

# Monitor all output
mix honey.run all --follow

# Or use system tools
sudo cat /sys/kernel/debug/tracing/trace_pipe
```

## See Also

- [Mix Tasks Documentation](../advanced/mix_tasks.md) - Detailed reference
- [Quickstart Guide](../getting_started/quickstart.md) - Getting started
- [Language Guide](../getting_started/language.md) - Language features
