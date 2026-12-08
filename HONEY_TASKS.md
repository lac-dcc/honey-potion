# Honey Mix Tasks - Program Management

This document describes the Mix tasks available for managing eBPF programs compiled with Honey Potion.

## Overview

Honey provides four Mix tasks for managing eBPF programs:

- `mix honey.install` - Load a program into the kernel
- `mix honey.uninstall` - Unload a program from the kernel
- `mix honey.run` - Execute a program with live output
- `mix honey.list` - Show currently loaded programs

## Installation

After compiling your Honey program with `mix compile`, use `honey.install` to load it into the kernel:

```bash
mix compile
mix honey.install --program HelloWorld
```

This will:
1. Find your compiled eBPF binary
2. Load it into the kernel using sudo
3. Enable the program to start monitoring/tracing

## Running Programs

Execute a compiled program and see its output in real-time:

```bash
# Run indefinitely
mix honey.run --program HelloWorld

# Run for a specific duration
mix honey.run --program HelloWorld --time 30
```

The program will:
1. Load into the kernel
2. Stream output from tracepoints
3. Clean up automatically on exit

## Viewing Output

eBPF programs print to the kernel's debug trace pipe. View output in another terminal:

```bash
sudo cat /sys/kernel/debug/tracing/trace_pipe
```

You should see output like:
```
<program>-1234 [000] ...1 1234567.890123: 0: [INFO] Starting program
<program>-1234 [000] ...1 1234567.890234: 0: [DEBUG] PID: 1234
```

## Uninstalling Programs

Remove a program from the kernel:

```bash
mix honey.uninstall --program HelloWorld
```

This will:
1. Find running instances of the program
2. Terminate them gracefully
3. Remove it from the kernel

## Listing Programs

See all currently loaded eBPF programs:

```bash
# Human-readable format
mix honey.list

# JSON format (for parsing)
mix honey.list --json
```

Output includes:
- Program ID
- Program type (tracepoint, XDP, kprobe, etc.)
- Load time
- Attached location

## Program Discovery

The tasks automatically search for binaries in common locations:

1. `lib/bin/<program>` - Default location after compilation
2. `bin/<program>` - Alternative build location
3. `_build/dev/lib/honey_priv/bin/<program>` - Mix dependency location
4. PATH - If the binary is in your system PATH

## Sudo Access

All tasks require elevated privileges. Configure passwordless sudo or SSH_ASKPASS for seamless operation.

### Passwordless Sudo (Linux)

Add to `/etc/sudoers` via `sudo visudo`:

```
%wheel ALL=(ALL) NOPASSWD: /path/to/compiled/ebpf/program
%wheel ALL=(ALL) NOPASSWD: /usr/sbin/bpftool
%wheel ALL=(ALL) NOPASSWD: /bin/kill
%wheel ALL=(ALL) NOPASSWD: /usr/bin/pgrep
```

### SSH_ASKPASS (Remote/Secure)

Set an SSH_ASKPASS program:

```bash
export SSH_ASKPASS=/usr/bin/ssh-askpass
export SSH_ASKPASS_REQUIRE=force
mix honey.install --program HelloWorld
```

## Common Workflows

### Development Workflow

```bash
# 1. Write Elixir code
# 2. Compile
mix compile

# 3. Load into kernel
mix honey.install --program MyProgram

# 4. View output in another terminal
sudo cat /sys/kernel/debug/tracing/trace_pipe

# 5. Unload when done
mix honey.uninstall --program MyProgram
```

### Testing Workflow

```bash
# Run for 10 seconds and collect data
mix honey.run --program MyProgram --time 10

# Check if it's loaded
mix honey.list
```

### Production Deployment

```bash
# Compile with optimizations
MIX_ENV=prod mix compile

# Install system-wide
mix honey.install --program MyProgram

# Monitor with external tools
bpftool prog stat
```

## Troubleshooting

### "Could not find binary for <program>"

The binary hasn't been compiled yet. Run:

```bash
mix compile
```

Then verify it exists:

```bash
ls lib/bin/
```

### "Could not list programs: Permission denied"

You need sudo access or the CAP_BPF capability. Try:

```bash
sudo cat /sys/kernel/debug/tracing/trace_pipe
```

### "sudo: command not found"

This shouldn't happen on Linux. If you're on macOS or other systems, install sudo or run commands with `doas` instead.

### Program doesn't produce output

1. Check if it's actually loaded:
   ```bash
   mix honey.list
   ```

2. Verify the tracepoint/probe is correct:
   ```bash
   cat /sys/kernel/debug/tracing/available_events | grep syscalls
   ```

3. Check kernel messages:
   ```bash
   sudo dmesg -w
   ```

## Implementation Details

### Task Structure

```
lib/mix/tasks/honey/
├── install.ex   - Load program into kernel
├── uninstall.ex - Unload program from kernel
├── run.ex       - Execute program with output
└── list.ex      - List loaded programs
```

### How Tasks Work

1. **install** - Executes the binary with sudo, keeping it running
2. **uninstall** - Uses pgrep to find running instances, kills them
3. **run** - Streams program output to console in real-time
4. **list** - Calls bpftool to query kernel state

### Exit Codes

- `0` - Success
- `1` - User error (missing program name, etc.)
- Other - System error (sudo failure, program crash, etc.)

## Advanced Usage

### Running Multiple Programs

```bash
# Terminal 1
mix honey.install --program Program1

# Terminal 2
mix honey.install --program Program2

# Terminal 3
mix honey.list  # Shows both
```

### Integration with Other Tools

```bash
# Monitor with perf
sudo perf trace -e trace:sys_enter_* mix honey.run --program HelloWorld

# Profile with bpf-top
bpf-top watch mix honey.list --json
```

## See Also

- [Honey Potion Language Guide](docs/Language.md)
- [Honey Potion Examples](examples/)
- [eBPF Documentation](https://ebpf.io/)
- [bpftool Reference](https://man7.org/linux/man-pages/man8/bpftool.8.html)
