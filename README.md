
# Assignment 2 - Register Analyzer

## About

In this assignment, I worked with Assembly using NASM and SASM.

The main goal was to learn how registers work, how to access memory, how processor flags change and how bitwise operations work.

## Registers

I used RAX, RBX, RCX and RDX.

I also tested different register sizes like RAX, EAX, AX and AL.

These registers are connected. For example, changing AL changes part of RAX. When I change EAX, the upper 32 bits of RAX become zero.

I also checked some special registers:

- RIP - next instruction
- RFLAGS - processor flags
- RSP - stack pointer
- RBP - base pointer
- CS, DS, SS, ES - segment registers

I used the SASM debugger to check their values.

## Addressing Modes

I tested different ways to access data in memory.

I used register addressing and immediate addressing to move values between registers and load numbers.

I also created an array with five values: 10, 20, 30, 40 and 50.

Then I tested direct memory addressing, register indirect addressing, based-indexed addressing and displacement addressing.

Each array element takes 8 bytes, so I used a scale of 8 to access the correct elements.

## Processor Flags

I tested four flags: ZF, CF, SF and OF.

The operations I used were:

- 25 - 25 = 0
- 3 - 5 = 0xFFFE
- 127 + 1 = 0x80

ZF becomes 1 when the result is zero.

CF shows a carry or borrow in unsigned calculations.

SF depends on the highest bit of the result.

OF shows signed overflow.

I checked the flags using the SASM debugger.

## Bitwise Operations

I used two values: 0x3C and 0x0F.

I tested four operations:

- AND = 0x0C
- OR = 0x3F
- XOR = 0x33
- NOT = 0xC3

I also checked their binary values to understand how the operations work.

AND keeps bits that are 1 in both values.

OR gives 1 if at least one bit is 1.

XOR gives 1 when bits are different.

NOT changes every bit to its opposite.

## How to Run

I used Windows, SASM and NASM x86-64.

To run the program:

1. Open SASM.
2. Select NASM.
3. Select x86-64.
4. Open register_analyzer.asm.
5. Build and run the program.
6. Use the debugger to check the results.

## What I Learned

During this assignment, I learned more about registers, memory addressing and processor flags.

I also got practice with bitwise operations. Some parts were difficult at first, especially understanding how registers are connected and how flags change after calculations.

Using the SASM debugger helped me understand the program better.
