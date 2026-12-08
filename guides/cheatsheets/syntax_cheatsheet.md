# Language Syntax Cheatsheet

Quick reference for Honey Potion language features.

## Basic Structure

```elixir
defmodule MyProgram do
  use Honey, license: "Dual BSD/GPL"
  
  @sec "tracepoint/syscalls/sys_enter_write"
  def main(_ctx) do
    0
  end
end
```

## Common Sections (Attachment Points)

```elixir
# System call tracepoints
@sec "tracepoint/syscalls/sys_enter_write"
@sec "tracepoint/syscalls/sys_exit_read"
@sec "tracepoint/raw_syscalls/sys_enter"

# Scheduler events
@sec "tracepoint/sched/sched_switch"
@sec "tracepoint/sched/sched_wakeup"

# Kernel function tracing
@sec "kprobe:vfs_read"
@sec "kretprobe:sys_read"

# Network packet processing
@sec "xdp"

# Perf events
@sec "perf_event"
```

## Control Flow

```elixir
# If/else
if condition do
  # code
else
  # code
end

# Case statement
case value do
  pattern1 -> result1
  pattern2 -> result2
  _ -> default
end

# Cond (multiple conditions)
cond do
  condition1 -> result1
  condition2 -> result2
  true -> default
end
```

## Variables and Assignment

```elixir
# Variables are immutable
x = 10
y = x + 5

# Pattern matching in assignment
{a, b} = {1, 2}

# Multiple assignment
x = 1
y = 2
z = x + y
```

## eBPF Maps

```elixir
# Define a map
defmap(:my_map, :bpf_hash, max_entries: 128)

# Map operations
value = Honey.BpfHelpers.bpf_map_lookup_elem(:my_map, key)
Honey.BpfHelpers.bpf_map_update_elem(:my_map, key, value, 0)
Honey.BpfHelpers.bpf_map_delete_elem(:my_map, key)
```

## Logging

```elixir
# Using Logger (preferred)
require Logger

Logger.debug("Debug message")
Logger.info("Info message")
Logger.warning("Warning message")
Logger.error("Error message")

# Using bpf_printk (direct)
Honey.BpfHelpers.bpf_printk(["Message"])
Honey.BpfHelpers.bpf_printk(["PID: %d", pid])
```

## Helper Functions

```elixir
# Process information
pid_tgid = Honey.BpfHelpers.bpf_get_current_pid_tgid()
uid_gid = Honey.BpfHelpers.bpf_get_current_uid_gid()

# Timing
timestamp_ns = Honey.BpfHelpers.bpf_ktime_get_ns()

# Printing
Honey.BpfHelpers.bpf_printk(["message", var1, var2])

# Memory access
Honey.BpfHelpers.bpf_probe_read(&dest, size, &src)
Honey.BpfHelpers.bpf_probe_read_user(&dest, size, &src)
Honey.BpfHelpers.bpf_probe_read_kernel(&dest, size, &src)
```

## Recursion with Fuel

```elixir
def sum(a, b) do
  if b == 0 do
    a
  else
    sum(a + 1, b - 1)
  end
end

@sec "tracepoint/syscalls/sys_enter_write"
def main(_ctx) do
  result = fuel 10, sum(100, 5)
  Honey.BpfHelpers.bpf_printk(["Result: %d", result])
  0
end
```

## XDP Programs

```elixir
defmodule MyXDP do
  use Honey, license: "Dual BSD/GPL"
  
  @sec "xdp"
  def main(_ctx) do
    # Return XDP verdict
    Honey.XDP.pass()    # Allow packet
    # Honey.XDP.drop()  # Drop packet
    # Honey.XDP.tx()    # Transmit packet
  end
end
```

## Common Patterns

### Counting Events

```elixir
defmap(:event_count, :bpf_hash, max_entries: 1024)

@sec "tracepoint/syscalls/sys_enter_read"
def main(_ctx) do
  key = 1
  count = Honey.BpfHelpers.bpf_map_lookup_elem(:event_count, &key)
  
  if count do
    Honey.BpfHelpers.bpf_map_update_elem(:event_count, &key, count + 1, 0)
  else
    Honey.BpfHelpers.bpf_map_update_elem(:event_count, &key, 1, 0)
  end
  
  0
end
```

### Process-Specific Filtering

```elixir
@sec "tracepoint/syscalls/sys_enter_write"
def main(_ctx) do
  pid_tgid = Honey.BpfHelpers.bpf_get_current_pid_tgid()
  pid = pid_tgid >> 32
  
  # Only trace PID 1234
  if pid == 1234 do
    Logger.info("Target process detected")
  end
  
  0
end
```

### Conditional Exit

```elixir
@sec "tracepoint/syscalls/sys_enter_execve"
def main(_ctx) do
  uid_gid = Honey.BpfHelpers.bpf_get_current_uid_gid()
  uid = uid_gid >> 32
  
  # Drop if not root
  if uid != 0 do
    Honey.XDP.drop()
  end
  
  Honey.XDP.pass()
end
```

## Important Notes

- **No floating point**: Only integer arithmetic supported
- **No infinite loops**: Loops must have bounded iterations
- **Immutable variables**: Can't modify after assignment
- **Stack size**: Limited to 512 bytes
- **Program size**: Limited to ~1 million instructions
- **Return value**: Must return integer (0 = success)

## See Also

- [Language Guide](../getting_started/language.md) - Full language documentation
- [Mix Tasks](../advanced/mix_tasks.md) - Compilation and execution
- [Helper Functions](helpers_cheatsheet.md) - Complete helper reference
