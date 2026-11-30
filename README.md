# Assignment 2 - Basic Forks and C Style Development

> Process creation with `fork()`, background jobs and signals, and the roles of the linker and the loader.

Course: **CSE233 - Operating Systems**, Alamein University, Faculty of Computer Science & Engineering
Based on **Lab 5 - Process Management**.

## Table of Contents

- [About the Project](#about-the-project)
- [Project Structure](#project-structure)
- [Built With](#built-with)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Example Output](#example-output)
- [Answers](#answers)
- [Author](#author)

## About the Project

This repository contains the code examples from Lab 5, a Makefile that builds and runs them, and written answers explaining each example, the job of the **linker** and the job of the **loader**.

| Exercise | Topic | File(s) |
|----------|-------|---------|
| 1 | Creating a process with `fork()` | `process_creation.c` |
| 2-4 | Background jobs, `ps`, `kill`, `kill -STOP` / `kill -CONT` | `process_demo.sh` |
| 5 | Role of the linker (two source files linked together) | `file1.c`, `file2.c` |
| 6 | Role of the loader (shared libraries with `ldd`) | `simple_program.c` |

## Project Structure

```
.
├── process_creation.c   # Exercise 1 - fork()
├── file1.c              # Exercise 5 - defines hello()
├── file2.c              # Exercise 5 - main() calls hello()
├── simple_program.c     # Exercise 6 - program inspected with ldd
├── process_demo.sh      # Exercises 2-4 - shell commands for processes
├── Makefile             # Builds and runs everything
├── answers.txt          # Written answers and explanations
├── run_output.txt       # Captured output of building and running
└── README.md
```

## Built With

- C (GNU C compiler, `gcc`)
- GNU Make
- Bash
- Linux (tested on Ubuntu-style Linux)

## Getting Started

### Prerequisites

```sh
sudo apt install gcc make
```

### Installation

```sh
git clone https://github.com/Tamermatar/OS_Assignment2.git
cd OS_Assignment2
```

## Usage

Build all the programs:

```sh
make
```

Run all the C programs:

```sh
make run
```

Other targets:

| Command | What it does |
|---------|--------------|
| `make run-fork` | Runs `process_creation` (Exercise 1) |
| `make shell-demo` | Runs the background / kill / stop / continue demo (Exercises 2-4) |
| `make run-linker` | Runs `output_program` built from `file1.c` + `file2.c` (Exercise 5) |
| `make ldd` | Lists the shared libraries of `simple_program` (Exercise 6) |
| `make clean` | Deletes the compiled programs |

Compiling by hand, as in the lab:

```sh
gcc process_creation.c -o process_creation
gcc file1.c file2.c -o output_program
gcc simple_program.c -o simple_program
```

## Example Output

```
$ ./process_creation
This is the parent process. PID: 387
This is the child process. PID: 388

$ ./output_program
Hello from file1!

$ ldd simple_program
	linux-vdso.so.1 (0x00007f9980a2b000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f9980600000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f9980a2d000)
```

The full log is in [`run_output.txt`](run_output.txt). PIDs and addresses differ on every run.

## Answers

All explanations (what each example does, plus the job of the linker and the loader) are in [`answers.txt`](answers.txt).

## Author

**Tamer Sameh Youssef** - CSE233, Alamein University
