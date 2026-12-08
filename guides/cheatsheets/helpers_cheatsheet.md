# BPF Helper Functions Cheatsheet

Quick reference for available eBPF helper functions in Honey Potion.

## Process & Context Information

### Get Process ID and Thread ID

```elixir
pid_tgid = Honey.BpfHelpers.bpf_get_current_pid_tgid()

# Extract PID (upper 32 bits)
pid = pid_tgid >> 32

# Extract TID (lower 32 bits)  
tid = pid_tgid &&& 0xFFFFFFFF
```

### Get User ID and Group ID

```elixir
uid_gid = Honey.BpfHelpers.bpf_get_current_uid_gid()

# Extract UID (upper 32 bits)
uid = uid_gid >> 32

# Extract GID (lower 32 bits)
gid = uid_gid &&& 0xFFFFFFFF
```

### Get CPU Number

```elixir
cpu = Honey.BpfHelpers.bpf_get_smp_processor_id()
```

## Timing & Performance

### Get Current Time (Nanoseconds)

```elixir
# Returns nanoseconds since boot
timestamp_ns = Honey.BpfHelpers.bpf_ktime_get_ns()

# Convert to seconds
timestamp_s = timestamp_ns / 1_000_000_000
```

## Output & Logging

### Print to Kernel Trace Pipe

```elixir
# Simple message
Honey.BpfHelpers.bpf_printk(["Hello World"])

# With integer argument
Honey.BpfHelpers.bpf_printk(["PID: %d", pid])

# Multiple arguments (space-separated)
Honey.BpfHelpers.bpf_printk(["PID: %d, UID: %d", pid, uid])
```

Printed output appears in:
```bash
sudo cat /sys/kernel/debug/tracing/trace_pipe
```

### Using Logger (Recommended)

```elixir
require Logger

Logger.debug("Debug message")
Logger.info("Info message")
Logger.warning("Warning message")
Logger.error("Error message")
```

Each level automatically adds a prefix: `[DEBUG]`, `[INFO]`, `[WARN]`, `[ERROR]`

## Memory Access

### Probe Read (Kernel Memory)

```elixir
# Read from kernel memory
buffer = Honey.BpfHelpers.bpf_probe_read(&dest, size, &src)

# Read as string (null-terminated)
str = Honey.BpfHelpers.bpf_probe_read_kernel_str(&dest, max_len, &src)
```

### Probe Read (User Memory)

```elixir
# Read from user-space memory
buffer = Honey.BpfHelpers.bpf_probe_read_user(&dest, size, &src)

# Read as string (null-terminated)
str = Honey.BpfHelpers.bpf_probe_read_user_str(&dest, max_len, &src)
```

## Map Operations

### Lookup Value

```elixir
# Returns nil if key not found, or the value
value = Honey.BpfHelpers.bpf_map_lookup_elem(:my_map, &key)

if value do
  # Key exists
else
  # Key not found
end
```

### Update Value

```elixir
# Insert or update key-value pair
Honey.BpfHelpers.bpf_map_update_elem(:my_map, &key, &value, flags)

# Common flags:
# 0 or :any - Insert or update
# :exist - Only update if exists
# :noexist - Only insert if doesn't exist
```

### Delete Key

```elixir
# Remove key from map
Honey.BpfHelpers.bpf_map_delete_elem(:my_map, &key)
```

### Get Next Key

```elixir
# Iterate over map (for counting/debugging)
next_key = Honey.BpfHelpers.bpf_map_get_next_key(:my_map, &current_key)
```

## Stack & Tail Calls

### Tail Call to Another Program

```elixir
# Call another program in the same map
# Programs must be in a map of type :prog_array
Honey.BpfHelpers.bpf_tail_call(&ctx, :prog_array, index)
```

## XDP Program Verdicts

```elixir
# Allow packet to continue normal processing
Honey.XDP.pass()

# Drop packet (discard)
Honey.XDP.drop()

# Transmit packet on ingress device
Honey.XDP.tx()

# Redirect to another device
Honey.XDP.redirect()

# Redirect to CPU
Honey.XDP.redirect_cpu()

# Abort processing with error
Honey.XDP.aborted()
```

## Common Patterns

### Conditional Logging Based on PID

```elixir
@sec "tracepoint/syscalls/sys_enter_read"
def main(_ctx) do
  pid_tgid = Honey.BpfHelpers.bpf_get_current_pid_tgid()
  pid = pid_tgid >> 32
  
  if pid == 1234 do
    Honey.BpfHelpers.bpf_printk(["Target PID detected: %d", pid])
  end
  
  0
end
```

### Track Event Frequency

```elixir
defmap(:event_counts, :bpf_hash, max_entries: 1024)

@sec "tracepoint/syscalls/sys_enter_write"
def main(_ctx) do
  key = 1
  count = Honey.BpfHelpers.bpf_map_lookup_elem(:event_counts, &key)
  
  if count do
    Honey.BpfHelpers.bpf_map_update_elem(:event_counts, &key, count + 1, 0)
  else
    Honey.BpfHelpers.bpf_map_update_elem(:event_counts, &key, 1, 0)
  end
  
  0
end
```

### Process Filtering with UID

```elixir
@sec "tracepoint/syscalls/sys_enter_execve"
def main(_ctx) do
  uid_gid = Honey.BpfHelpers.bpf_get_current_uid_gid()
  uid = uid_gid >> 32
  
  # Only trace root processes
  if uid == 0 do
    Logger.info("Root process")
  end
  
  0
end
```

### Timestamp Events

```elixir
@sec "tracepoint/syscalls/sys_enter_connect"
def main(_ctx) do
  timestamp = Honey.BpfHelpers.bpf_ktime_get_ns()
  
  Honey.BpfHelpers.bpf_printk(["Event timestamp: %llu ns", timestamp])
  
  0
end
```

## Limitations

- **No floating point**: Only integer operations
- **Stack size**: Limited to 512 bytes (don't allocate large buffers)
- **Return values**: Integer only (0 = success)
- **Atomicity**: No blocking or sleeping
- **Bounded operations**: No infinite loops or unbounded recursion

## See Also

- [Language Syntax](syntax_cheatsheet.md) - Elixir syntax reference
- [Mix Commands](commands_cheatsheet.md) - Command reference
- [Core Concepts](../advanced/concepts.md) - Detailed explanations
