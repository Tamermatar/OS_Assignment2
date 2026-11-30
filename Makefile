CC     = gcc

# Programs produced by this Makefile
TARGETS = process_creation output_program simple_program

.PHONY: all run run-fork run-linker run-loader shell-demo ldd clean

all: $(TARGETS)

# Exercise 1: fork()
process_creation: process_creation.c
	$(CC) process_creation.c -o process_creation

# Exercise 5: two source files compiled and linked into one program
output_program: file1.c file2.c
	$(CC) file1.c file2.c -o output_program

# Exercise 6: simple program inspected with ldd
simple_program: simple_program.c
	$(CC) simple_program.c -o simple_program

# Run every program
run: run-fork run-linker run-loader

run-fork: process_creation
	./process_creation

run-linker: output_program
	./output_program

run-loader: simple_program
	./simple_program

# Exercises 2-4 (shell commands)
shell-demo:
	bash process_demo.sh

# Exercise 6 task: list dynamically loaded libraries
ldd: simple_program
	ldd simple_program

clean:
	rm -f $(TARGETS) *.o
