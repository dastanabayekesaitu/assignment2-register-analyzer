
# Assignment 2 - Register Analyzer

## Project Overview

This project demonstrates how registers, memory addressing modes, processor flags, and bitwise operations work in x86-64 Assembly.

The program is written in NASM and tested using SASM.

It demonstrates:
- General-purpose registers
- Different register sizes
- Special-purpose registers
- Memory addressing modes
- Processor flags
- Bitwise operations

## Register Organization

General-purpose registers are used to store data and perform calculations.

The main registers used in this project are:
- RAX - accumulator register
- RBX - base register
- RCX - counter register
- RDX - data register

Each 64-bit register has smaller parts.

For example:
- RAX - 64 bits
- EAX - 32 bits
- AX - 16 bits
- AH - upper 8 bits of AX
- AL - lower 8 bits of AX

The same structure applies to RBX, RCX, and RDX.

When AL or AX is modified, the other bits of RAX remain unchanged.

When EAX is modified in x86-64, the upper 32 bits of RAX are automatically cleared.

### Special-Purpose Registers

| Register | Purpose |
|---|---|
| RIP | Stores the address of the next instruction |
| RFLAGS | Stores processor status flags |
| RSP | Points to the top of the stack |
| RBP | Used as a base pointer for stack data |
| CS | Code segment register |
| DS | Data segment register |
| SS | Stack segment register |
| ES | Extra segment register |

General-purpose registers are used for calculations. Special-purpose registers control program execution, memory organization, and processor status.

RIP changes as the processor executes instructions because it points to the next instruction.

### Register Screenshots

Add screenshots from SASM here.

## Addressing Modes

This project demonstrates four memory addressing methods.

### Register Addressing

Example:

    mov rax, rbx

The source operand is RBX and the destination is RAX.

### Immediate Addressing

Examples:

    mov rcx, 100
    mov rdx, 0x1234

Immediate addressing uses constant values directly in instructions.

### Direct Memory Addressing

    mov rax, [numbers]

The first array element is loaded directly into RAX.

### Register Indirect Addressing

    lea rbx, [numbers]
    mov rax, [rbx]

RBX stores the address of the array. The value is accessed through that address.

### Based-Indexed Addressing

    mov rax, [rbx + rcx*8]

The effective address is calculated using a base register, an index register, and a scale.

### Displacement Addressing

Examples:

    mov rax, [rbx + 8]
    mov rax, [rbx + 16]
    mov rax, [rbx + 32]

Each array element occupies 8 bytes.

The effective address is calculated as:

    Base + Index * Scale + Displacement

### Addressing Results

| Element | Expected Value |
|---|---:|
| First | 10 |
| Second | 20 |
| Third | 30 |
| Fifth | 50 |

### Addressing Screenshots

Add screenshots from SASM here.

## Processor Flags

Processor flags show information about arithmetic operations.

| Flag | Meaning |
|---|---|
| ZF | Set when the result is zero |
| CF | Indicates unsigned carry or borrow |
| SF | Shows the sign bit of the result |
| OF | Indicates signed overflow |

### Flag Experiment Results

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

The Zero Flag becomes 1 when the result is zero.

The Carry Flag becomes 1 when unsigned subtraction needs a borrow.

The Sign Flag follows the most significant bit of the result.

The Overflow Flag becomes 1 when a signed calculation produces a result outside the allowed range.

For an 8-bit signed number, the maximum positive value is 127. Adding 1 produces 0x80, which represents -128 in signed 8-bit format.

Unsigned carry and signed overflow are different conditions.

### Flag Screenshots

Add screenshots from SASM here.

## Bitwise Operations

The program uses two 8-bit values:

    bit_a = 0x3C
    bit_b = 0x0F

### Binary Representation

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 |
| OR | 00111100 | 00001111 | 00111111 |
| XOR | 00111100 | 00001111 | 00110011 |
| NOT | 00111100 | -------- | 11000011 |

### Results

| Operation | Result |
|---|---|
| AND | 0x0C |
| OR | 0x3F |
| XOR | 0x33 |
| NOT | 0xC3 |

AND keeps a bit set only when both bits are 1.

OR sets a bit when at least one of the bits is 1.

XOR sets a bit when the two bits are different.

NOT changes every bit to its opposite.

NOT does not modify processor flags.

### Bitwise Screenshots

Add screenshots from SASM here.

## Instructions to Compile and Run

Requirements:
- Windows
- SASM
- NASM
- x86-64 architecture

Steps:

1. Open SASM.
2. Select NASM as the assembler.
3. Select x86-64 architecture.
4. Open register_analyzer.asm.
5. Build and run the program.
6. Use the debugger to inspect registers and memory.
7. Set breakpoints at the experiment labels.
8. Take screenshots of the results.

Source file: src/register_analyzer.asm

## Reflection

During this assignment, I learned more about x86-64 registers and how their different sizes are connected. I also learned how memory addressing works and how to access array elements using registers, indexes, and displacement.

I practiced working with processor flags and bitwise operations. One challenge was understanding how smaller registers affect larger registers and how different arithmetic operations change processor flags. Using the SASM debugger helped me understand what happens during program execution.

