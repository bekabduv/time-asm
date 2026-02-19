# time.asm - Real-time Clock Display in x86-64 Assembly

A minimal x86-64 assembly program that displays the current time in `HH:MM:SS` format, updating every 0.2 seconds with zero-padded digits.

## Features

- **Real-time display**: Updates every 0.2 seconds to show current time
- **Zero-padded format**: Always displays time as `HH:MM:SS`
- **Timezone support**: Configured for UTC+5 (Uzbekistan timezone)
- **Low CPU usage**: Uses `nanosleep` syscall to prevent busy-waiting
- **Pure assembly**: Written entirely in x86-64 assembly language

## How It Works

1. Calls the `time` syscall (201) to get the current Unix timestamp
2. Adjusts for local timezone (UTC+5, or 18000 seconds)
3. Calculates the number of seconds elapsed since midnight using modulo 86400
4. Extracts hours, minutes, and seconds using division
5. Formats each value as zero-padded two-digit numbers
6. Outputs the time to stdout with a carriage return for in-place updating
7. Sleeps for 0.2 seconds to prevent excessive CPU usage
8. Repeats indefinitely until manually interrupted

## Building

Assemble the program using NASM:

```bash
nasm -f elf64 time.asm -o time-clock.o
ld time-clock.o -o out
```

Or use a single command:

```bash
nasm -f elf64 time.asm -o time-clock.o && ld time-clock.o -o out
```

## Running

Execute the compiled binary:

```bash
./out
```

The program will display the current time continuously, updating every 0.2 seconds. Press `Ctrl+C` to exit.

## Project Structure

- `time.asm` - Main assembly source code
- `time-clock.o` - Compiled object file (generated)
- `out` - Final executable (generated)

## .gitignore Recommendations

Add the following to your `.gitignore` to exclude build artifacts:

```
out
time-clock.o
*.o
```

**Do NOT commit** the `out` executable or `time-clock.o` object file to your repository. These are build artifacts and should be regenerated from source by anyone cloning the project.

## Platform Requirements

- **Architecture**: x86-64 (64-bit Intel/AMD)
- **OS**: Linux (uses Linux syscalls)
- **Assembler**: NASM (Netwide Assembler)
- **Linker**: ld (GNU linker)

## License

Open source - feel free to modify and distribute.
