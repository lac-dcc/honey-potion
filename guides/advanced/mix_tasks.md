# Mix Tasks

Master the Honey Potion command-line interface for managing eBPF programs.

Honey Potion provides four Mix tasks for managing compiled eBPF programs:

- `mix honey.install` - Load programs into the kernel
- `mix honey.uninstall` - Unload programs from the kernel  
- `mix honey.run` - Execute programs and stream output
- `mix honey.list` - List currently loaded programs

## Installation

After compiling your Honey program with `mix compile`, use `honey.install` to load it into the kernel:

```bash
mix compile
mix honey.install
```

This will:
1. Find your compiled eBPF binaries
2. Load them into the kernel using sudo
3. Enable the programs to start monitoring/tracing

## Running Programs

Execute a compiled program and see its output in real-time:

```bash
# Run indefinitely
mix honey.run hello_world --follow

# Run for a specific duration
mix honey.run hello_world --time 30

# Show only last N lines
mix honey.run hello_world --lines 10
```

The program will:
1. Load into the kernel (if not already loaded)
2. Stream output from the trace pipe
3. Display kernel messages in real-time

## Viewing Output

eBPF programs print to the kernel's debug trace pipe. Output format:

```
<LEVEL>[TIMESTAMP] MESSAGE
```

Example:
```
<4>[12345.678901] [INFO] Starting program
<4>[12345.679234] [DEBUG] PID: 1234
```

## Uninstalling Programs

Remove programs from the kernel:

```bash
# Uninstall all programs
mix honey.uninstall

# Uninstall specific program
mix honey.uninstall hello_world
```

This will:
1. Find running instances of the programs
2. Terminate them gracefully
3. Remove them from the kernel

## Listing Programs

See all currently loaded eBPF programs:

```bash
mix honey.list
```

Output includes program names, types, and attachment points.

## Program Discovery

The tasks automatically search for binaries in common locations:

1. `_build/dev/bin/` - Default location after compilation
2. `bin/` - Alternative build location
3. `lib/bin/` - Custom location
4. PATH - System binaries

## Sudo Access

All tasks requiring kernel access automatically use `sudo` with the `-A` flag for secure password prompts.

For development, you can configure passwordless sudo (carefully!):

```bash
sudo visudo
# Add: USERNAME ALL=(ALL) NOPASSWD: ALL
```

## Options Reference

### mix honey.install

```bash
mix honey.install [PROGRAM]       # Install specific program or all
mix honey.install --bin PATH      # Custom binary directory
```

### mix honey.uninstall

```bash
mix honey.uninstall [PROGRAM]     # Uninstall specific program or all
mix honey.uninstall --force       # Force uninstall
```

### mix honey.run

```bash
mix honey.run PROGRAM             # Run program and stream output

Options:
  --follow, -f              # Stream output continuously (default)
  --time N, -t N            # Run for N seconds only
  --lines N, -n N           # Show last N lines
  --no-follow               # Show buffered output once
  --bin PATH                # Custom binary directory
```

### mix honey.list

```bash
mix honey.list                    # List all loaded programs
```

## Workflow Examples

### Development Cycle

```bash
# 1. Write/edit program
# (edit lib/my_program.ex)

# 2. Compile
mix compile

# 3. Uninstall old version (if exists)
mix honey.uninstall

# 4. Install new version
mix honey.install

# 5. Stream output
mix honey.run my_program --follow
```

### Testing Multiple Programs

```bash
# Install all
mix honey.install

# List what's running
mix honey.list

# Test specific program
mix honey.run program1 --follow &
mix honey.run program2 --follow &

# Stop all when done
mix honey.uninstall
```

### Debugging

```bash
# Install programs
mix honey.install

# Check what installed
mix honey.list

# Stream output with timestamps
mix honey.run my_program --follow

# Inspect kernel log level
cat /proc/sys/kernel/printk

# View all kernel logs
journalctl -k -f
```

## Troubleshooting

### Permission denied

Ensure you have sudo access or run directly as root:

```bash
sudo mix honey.install
```

### Program not found

Verify programs compiled:

```bash
ls -la _build/dev/bin/

# Recompile if needed
mix compile
```

### Kernel rejected program

Check kernel error messages:

```bash
dmesg | tail -20
```

### Program output not appearing

1. Verify program is installed: `mix honey.list`
2. Trigger the kernel event (e.g., run `dd if=/dev/zero` for write syscalls)
3. Check kernel log level:

```bash
# Increase kernel log verbosity
sudo sysctl kernel.printk="7 7 7 7"
```

## Environment Variables

Control task behavior:

```bash
# Use custom binary directory
export HONEY_BIN_DIR=./custom/bin
mix honey.install

# Skip sudo (must have permissions)
export HONEY_NO_SUDO=true
mix honey.install
```
