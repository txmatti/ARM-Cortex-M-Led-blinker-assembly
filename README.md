# ARM-Cortex-M-Led-blinker-assembly
Function written in assembly for Xilinx PYNQ embedded systems, to turn on and off each of the 4 onboard leds in a left-to-right-to-left pattern

# Usage
The blinker() function should be called repeatedly, with the led changing to the next position on every call. 

# Description
The functionality was implemented with as few registers and processor cycles as possible here. This code only uses two registers, and saves on clock cycles by writing the GPIO address of the leds straight to a register (twice to save from using a third register), instead of reading it from memory. For this reason, the address may need to be modified if used on other hardware.
Left-to-right-to-left repeating pattern was achieved by incrementing a position variable up to "amount-of-leds" \*  2 - 2, and then determining the led index by substracting the current value from the maximum. A register is then set to 1 (0b0...0001) and shifted left by the determined index. This is then written into the GPIO register, to apply changes. If more than 4 leds are used, ldrb and strb instructions need to be switched out for ldr and str, and the and-operation bitmask 0xF0 extended to the required length. This will cost some performance, since the longer mask needs to be constructed over multiple processor cycles.
