.data
	pos: .byte 0		//8-bit variable for keeping track of position

.text

.global blinker


blinker:

	push {r0, r1}	//Push used registers to stack

	ldr r1, =pos	// Load address of pos to R1
	ldrb r0, [r1]	// Load contents of pos to R0

	add r0, r0, #1	// increment R0
	cmp r0, #6
	moveq r0, #0	// zero R0 if it became 6
	strb r0, [r1]	// store r0 at pos

	cmp r0, #3		// If R0 is higher than 3:
	rsbhi r0, r0, #6	//Correct position by substracting 6-R0
	mov r1, #1		// write immediate 1 to R1
	lsl r1, r1, r0	// shift R1 left by amount of R0
	
	
	movw r0, #0		// manually write address of leds to R0 to save 1-2 cycles
	movt r0, #0x4120
	ldrb r0, [r0]	// load contents of byte containing leds to R0
	
	// operating on a single byte allows the mask to fit into immediate value field:
	and r0, r0, #0xF0 	// zero 4 LSBs of R0
	orr r0, r0, r1		// set high the bit that is high in R1

	movw r1, #0		// manually write address of leds to R1	to avoid push/popping a third register
	movt r1, #0x4120
	strb r0, [r1]	// apply changes by storing to leds

	pop {r1, r0}	//Pop registers from stack
	bx lr			//Return to place where this function has been called.




