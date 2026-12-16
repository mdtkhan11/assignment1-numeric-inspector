#Assignment 1: Numeric Data Inspector

##A. Project Overview

This project demonstrates how an x86-64 processor stores integer data and performs arithmetic using NASM assembly. The Numeric Data Inspector declares values of several sizes, transfers them between memory and registers, performs signed and unsigned calculations, and stores the results so they can be inspected in SASM. The source file is src/numeric_inspector.asm. The program is intended to be verified in SASM by inspecting registers and memory; it does not require keyboard input or formatted console output.

##B. Environment and Program Structure

Development environment

IDE: SASM
Assembler: NASM
Target architecture: x86-64
Syntax: NASM (Intel) syntax
Operating system: Windows 11
SASM version:SASM (SimpleASM) 3.16.0
Program sections

.data contains initialized variables and the MULTIPLIER constant.
.bss reserves memory for values written while the program runs, including stored arithmetic results.
.text contains executable instructions.
global main exports the entry symbol, and main: marks the start of the program code.
Registers hold values close to the processor for arithmetic and data movement. Memory holds declared variables and saved results. Instructions move values between these locations and operate on register values.

##C. Data Representation

Declared values

| Name | NASM declaration | Size | Initial value |
|---|---|---:|---:|
| byte_value | db 0x2A | 1 byte (8 bits) | 42 |
| word_value | dw 0x1234 | 2 bytes (16 bits) | 4660 |
| dword_value | dd 0x12345678 | 4 bytes (32 bits) | 305419896 |
| qword_value | dq 0x1122334455667788 | 8 bytes (64 bits) | 1234605616436508552 |
| first_number | dq 125 | 8 bytes (64 bits) | 125 |
| second_number | dq 8 | 8 bytes (64 bits) | 8 |
| signed_number | dq -37 | 8 bytes (64 bits) | -37 |
db, dw, dd, and dq reserve or initialize 1, 2, 4, and 8 bytes respectively. A variable is a named storage location whose value can be changed; MULTIPLIER equ 3 defines a constant symbol whose value is fixed during assembly.

Number systems and conversion

Binary is base 2 and uses digits 0 and 1. Decimal is base 10 and uses digits 0 through 9. Hexadecimal is base 16 and uses digits 0 through 9 and A through F; one hexadecimal digit represents four bits.

The decimal value 42 is 101010 in binary and 0x2A in hexadecimal.

Integer sizes and signed values

A byte has 8 bits, a word has 16 bits, a doubleword has 32 bits, and a quadword has 64 bits. Unsigned integers represent nonnegative values. Signed two's-complement integers use the top bit to encode sign while retaining ordinary binary arithmetic. In 64 bits, -37 is represented as 0xFFFFFFFFFFFFFFDB.

Little-endian order

x86-64 stores the least significant byte at the lowest memory address. The qword_value value 0x1122334455667788 therefore appears in increasing memory addresses as:

88 77 66 55 44 33 22 11
Registers, memory, and data movement

A register is a small, fast storage location inside the CPU; a memory variable resides in RAM at an address. The instruction pointer tracks the next instruction to execute, while general-purpose registers hold data, addresses, and intermediate results.

MOV copies a value without changing its bit pattern. MOVZX copies a smaller unsigned value into a larger register and fills the new high bits with zeros. For example, zero-extending byte_value gives the 64-bit value 42. Sign extension is needed when extending a signed negative value while preserving its meaning.

##D. Implementation and Results

The implementation uses mov for data transfers and movzx when loading the byte and word values into 64-bit registers. Loaded values are copied to separate .bss locations for inspection. Arithmetic uses processor instructions on registers, then saves each result in memory. For unsigned division, the dividend must be placed in the appropriate dividend registers and the divisor in a register or memory operand; the quotient and remainder are retrieved from the architecture-defined result registers.

Expected results

| Operation | Calculation | Expected result | Actual result in SASM |
|---|---:|---:|---|
| Addition | 125 + 8 | 133 | 133 |
| Subtraction | 125 - 8 | 117 |117 |
| Multiplication | 125 × 8 | 1000 | 1000 |
| Unsigned division | 125 ÷ 8 | Quotient 15, remainder 5 | Quotient:15, remainder: 5  |
| Signed addition | -37 + 8 | -29 | -29 |

![registers](docs/screenshots/register1.png)
![memory and results](docs/screenshots/results.png)

##E. Instructions to Assemble and Run

Open the project in SASM.
Select NASM as the assembler and configure x86-64 execution mode.
Open src/numeric_inspector.asm.
Assemble the program and resolve any reported syntax or configuration errors.
Run it in the debugger and inspect the registers and memory locations used for each task.
Compare the observed values with the expected results above and capture screenshots. This assignment does not require keyboard input or formatted console output. Verification is done by examining register and memory values in SASM.
##F. Reflection

While working on this assignment, I learned more about how processors use registers to hold values and do operations. I also learned that assembly works closely with the CPU. Assembly felt more difficult than the programming languages I have used before because it's complicateed to get the idea of registers(there are so many of them) and operands. The experience helped me understand how a program’s instructions, registers, and memory work together.

##Repository Structure

assignment1-numeric-inspector/
├── src/
│ └── numeric_inspector.asm
├── docs/
│ └── screenshots/
├── README.md
└── .gitignore
