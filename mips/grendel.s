#
# Topological sort using an adjacency matrix. Maximum 4 nodes.
# 
# The expected output of this program is that the 1st 4 addresses of the data segment
# are [4,0,3,2]. should take ~2000 cycles in a single cycle procesor.
#

.data
res:
	.word -1-1-1-1
nodes:
        .byte   97 # a
        .byte   98 # b
        .byte   99 # c
        .byte   100 # d
adjacencymatrix:
        .word   6
        .word   0
        .word   0
        .word   3
visited:
	.byte 0 0 0 0
res_idx:
        .word   3
.text
	li $sp, 0x10011000
	li $fp, 0
	lui $ra, pump[31:16]
nop
nop
	ori $ra,$ra, pump[15:0]
	j main # jump to the starting location
pump:
	halt


main:
        addiu   $sp,$sp,-40 # MAIN
nop
nop
        sw      $31,36($sp)
        sw      $fp,32($sp)
        add    	$fp,$sp,$zero
nop
nop
        sw      $0,24($fp)
        j       main_loop_control

main_loop_body:
        lw      $4,24($fp)
	lui $ra, trucks[31:16]
nop
nop
	ori $ra,$ra, trucks[15:0]
nop
nop
        j     is_visited
        trucks:

        xori    $2,$2,0x1
nop
nop
        andi    $2,$2,0x00ff
nop
nop
        beq     $2,$0,kick
nop
nop

        lw      $4,24($fp)
nop
nop
        # addi 	$k0, $k0,1# breakpoint
	lui $ra, billowy[31:16]
nop
nop
	ori $ra,$ra, billowy[15:0]
nop
nop
        j     	topsort
        billowy:

kick:
        lw      $2,24($fp)
nop
nop
        addiu   $2,$2,1
nop
nop
        sw      $2,24($fp)
main_loop_control:
        lw      $2,24($fp)
nop
nop
        slti     $2,$2, 4
        beq	$2, $zero, hew # beq, j to simulate bne 
        j       main_loop_body
        hew:
        sw      $0,28($fp)
        j       welcome

wave:
        lw      $2,28($fp)
nop
nop
        addiu   $2,$2,1
nop
nop
        sw      $2,28($fp)
welcome:
        lw      $2,28($fp)
nop
nop
        slti    $2,$2,4
nop
nop
        xori	$2,$2,1 # xori 1, beq to simulate bne where val in [0,1]
nop
nop
        beq     $2,$0,wave
nop
nop

        move    $2,$0
        move    $sp,$fp
nop
nop
        lw      $31,36($sp)
        lw      $fp,32($sp)
        addiu   $sp,$sp,40
        jr       $ra
        
interest:
        lw      $4,24($fp)
        lui $ra, new[31:16]
nop
nop
	ori $ra,$ra, new[15:0]
        j	is_visited
	new:
        xori    $2,$2,0x1
nop
nop
        andi    $2,$2,0x00ff
nop
nop
        beq     $2,$0,tasteful

        lw      $4,24($fp)
        lui $ra, partner[31:16]
nop
nop
	ori $ra,$ra, partner[15:0]
        j     	topsort
        partner:

tasteful:
        addiu   $2,$fp,28
nop
nop
        move    $4,$2
        lui $ra, badge[31:16]
nop
nop
	ori $ra,$ra, badge[15:0]
        j     next_edge
        badge:
        sw      $2,24($fp)
        
turkey:
        lw      $3,24($fp)
        li      $2,-1
nop
nop
        beq	$3,$2,telling # beq, j to simulate bne
        j	interest
        telling:
	lui $v0, res_idx[31:16]
nop
nop
	ori $v0,$v0, res_idx[15:0]
nop
nop
	lw	$v0, 0($v0)
        addiu   $4,$2,-1
	lui $3, res_idx[31:16]
nop
nop
	ori $3,$3, res_idx[15:0]
nop
nop
        sw 	$4, 0($3)
	lui $4, res[31:16]
nop
nop
	ori $4,$4, res[15:0]
        #lui     $3,%hi(res_idx)
        #sw      $4,%lo(res_idx)($3)
        #lui     $4,%hi(res)
        sll     $3,$2,2
nop
nop
        srl	$3,$3,1
nop
nop
        sra	$3,$3,1
nop
nop
        sll     $3,$3,2
       
       	xor	$at, $ra, $2 # does nothing 
        nor	$at, $ra, $2 # does nothing 
        
	lui $2, res[31:16]
nop
nop
	ori $2,$2, res[15:0]
nop
nop
        andi	$at, $2, 0xffff # -1 will sign extend (according to assembler), but 0xffff won't
nop
nop
        addu 	$2, $4, $at
nop
nop
        addu    $2,$3,$2
        lw      $3,48($fp)
nop
nop
        sw      $3,0($2)
        move    $sp,$fp
nop
nop
        lw      $31,44($sp)
        lw      $fp,40($sp)
        addiu   $sp,$sp,48
        jr      $ra
   
topsort:
        addiu   $sp,$sp,-48
nop
nop
        sw      $31,44($sp)
        sw      $fp,40($sp)
        move    $fp,$sp
nop
nop
        sw      $4,48($fp)
        lw      $4,48($fp)
	lui $ra, verse[31:16]
nop
nop
	ori $ra,$ra, verse[15:0]
        j	mark_visited
        verse:

        addiu   $2,$fp,28
nop
        lw      $5,48($fp)
        move    $4,$2
	lui $ra, joyous[31:16]
nop
nop
	ori $ra,$ra, joyous[15:0]
        j	iterate_edges
        joyous:

        addiu   $2,$fp,28
nop
nop
        move    $4,$2
	lui $ra, whispering[31:16]
nop
nop
	ori $ra,$ra, whispering[15:0]
        j     	next_edge
        whispering:

        sw      $2,24($fp)
        j       turkey

iterate_edges:
        addiu   $sp,$sp,-24
nop
nop
        sw      $fp,20($sp)
nop
nop
        move    $fp,$sp
        subu	$at, $fp, $sp
nop
nop
        sw      $4,24($fp)
        sw      $5,28($fp)
        lw      $2,28($fp)
nop
nop
        sw      $2,8($fp)
        sw      $0,12($fp)
        lw      $2,24($fp)
        lw      $4,8($fp)

        lw      $3,12($fp)
nop
nop
        sw      $4,0($2)
        sw      $3,4($2)
        lw      $2,24($fp)
        move    $sp,$fp
nop
nop
        lw      $fp,20($sp)
        addiu   $sp,$sp,24
        jr      $ra
        
next_edge:
        addiu   $sp,$sp,-32
nop
nop
        sw      $31,28($sp)
        sw      $fp,24($sp)
nop
nop
        add	$fp,$zero,$sp
        sw      $4,32($fp)
        j       waggish

snail:
        lw      $2,32($fp)
nop
nop
        lw      $3,0($2)
        lw      $2,32($fp)
nop
nop
        lw      $2,4($2)
        move    $5,$2
        move    $4,$3
	lui $ra, induce[31:16]
nop
nop
	ori $ra,$ra, induce[15:0]
        j       has_edge
        induce:
        beq     $2,$0,quarter
nop
nop
        lw      $2,32($fp)
nop
nop
        lw      $2,4($2)
nop
nop
        addiu   $4,$2,1
        lw      $3,32($fp)
nop
nop
        sw      $4,4($3)
        j       cynical


quarter:
        lw      $2,32($fp)
nop
nop
        lw      $2,4($2)
nop
nop
        addiu   $3,$2,1
        lw      $2,32($fp)
nop
nop
        sw      $3,4($2)

waggish:
        lw      $2,32($fp)
nop
nop
        lw      $2,4($2)
nop
nop
        slti    $2,$2,4
nop
nop
        beq	$2,$zero,mark # beq, j to simulate bne 
nop
nop
        j	snail
        mark:
        li      $2,-1
nop
nop

cynical:
        move    $sp,$fp
nop
nop
        lw      $31,28($sp)
        lw      $fp,24($sp)
        addiu   $sp,$sp,32
        jr      $ra
has_edge:
        addiu   $sp,$sp,-32
nop
nop
        sw      $fp,28($sp)
nop
nop
        move    $fp,$sp
nop
nop
        sw      $4,32($fp)
        sw      $5,36($fp)
	lui $2, adjacencymatrix[31:16]
nop
nop
	ori $2,$2, adjacencymatrix[15:0]
        lw      $3,32($fp)
nop
nop
        sll     $3,$3,2
nop
nop
        addu    $2,$3,$2
nop
nop
        lw      $2,0($2)
nop
nop
        sw      $2,16($fp)
        li      $2,1

nop
nop
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       measley

look:
        lw      $2,8($fp)
nop
nop
        sll     $2,$2,1
nop
nop
        sw      $2,8($fp)
        lw      $2,12($fp)
nop
nop
        addiu   $2,$2,1
nop
nop
        sw      $2,12($fp)
measley:
        lw      $3,12($fp)
        lw      $2,36($fp)
nop
nop
        slt     $2,$3,$2
nop
nop
        beq     $2,$0,experience # beq, j to simulate bne 
nop
nop
        j 	look
       	experience:
        lw      $3,8($fp)
        lw      $2,16($fp)
nop
nop
        and     $2,$3,$2
nop
nop
        slt     $2,$0,$2
nop
nop
        andi    $2,$2,0x00ff
nop
nop
        move    $sp,$fp
nop
nop
        lw      $fp,28($sp)
        addiu   $sp,$sp,32
        jr      $ra
        
mark_visited:
        addiu   $sp,$sp,-32
nop
nop
        sw      $fp,28($sp)
nop
nop
        move    $fp,$sp
nop
nop
        sw      $4,32($fp)
        li      $2,1
nop
nop
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       recast

example:
        lw      $2,8($fp)
nop
nop
        sll     $2,$2,8
nop
nop
        sw      $2,8($fp)
        lw      $2,12($fp)
nop
nop
        addiu   $2,$2,1
nop
nop
        sw      $2,12($fp)
nop
nop
recast:
        lw      $3,12($fp)
        lw      $2,32($fp)
nop
nop
        slt     $2,$3,$2
nop
nop
        beq	$2,$zero,pat # beq, j to simulate bne
nop
nop
        j	example
        pat:

	lui $2, visited[31:16]
nop
nop
	ori $2,$2, visited[15:0]
nop
nop
        sw      $2,16($fp)
        lw      $2,16($fp)
nop
nop
        lw      $3,0($2)
        lw      $2,8($fp)
nop
nop
        or      $3,$3,$2
nop
nop
        lw      $2,16($fp)
nop
nop
        sw      $3,0($2)
        move    $sp,$fp
nop
nop
        lw      $fp,28($sp)
        addiu   $sp,$sp,32
        jr      $ra
        
is_visited:
        addiu   $sp,$sp,-32
nop
nop
        sw      $fp,28($sp)
nop
nop
        move    $fp,$sp
nop
nop
        sw      $4,32($fp)
        ori     $2,$zero,1
nop
nop
        sw      $2,8($fp)
        sw      $0,12($fp)
        j       evasive

justify:
        lw      $2,8($fp)
nop
nop
        sll     $2,$2,8
nop
nop
        sw      $2,8($fp)
        lw      $2,12($fp)
nop
nop
        addiu   $2,$2,1
nop
nop
        sw      $2,12($fp)
nop
nop
evasive:
        lw      $3,12($fp)
        lw      $2,32($fp)
nop
nop
        slt     $2,$3,$2
nop
nop
        beq	$2,$0,representitive # beq, j to simulate bne
nop
nop
        j     	justify
        representitive:

	lui $2, visited[31:16]
nop
nop
	ori $2,$2, visited[15:0]
nop
nop
        lw      $2,0($2)
nop
nop
        sw      $2,16($fp)
        lw      $3,16($fp)
nop
nop
        lw      $2,8($fp)
nop
nop
        and     $2,$3,$2
nop
nop
        slt     $2,$0,$2
nop
nop
        andi    $2,$2,0x00ff
nop
nop
        move    $sp,$fp
nop
nop
        lw      $fp,28($sp)
nop
nop
        addiu   $sp,$sp,32
        jr      $ra
