
# Assignment 2 - Register Analyzer

## 1. About the Project

In this assignment, I worked with Assembly language using NASM and SASM.

The main goal was to understand how registers work, how to access memory, how processor flags change and how bitwise operations work.

I divided the program into several parts to test everything separately.

## 2. Registers

I used the following general-purpose registers:

- RAX
- RBX
- RCX
- RDX

I also tested different register sizes, for example RAX, EAX, AX and AL.

I learned that these registers are connected. For example, changing AL changes part of RAX. When we write a value to EAX, the upper 32 bits of RAX become zero.

### Special Registers

| Register | Description |
|---|---|
| RIP | Shows the next instruction |
| RFLAGS | Stores processor flags |
| RSP | Points to the stack |
| RBP | Used for stack operations |
| CS | Code segment |
| DS | Data segment |
| SS | Stack segment |
| ES | Extra segment |

I also checked some of these registers using the SASM debugger.

### Screenshots

Add register screenshots here.

## 3. Addressing Modes

I tested different ways to access data.

**Register addressing**

Used two registers to move values:

```asm
mov rax, rbx
```

**Immediate addressing**

Used direct numbers:

```asm
mov rcx, 100
mov rdx, 0x1234
```

**Direct addressing**

Loaded the first value from the array.

**Register indirect addressing**

Used RBX to store the address of the array and accessed the value through it.

**Indexed addressing**

Used an index register to access different array elements.

Each number in my array takes 8 bytes, so I used a scale of 8.

The array values were:

10, 20, 30, 40, 50.

### Screenshots

Add addressing screenshots here.

## 4. Processor Flags

I tested four processor flags:

- ZF - Zero Flag
- CF - Carry Flag
- SF - Sign Flag
- OF - Overflow Flag

Here are the results:

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 | 0x80 | 0 | 0 | 1 | 1 |

ZF becomes 1 when the result is zero.

CF shows if an unsigned operation needs a carry or borrow.

SF depends on the highest bit of the result.

OF shows when a signed calculation goes outside its allowed range.

I checked the flags using the SASM debugger.

### Screenshots

Add flag screenshots here.

## 5. Bitwise Operations

I used two values:

- bit_a = 0x3C
- bit_b = 0x0F

I tested four operations.

| Operation | Result |
|---|---|
| AND | 0x0C |
| OR | 0x3F |
| XOR | 0x33 |
| NOT | 0xC3 |

Binary results:

| Operation | A | B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 |
| OR | 001
