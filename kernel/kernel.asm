	.Code
insert_process:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	sw	a0, -12(s0) 
kernel_Lpcrel_hi0:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi0))
	lw	a0, 0(a0) 
	bnez	a0, kernel_LBB0_2 
	j	kernel_LBB0_1 
kernel_LBB0_1:
	lw	a0, -12(s0) 
kernel_Lpcrel_hi1:
	auipc	a1, %hi(%pcrel(current_process))
	addi	a1, a1, %lo(%larel(current_process,kernel_Lpcrel_hi1))
	sw	a0, 0(a1) 
	lw	a0, -12(s0) 
	sw	a0, 0(a0) 
	lw	a0, -12(s0) 
	sw	a0, 4(a0) 
	j	kernel_LBB0_3 
kernel_LBB0_2:
kernel_Lpcrel_hi2:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a1, a0, %lo(%larel(current_process,kernel_Lpcrel_hi2))
	lw	a0, 0(a1) 
	lw	a0, 0(a0) 
	lw	a2, -12(s0) 
	sw	a0, 0(a2) 
	lw	a0, 0(a1) 
	lw	a2, -12(s0) 
	sw	a0, 4(a2) 
	lw	a0, -12(s0) 
	lw	a1, 0(a1) 
	sw	a0, 0(a1) 
	lw	a0, -12(s0) 
	lw	a1, 0(a0) 
	sw	a0, 4(a1) 
	j	kernel_LBB0_3 
kernel_LBB0_3:
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end0:
	#	-- End function 
remove_process:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	sw	a0, -12(s0) 
	lw	a1, -12(s0) 
	lw	a0, 0(a1) 
	bne	a0, a1, kernel_LBB1_2 
	j	kernel_LBB1_1 
kernel_LBB1_1:
kernel_Lpcrel_hi3:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a1, a0, %lo(%larel(current_process,kernel_Lpcrel_hi3))
	li	a0, 0 
	sw	a0, 0(a1) 
	lw	a1, -12(s0) 
	sw	a0, 0(a1) 
	lw	a1, -12(s0) 
	sw	a0, 4(a1) 
	j	kernel_LBB1_5 
kernel_LBB1_2:
	lw	a0, -12(s0) 
kernel_Lpcrel_hi4:
	auipc	a1, %hi(%pcrel(current_process))
	addi	a1, a1, %lo(%larel(current_process,kernel_Lpcrel_hi4))
	lw	a1, 0(a1) 
	bne	a0, a1, kernel_LBB1_4 
	j	kernel_LBB1_3 
kernel_LBB1_3:
kernel_Lpcrel_hi5:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a1, a0, %lo(%larel(current_process,kernel_Lpcrel_hi5))
	lw	a0, 0(a1) 
	lw	a0, 0(a0) 
	sw	a0, 0(a1) 
	j	kernel_LBB1_4 
kernel_LBB1_4:
	lw	a1, -12(s0) 
	lw	a0, 4(a1) 
	lw	a1, 0(a1) 
	sw	a0, 4(a1) 
	lw	a1, -12(s0) 
	lw	a0, 0(a1) 
	lw	a1, 4(a1) 
	sw	a0, 0(a1) 
	lw	a1, -12(s0) 
	li	a0, 0 
	sw	a0, 0(a1) 
	lw	a1, -12(s0) 
	sw	a0, 4(a1) 
	j	kernel_LBB1_5 
kernel_LBB1_5:
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end1:
	#	-- End function 
cpu_scheduler:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	call	quantum_expired 
	beqz	a0, kernel_LBB2_2 
	j	kernel_LBB2_1 
kernel_LBB2_1:
kernel_Lpcrel_hi6:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a1, a0, %lo(%larel(current_process,kernel_Lpcrel_hi6))
	lw	a0, 0(a1) 
	lw	a0, 0(a0) 
	sw	a0, 0(a1) 
	li	a0, 256 
	sw	a0, -12(s0) 
	j	kernel_LBB2_3 
kernel_LBB2_2:
	li	a0, 0 
	sw	a0, -12(s0) 
	j	kernel_LBB2_3 
kernel_LBB2_3:
kernel_Lpcrel_hi7:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi7))
	lw	a2, 0(a0) 
	lw	a0, 12(a2) 
	lw	a1, 16(a2) 
	lw	a2, 8(a2) 
	lw	a3, -12(s0) 
	call	userspace_jump 
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end2:
	#	-- End function 
do_noop:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
kernel_Lpcrel_hi8:
	auipc	a0, %hi(%pcrel(kernel_L.str))
	addi	a0, a0, %lo(%larel(kernel_L.str,kernel_Lpcrel_hi8))
	call	print 
kernel_Lpcrel_hi9:
	auipc	a0, %hi(%pcrel(kernel_L.str.1))
	addi	a0, a0, %lo(%larel(kernel_L.str.1,kernel_Lpcrel_hi9))
	call	print 
kernel_Lpcrel_hi10:
	auipc	a0, %hi(%pcrel(kernel_L.str.2))
	addi	a0, a0, %lo(%larel(kernel_L.str.2,kernel_Lpcrel_hi10))
	call	print 
kernel_Lpcrel_hi11:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi11))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end3:
	#	-- End function 
deallocate_pages:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	sw	a0, -12(s0) 
	li	a0, 0 
	sw	a0, -16(s0) 
	j	kernel_LBB4_1 
kernel_LBB4_1:
	#	Child Loop BB4_5 Depth 2 
	lw	a1, -16(s0) 
	li	a0, 1023 
	bltu	a0, a1, kernel_LBB4_12 
	j	kernel_LBB4_2 
kernel_LBB4_2:
	lw	a0, -12(s0) 
	lw	a1, -16(s0) 
	slli	a1, a1, 2 
	add	a0, a0, a1 
	lw	a0, 0(a0) 
	lui	a1, 1048575 
	and	a0, a0, a1 
	sw	a0, -20(s0) 
	lw	a0, -20(s0) 
	bnez	a0, kernel_LBB4_4 
	j	kernel_LBB4_3 
kernel_LBB4_3:
	j	kernel_LBB4_11 
kernel_LBB4_4:
	li	a0, 0 
	sw	a0, -24(s0) 
	j	kernel_LBB4_5 
kernel_LBB4_5:
	#	=> This Inner Loop Header: Depth=2 
	lw	a1, -24(s0) 
	li	a0, 1023 
	bltu	a0, a1, kernel_LBB4_10 
	j	kernel_LBB4_6 
kernel_LBB4_6:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	slli	a1, a1, 2 
	add	a0, a0, a1 
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB4_8 
	j	kernel_LBB4_7 
kernel_LBB4_7:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	slli	a1, a1, 2 
	add	a0, a0, a1 
	lw	a0, 0(a0) 
	call	mm_deallocate 
	j	kernel_LBB4_8 
kernel_LBB4_8:
	j	kernel_LBB4_9 
kernel_LBB4_9:
	lw	a0, -24(s0) 
	addi	a0, a0, 1 
	sw	a0, -24(s0) 
	j	kernel_LBB4_5 
kernel_LBB4_10:
	j	kernel_LBB4_11 
kernel_LBB4_11:
	lw	a0, -16(s0) 
	addi	a0, a0, 1 
	sw	a0, -16(s0) 
	j	kernel_LBB4_1 
kernel_LBB4_12:
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end4:
	#	-- End function 
getlength:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	sw	a0, -16(s0) 
	lw	a0, -16(s0) 
	bnez	a0, kernel_LBB5_2 
	j	kernel_LBB5_1 
kernel_LBB5_1:
kernel_Lpcrel_hi12:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi12))
	lw	a0, 0(a0) 
	lw	a0, 0(a0) 
	srli	a0, a0, 6 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_2:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -32(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -32(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB5_4 
	j	kernel_LBB5_3 
kernel_LBB5_3:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_4:
	lw	a0, -16(s0) 
	call	search_directory 
	sw	a0, -20(s0) 
	lw	a0, -20(s0) 
	bnez	a0, kernel_LBB5_6 
	j	kernel_LBB5_5 
kernel_LBB5_5:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_6:
	lui	a0, 1 
	call	allocate 
	sw	a0, -24(s0) 
	lw	a0, -24(s0) 
	bnez	a0, kernel_LBB5_8 
	j	kernel_LBB5_7 
kernel_LBB5_7:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_8:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB5_10 
	j	kernel_LBB5_9 
kernel_LBB5_9:
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_10:
	lw	a0, -24(s0) 
	lw	a0, 0(a0) 
	sw	a0, -28(s0) 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, 0 
	sw	a0, -24(s0) 
kernel_Lpcrel_hi13:
	auipc	a0, %hi(%pcrel(kernel_L.str.3))
	addi	a0, a0, %lo(%larel(kernel_L.str.3,kernel_Lpcrel_hi13))
	call	print 
	lw	a0, -16(s0) 
	call	print 
kernel_Lpcrel_hi14:
	auipc	a0, %hi(%pcrel(kernel_L.str.4))
	addi	a0, a0, %lo(%larel(kernel_L.str.4,kernel_Lpcrel_hi14))
	call	print 
	lw	a0, -28(s0) 
	call	print_dec 
	lw	a0, -28(s0) 
	sw	a0, -12(s0) 
	j	kernel_LBB5_11 
kernel_LBB5_11:
	lw	a0, -12(s0) 
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end5:
	#	-- End function 
do_exit:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	sw	a0, -12(s0) 
kernel_Lpcrel_hi15:
	auipc	a0, %hi(%pcrel(kernel_L.str.5))
	addi	a0, a0, %lo(%larel(kernel_L.str.5,kernel_Lpcrel_hi15))
	call	print 
kernel_Lpcrel_hi16:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi16))
	sw	a0, -20(s0) # 4-byte Folded Spill 
	lw	a0, 0(a0) 
	lw	a0, 20(a0) 
	call	print_dec 
kernel_Lpcrel_hi17:
	auipc	a0, %hi(%pcrel(kernel_L.str.6))
	addi	a0, a0, %lo(%larel(kernel_L.str.6,kernel_Lpcrel_hi17))
	call	print 
	lw	a0, -12(s0) 
	call	print_dec 
kernel_Lpcrel_hi18:
	auipc	a0, %hi(%pcrel(kernel_L.str.2))
	addi	a0, a0, %lo(%larel(kernel_L.str.2,kernel_Lpcrel_hi18))
	call	print 
	lw	a0, -20(s0) # 4-byte Folded Reload 
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	call	deallocate_pages 
	lw	a0, -20(s0) # 4-byte Folded Reload 
	lw	a0, 0(a0) 
	sw	a0, -16(s0) 
	lw	a0, -16(s0) 
	call	remove_process 
	lw	a0, -16(s0) 
	call	deallocate 
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end6:
	#	-- End function 
do_run:
	#	%bb.0: 
	addi	sp, sp, -64 
	sw	ra, 60(sp) # 4-byte Folded Spill 
	sw	s0, 56(sp) # 4-byte Folded Spill 
	addi	s0, sp, 64 
	sw	a0, -16(s0) 
kernel_Lpcrel_hi19:
	auipc	a0, %hi(%pcrel(kernel_L.str.7))
	addi	a0, a0, %lo(%larel(kernel_L.str.7,kernel_Lpcrel_hi19))
	call	print 
	lw	a0, -16(s0) 
	call	print 
kernel_Lpcrel_hi20:
	auipc	a0, %hi(%pcrel(kernel_L.str.2))
	addi	a0, a0, %lo(%larel(kernel_L.str.2,kernel_Lpcrel_hi20))
	call	print 
kernel_Lpcrel_hi21:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi21))
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB7_2 
	j	kernel_LBB7_1 
kernel_LBB7_1:
kernel_Lpcrel_hi22:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi22))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	j	kernel_LBB7_2 
kernel_LBB7_2:
	call	mm_allocate 
	sw	a0, -20(s0) 
	li	a0, 0 
	sw	a0, -24(s0) 
	j	kernel_LBB7_3 
kernel_LBB7_3:
	lw	a1, -24(s0) 
	li	a0, 511 
	blt	a0, a1, kernel_LBB7_6 
	j	kernel_LBB7_4 
kernel_LBB7_4:
kernel_Lpcrel_hi23:
	auipc	a0, %hi(%pcrel(kernel_upt))
	addi	a0, a0, %lo(%larel(kernel_upt,kernel_Lpcrel_hi23))
	lw	a0, 0(a0) 
	lw	a1, -24(s0) 
	slli	a2, a1, 2 
	add	a0, a0, a2 
	lw	a0, 0(a0) 
	lw	a1, -20(s0) 
	add	a1, a1, a2 
	sw	a0, 0(a1) 
	j	kernel_LBB7_5 
kernel_LBB7_5:
	lw	a0, -24(s0) 
	addi	a0, a0, 1 
	sw	a0, -24(s0) 
	j	kernel_LBB7_3 
kernel_LBB7_6:
	lui	a0, 524288 
	sw	a0, -28(s0) 
	call	mm_allocate 
	sw	a0, -32(s0) 
	li	a0, 84 
	call	allocate 
	sw	a0, -36(s0) 
	lw	a0, -36(s0) 
	bnez	a0, kernel_LBB7_8 
	j	kernel_LBB7_7 
kernel_LBB7_7:
	lw	a0, -32(s0) 
	call	mm_deallocate 
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB7_19 
kernel_LBB7_8:
	lw	a0, -16(s0) 
	call	getlength 
	sw	a0, -40(s0) 
	lw	a0, -40(s0) 
	lui	a1, 1 
	addi	a1, a1, -1 
	add	a0, a0, a1 
	srai	a1, a0, 31 
	srli	a1, a1, 20 
	add	a0, a0, a1 
	srai	a0, a0, 12 
	sw	a0, -44(s0) 
	li	a0, 0 
	sw	a0, -48(s0) 
	j	kernel_LBB7_9 
kernel_LBB7_9:
	lw	a0, -48(s0) 
	lw	a1, -44(s0) 
	bge	a0, a1, kernel_LBB7_14 
	j	kernel_LBB7_10 
kernel_LBB7_10:
	call	mm_allocate 
	sw	a0, -32(s0) 
	lw	a0, -32(s0) 
	bnez	a0, kernel_LBB7_12 
	j	kernel_LBB7_11 
kernel_LBB7_11:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -3 
	sw	a0, -12(s0) 
	j	kernel_LBB7_19 
kernel_LBB7_12:
	lw	a0, -20(s0) 
	lw	a1, -28(s0) 
	lw	a2, -48(s0) 
	slli	a2, a2, 12 
	add	a1, a1, a2 
	lw	a2, -32(s0) 
	li	a3, 236 
	call	map_page 
	j	kernel_LBB7_13 
kernel_LBB7_13:
	lw	a0, -48(s0) 
	addi	a0, a0, 1 
	sw	a0, -48(s0) 
	j	kernel_LBB7_9 
kernel_LBB7_14:
	lw	a0, -20(s0) 
	call	set_pt 
	lw	a0, -28(s0) 
	lw	a1, -16(s0) 
	lw	a2, -40(s0) 
	call	read_filename_to_buffer 
	sw	a0, -52(s0) 
kernel_Lpcrel_hi24:
	auipc	a0, %hi(%pcrel(kernel_upt))
	addi	a0, a0, %lo(%larel(kernel_upt,kernel_Lpcrel_hi24))
	lw	a0, 0(a0) 
	call	set_pt 
	lw	a0, -52(s0) 
	bgez	a0, kernel_LBB7_18 
	j	kernel_LBB7_15 
kernel_LBB7_15:
	lw	a0, -32(s0) 
	call	mm_deallocate 
	lw	a0, -52(s0) 
	li	a1, -2 
	bne	a0, a1, kernel_LBB7_17 
	j	kernel_LBB7_16 
kernel_LBB7_16:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB7_19 
kernel_LBB7_17:
	li	a0, -4 
	sw	a0, -12(s0) 
	j	kernel_LBB7_19 
kernel_LBB7_18:
	lw	a1, -36(s0) 
	lui	a0, 524288 
	sw	a0, 12(a1) 
	lw	a1, -36(s0) 
	li	a0, -4 
	sw	a0, 16(a1) 
kernel_Lpcrel_hi25:
	auipc	a0, %hi(%pcrel(next_process_ID))
	addi	a2, a0, %lo(%larel(next_process_ID,kernel_Lpcrel_hi25))
	lw	a0, 0(a2) 
	addi	a1, a0, 1 
	sw	a1, 0(a2) 
	lw	a1, -36(s0) 
	sw	a0, 20(a1) 
	lw	a0, -20(s0) 
	lw	a1, -36(s0) 
	sw	a0, 8(a1) 
	lw	a0, -36(s0) 
	addi	a0, a0, 24 
	lw	a1, -16(s0) 
	li	a2, 60 
	call	string_copy 
	lw	a0, -36(s0) 
	call	insert_process 
	lw	a0, -36(s0) 
	lw	a0, 20(a0) 
	sw	a0, -12(s0) 
	j	kernel_LBB7_19 
kernel_LBB7_19:
	lw	a0, -12(s0) 
	lw	ra, 60(sp) # 4-byte Folded Reload 
	lw	s0, 56(sp) # 4-byte Folded Reload 
	addi	sp, sp, 64 
	ret	
kernel_Lfunc_end7:
	#	-- End function 
do_print:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	sw	a0, -12(s0) 
	lw	a0, -12(s0) 
	call	print 
kernel_Lpcrel_hi26:
	auipc	a0, %hi(%pcrel(kernel_L.str.2))
	addi	a0, a0, %lo(%larel(kernel_L.str.2,kernel_Lpcrel_hi26))
	call	print 
kernel_Lpcrel_hi27:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi27))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	li	a0, 0 
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end8:
	#	-- End function 
do_invalid_address:
	#	%bb.0: 
	addi	sp, sp, -48 
	sw	ra, 44(sp) # 4-byte Folded Spill 
	sw	s0, 40(sp) # 4-byte Folded Spill 
	addi	s0, sp, 48 
	sw	a0, -12(s0) 
	lw	a0, -12(s0) 
	srli	a0, a0, 22 
	sw	a0, -16(s0) 
	lw	a0, -12(s0) 
	slli	a0, a0, 10 
	srli	a0, a0, 22 
	sw	a0, -20(s0) 
kernel_Lpcrel_hi28:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi28))
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	lw	a1, -16(s0) 
	slli	a1, a1, 2 
	add	a0, a0, a1 
	lw	a0, 0(a0) 
	sw	a0, -24(s0) 
	lw	a0, -24(s0) 
	lui	a1, 1048575 
	and	a0, a0, a1 
	sw	a0, -28(s0) 
	lw	a0, -24(s0) 
	beqz	a0, kernel_LBB9_3 
	j	kernel_LBB9_1 
kernel_LBB9_1:
	lw	a0, -28(s0) 
	lw	a1, -20(s0) 
	slli	a1, a1, 2 
	add	a0, a0, a1 
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB9_3 
	j	kernel_LBB9_2 
kernel_LBB9_2:
kernel_Lpcrel_hi29:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi29))
	sw	a0, -40(s0) # 4-byte Folded Spill 
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	call	deallocate_pages 
	lw	a0, -40(s0) # 4-byte Folded Reload 
	lw	a0, 0(a0) 
	sw	a0, -32(s0) 
	lw	a0, -32(s0) 
	call	remove_process 
	lw	a0, -32(s0) 
	call	deallocate 
	lw	a0, -40(s0) # 4-byte Folded Reload 
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	call	mm_deallocate 
	j	kernel_LBB9_6 
kernel_LBB9_3:
	call	mm_allocate 
	sw	a0, -36(s0) 
	lw	a0, -36(s0) 
	bnez	a0, kernel_LBB9_5 
	j	kernel_LBB9_4 
kernel_LBB9_4:
	j	kernel_LBB9_6 
kernel_LBB9_5:
kernel_Lpcrel_hi30:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi30))
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	lw	a1, -12(s0) 
	lw	a2, -36(s0) 
	li	a3, 224 
	call	map_page 
	j	kernel_LBB9_6 
kernel_LBB9_6:
	lw	ra, 44(sp) # 4-byte Folded Reload 
	lw	s0, 40(sp) # 4-byte Folded Reload 
	addi	sp, sp, 48 
	ret	
kernel_Lfunc_end9:
	#	-- End function 
getdir:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	sw	a0, -12(s0) 
	lw	a0, -12(s0) 
	bnez	a0, kernel_LBB10_2 
	j	kernel_LBB10_1 
kernel_LBB10_1:
	j	kernel_LBB10_7 
kernel_LBB10_2:
kernel_Lpcrel_hi31:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi31))
	lw	a0, 0(a0) 
	lw	a0, 0(a0) 
	srli	a0, a0, 6 
	sw	a0, -16(s0) 
	li	a0, 0 
	sw	a0, -20(s0) 
	j	kernel_LBB10_3 
kernel_LBB10_3:
	lw	a0, -20(s0) 
	lw	a1, -16(s0) 
	bge	a0, a1, kernel_LBB10_6 
	j	kernel_LBB10_4 
kernel_LBB10_4:
	lw	a0, -12(s0) 
	lw	a2, -20(s0) 
	slli	a1, a2, 2 
	slli	a2, a2, 6 
	sub	a1, a2, a1 
	add	a0, a0, a1 
kernel_Lpcrel_hi32:
	auipc	a1, %hi(%pcrel(directory_entries))
	addi	a1, a1, %lo(%larel(directory_entries,kernel_Lpcrel_hi32))
	lw	a1, 0(a1) 
	add	a1, a1, a2 
	addi	a1, a1, 4 
	li	a2, 60 
	call	string_copy 
	j	kernel_LBB10_5 
kernel_LBB10_5:
	lw	a0, -20(s0) 
	addi	a0, a0, 1 
	sw	a0, -20(s0) 
	j	kernel_LBB10_3 
kernel_LBB10_6:
kernel_Lpcrel_hi33:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi33))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -12(s0) 
	lw	a1, -16(s0) 
	call	print_array 
	j	kernel_LBB10_7 
kernel_LBB10_7:
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end10:
	#	-- End function 
read:
	#	%bb.0: 
	addi	sp, sp, -64 
	sw	ra, 60(sp) # 4-byte Folded Spill 
	sw	s0, 56(sp) # 4-byte Folded Spill 
	addi	s0, sp, 64 
	sw	a0, -16(s0) 
	sw	a1, -20(s0) 
	sw	a2, -24(s0) 
	sw	a3, -28(s0) 
kernel_Lpcrel_hi34:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi34))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -16(s0) 
	bnez	a0, kernel_LBB11_2 
	j	kernel_LBB11_1 
kernel_LBB11_1:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_2:
	lw	a0, -28(s0) 
	bnez	a0, kernel_LBB11_4 
	j	kernel_LBB11_3 
kernel_LBB11_3:
	li	a0, -4 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_4:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -52(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -52(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB11_6 
	j	kernel_LBB11_5 
kernel_LBB11_5:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_6:
	lw	a0, -16(s0) 
	call	search_directory 
	sw	a0, -32(s0) 
	lw	a0, -32(s0) 
	bnez	a0, kernel_LBB11_8 
	j	kernel_LBB11_7 
kernel_LBB11_7:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_8:
	lui	a0, 1 
	call	allocate 
	sw	a0, -36(s0) 
	lw	a0, -36(s0) 
	bnez	a0, kernel_LBB11_10 
	j	kernel_LBB11_9 
kernel_LBB11_9:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_10:
	lw	a0, -32(s0) 
	lw	a1, -36(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB11_12 
	j	kernel_LBB11_11 
kernel_LBB11_11:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_12:
	lw	a0, -36(s0) 
	lw	a0, 0(a0) 
	sw	a0, -40(s0) 
	lw	a0, -20(s0) 
	bltz	a0, kernel_LBB11_15 
	j	kernel_LBB11_13 
kernel_LBB11_13:
	lw	a0, -24(s0) 
	bltz	a0, kernel_LBB11_15 
	j	kernel_LBB11_14 
kernel_LBB11_14:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	add	a1, a0, a1 
	lw	a0, -40(s0) 
	bge	a0, a1, kernel_LBB11_16 
	j	kernel_LBB11_15 
kernel_LBB11_15:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -3 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_16:
	lw	a0, -40(s0) 
	lui	a1, 1 
	addi	a1, a1, -1 
	add	a0, a0, a1 
	srai	a1, a0, 31 
	srli	a1, a1, 20 
	add	a0, a0, a1 
	srai	a0, a0, 12 
	sw	a0, -44(s0) 
	lw	a0, -44(s0) 
	slli	a0, a0, 12 
	call	allocate 
	sw	a0, -48(s0) 
	lw	a0, -48(s0) 
	bnez	a0, kernel_LBB11_18 
	j	kernel_LBB11_17 
kernel_LBB11_17:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_18:
	lw	a0, -48(s0) 
	lw	a1, -36(s0) 
	lw	a2, -40(s0) 
	call	read_inode_to_buffer 
	bgez	a0, kernel_LBB11_20 
	j	kernel_LBB11_19 
kernel_LBB11_19:
	lw	a0, -48(s0) 
	call	deallocate 
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_20:
	lw	a0, -48(s0) 
	lw	a1, -20(s0) 
	add	a0, a0, a1 
kernel_Lpcrel_hi35:
	auipc	a1, %hi(%pcrel(DMA_portal_ptr))
	addi	a1, a1, %lo(%larel(DMA_portal_ptr,kernel_Lpcrel_hi35))
	lw	a2, 0(a1) 
	sw	a0, 0(a2) 
	lw	a0, -28(s0) 
	lw	a2, 0(a1) 
	sw	a0, 4(a2) 
	lw	a0, -24(s0) 
	lw	a1, 0(a1) 
	sw	a0, 8(a1) 
	lw	a0, -48(s0) 
	call	deallocate 
	lw	a0, -36(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	sw	a0, -12(s0) 
	j	kernel_LBB11_21 
kernel_LBB11_21:
	lw	a0, -12(s0) 
	lw	ra, 60(sp) # 4-byte Folded Reload 
	lw	s0, 56(sp) # 4-byte Folded Reload 
	addi	sp, sp, 64 
	ret	
kernel_Lfunc_end11:
	#	-- End function 
write:
	#	%bb.0: 
	addi	sp, sp, -80 
	sw	ra, 76(sp) # 4-byte Folded Spill 
	sw	s0, 72(sp) # 4-byte Folded Spill 
	addi	s0, sp, 80 
	sw	a0, -16(s0) 
	sw	a1, -20(s0) 
	sw	a2, -24(s0) 
	sw	a3, -28(s0) 
kernel_Lpcrel_hi36:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi36))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -16(s0) 
	bnez	a0, kernel_LBB12_2 
	j	kernel_LBB12_1 
kernel_LBB12_1:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_2:
	lw	a0, -28(s0) 
	bnez	a0, kernel_LBB12_4 
	j	kernel_LBB12_3 
kernel_LBB12_3:
	li	a0, -4 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_4:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -76(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -76(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB12_6 
	j	kernel_LBB12_5 
kernel_LBB12_5:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_6:
	lw	a0, -16(s0) 
	call	search_directory 
	sw	a0, -32(s0) 
	lw	a0, -32(s0) 
	bnez	a0, kernel_LBB12_8 
	j	kernel_LBB12_7 
kernel_LBB12_7:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_8:
	lui	a0, 1 
	call	allocate 
	sw	a0, -36(s0) 
	lw	a0, -36(s0) 
	bnez	a0, kernel_LBB12_10 
	j	kernel_LBB12_9 
kernel_LBB12_9:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_10:
	lw	a0, -32(s0) 
	lw	a1, -36(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB12_12 
	j	kernel_LBB12_11 
kernel_LBB12_11:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_12:
	lw	a0, -36(s0) 
	lw	a0, 0(a0) 
	sw	a0, -40(s0) 
	lw	a0, -20(s0) 
	bltz	a0, kernel_LBB12_14 
	j	kernel_LBB12_13 
kernel_LBB12_13:
	lw	a0, -24(s0) 
	bgez	a0, kernel_LBB12_15 
	j	kernel_LBB12_14 
kernel_LBB12_14:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -3 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_15:
	lw	a0, -40(s0) 
	lui	a1, 1 
	addi	a1, a1, -1 
	add	a0, a0, a1 
	srai	a1, a0, 31 
	srli	a1, a1, 20 
	add	a0, a0, a1 
	srai	a0, a0, 12 
	sw	a0, -44(s0) 
	lw	a0, -44(s0) 
	slli	a0, a0, 12 
	call	allocate 
	sw	a0, -48(s0) 
	lw	a0, -48(s0) 
	bnez	a0, kernel_LBB12_17 
	j	kernel_LBB12_16 
kernel_LBB12_16:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_17:
	lw	a0, -48(s0) 
	lw	a1, -36(s0) 
	lw	a2, -40(s0) 
	call	read_inode_to_buffer 
	bgez	a0, kernel_LBB12_19 
	j	kernel_LBB12_18 
kernel_LBB12_18:
	lw	a0, -48(s0) 
	call	deallocate 
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_19:
	lw	a0, -24(s0) 
	lw	a1, -20(s0) 
	add	a1, a0, a1 
	lw	a0, -40(s0) 
	bge	a0, a1, kernel_LBB12_34 
	j	kernel_LBB12_20 
kernel_LBB12_20:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	add	a1, a0, a1 
	lui	a0, 1 
	addi	a2, a0, -1 
	add	a1, a1, a2 
	srai	a2, a1, 31 
	srli	a2, a2, 20 
	add	a1, a1, a2 
	srai	a1, a1, 12 
	lw	a2, -44(s0) 
	sub	a1, a1, a2 
	sw	a1, -52(s0) 
	lw	a1, -20(s0) 
	lw	a2, -24(s0) 
	add	a1, a1, a2 
	sw	a1, -40(s0) 
	lw	a1, -40(s0) 
	lw	a2, -36(s0) 
	sw	a1, 0(a2) 
kernel_Lpcrel_hi37:
	auipc	a1, %hi(%pcrel(superblock))
	addi	a1, a1, %lo(%larel(superblock,kernel_Lpcrel_hi37))
	lw	a1, 0(a1) 
	lw	a1, 8(a1) 
	sw	a1, -56(s0) 
	call	allocate 
	sw	a0, -60(s0) 
	lw	a0, -60(s0) 
	bnez	a0, kernel_LBB12_22 
	j	kernel_LBB12_21 
kernel_LBB12_21:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_22:
	lw	a0, -56(s0) 
	lw	a1, -60(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB12_24 
	j	kernel_LBB12_23 
kernel_LBB12_23:
	lw	a0, -36(s0) 
	call	deallocate 
	lw	a0, -60(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_24:
	li	a0, 0 
	sw	a0, -64(s0) 
	j	kernel_LBB12_25 
kernel_LBB12_25:
	lw	a0, -64(s0) 
	lw	a1, -52(s0) 
	bge	a0, a1, kernel_LBB12_31 
	j	kernel_LBB12_26 
kernel_LBB12_26:
kernel_Lpcrel_hi38:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi38))
	lw	a0, 0(a0) 
	lw	a1, -60(s0) 
	call	alloc_block 
	sw	a0, -68(s0) 
	lw	a0, -68(s0) 
	bnez	a0, kernel_LBB12_28 
	j	kernel_LBB12_27 
kernel_LBB12_27:
	lw	a0, -36(s0) 
	call	deallocate 
	lw	a0, -60(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_28:
	lw	a0, -68(s0) 
	lw	a1, -36(s0) 
	lw	a2, -44(s0) 
	lw	a3, -64(s0) 
	add	a2, a2, a3 
	slli	a2, a2, 2 
	add	a1, a1, a2 
	sw	a0, 32(a1) 
	j	kernel_LBB12_29 
kernel_LBB12_29:
	j	kernel_LBB12_30 
kernel_LBB12_30:
	lw	a0, -64(s0) 
	addi	a0, a0, 1 
	sw	a0, -64(s0) 
	j	kernel_LBB12_25 
kernel_LBB12_31:
	lw	a0, -56(s0) 
	lw	a1, -60(s0) 
	call	bd_write_block 
	bgez	a0, kernel_LBB12_33 
	j	kernel_LBB12_32 
kernel_LBB12_32:
	lw	a0, -36(s0) 
	call	deallocate 
	lw	a0, -60(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_33:
	lw	a0, -60(s0) 
	call	deallocate 
	lw	a0, -40(s0) 
	lui	a1, 1 
	addi	a1, a1, -1 
	add	a0, a0, a1 
	srai	a1, a0, 31 
	srli	a1, a1, 20 
	add	a0, a0, a1 
	srai	a0, a0, 12 
	sw	a0, -44(s0) 
	j	kernel_LBB12_34 
kernel_LBB12_34:
	lw	a0, -28(s0) 
kernel_Lpcrel_hi39:
	auipc	a1, %hi(%pcrel(DMA_portal_ptr))
	addi	a1, a1, %lo(%larel(DMA_portal_ptr,kernel_Lpcrel_hi39))
	lw	a2, 0(a1) 
	sw	a0, 0(a2) 
	lw	a0, -48(s0) 
	lw	a2, -20(s0) 
	add	a0, a0, a2 
	lw	a2, 0(a1) 
	sw	a0, 4(a2) 
	lw	a0, -24(s0) 
	lw	a1, 0(a1) 
	sw	a0, 8(a1) 
	li	a0, 0 
	sw	a0, -72(s0) 
	j	kernel_LBB12_35 
kernel_LBB12_35:
	lw	a0, -72(s0) 
	lw	a1, -44(s0) 
	bge	a0, a1, kernel_LBB12_40 
	j	kernel_LBB12_36 
kernel_LBB12_36:
	lw	a0, -36(s0) 
	lw	a2, -72(s0) 
	slli	a1, a2, 2 
	add	a0, a0, a1 
	lw	a0, 32(a0) 
	lw	a1, -48(s0) 
	slli	a2, a2, 12 
	add	a1, a1, a2 
	call	bd_write_block 
	bgez	a0, kernel_LBB12_38 
	j	kernel_LBB12_37 
kernel_LBB12_37:
	lw	a0, -48(s0) 
	call	deallocate 
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_38:
	j	kernel_LBB12_39 
kernel_LBB12_39:
	lw	a0, -72(s0) 
	addi	a0, a0, 1 
	sw	a0, -72(s0) 
	j	kernel_LBB12_35 
kernel_LBB12_40:
	lw	a0, -32(s0) 
	lw	a1, -36(s0) 
	call	bd_write_block 
	bgez	a0, kernel_LBB12_42 
	j	kernel_LBB12_41 
kernel_LBB12_41:
	lw	a0, -36(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_42:
	lw	a0, -48(s0) 
	call	deallocate 
	lw	a0, -36(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	sw	a0, -12(s0) 
	j	kernel_LBB12_43 
kernel_LBB12_43:
	lw	a0, -12(s0) 
	lw	ra, 76(sp) # 4-byte Folded Reload 
	lw	s0, 72(sp) # 4-byte Folded Reload 
	addi	sp, sp, 80 
	ret	
kernel_Lfunc_end12:
	#	-- End function 
create:
	#	%bb.0: 
	addi	sp, sp, -48 
	sw	ra, 44(sp) # 4-byte Folded Spill 
	sw	s0, 40(sp) # 4-byte Folded Spill 
	addi	s0, sp, 48 
	sw	a0, -16(s0) 
kernel_Lpcrel_hi40:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi40))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -16(s0) 
	bnez	a0, kernel_LBB13_2 
	j	kernel_LBB13_1 
kernel_LBB13_1:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_2:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -44(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -44(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB13_4 
	j	kernel_LBB13_3 
kernel_LBB13_3:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_4:
	lw	a0, -16(s0) 
	call	search_directory 
	sw	a0, -20(s0) 
	lw	a0, -20(s0) 
	beqz	a0, kernel_LBB13_6 
	j	kernel_LBB13_5 
kernel_LBB13_5:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_6:
	lui	a0, 1 
	call	allocate 
	sw	a0, -24(s0) 
	lw	a0, -24(s0) 
	bnez	a0, kernel_LBB13_8 
	j	kernel_LBB13_7 
kernel_LBB13_7:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_8:
	lui	a0, 1 
	call	allocate 
	sw	a0, -28(s0) 
	lw	a0, -28(s0) 
	bnez	a0, kernel_LBB13_10 
	j	kernel_LBB13_9 
kernel_LBB13_9:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_10:
	lw	a1, -28(s0) 
	li	a0, 0 
	sw	a0, 0(a1) 
	lw	a1, -28(s0) 
	li	a0, 1 
	sw	a0, 4(a1) 
kernel_Lpcrel_hi41:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi41))
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	sw	a0, -32(s0) 
	lw	a0, -24(s0) 
	bnez	a0, kernel_LBB13_12 
	j	kernel_LBB13_11 
kernel_LBB13_11:
	lw	a0, -28(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_12:
	lw	a0, -32(s0) 
	lw	a1, -24(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB13_14 
	j	kernel_LBB13_13 
kernel_LBB13_13:
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_14:
kernel_Lpcrel_hi42:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi42))
	lw	a0, 0(a0) 
	lw	a1, -24(s0) 
	call	alloc_block 
	sw	a0, -20(s0) 
	lw	a0, -20(s0) 
	bnez	a0, kernel_LBB13_16 
	j	kernel_LBB13_15 
kernel_LBB13_15:
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_16:
kernel_Lpcrel_hi43:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi43))
	sw	a0, -48(s0) # 4-byte Folded Spill 
	lw	a0, 0(a0) 
	lw	a0, 0(a0) 
	srli	a0, a0, 6 
	sw	a0, -36(s0) 
kernel_Lpcrel_hi44:
	auipc	a0, %hi(%pcrel(directory_entries))
	addi	a0, a0, %lo(%larel(directory_entries,kernel_Lpcrel_hi44))
	lw	a0, 0(a0) 
	lw	a1, -36(s0) 
	slli	a1, a1, 6 
	add	a0, a0, a1 
	sw	a0, -40(s0) 
	lw	a0, -20(s0) 
	lw	a1, -40(s0) 
	sw	a0, 0(a1) 
	lw	a0, -40(s0) 
	addi	a0, a0, 4 
	lw	a1, -16(s0) 
	li	a2, 60 
	call	string_copy 
	#	kill: def $x11 killed $x10 
	lw	a0, -48(s0) # 4-byte Folded Reload 
	lw	a1, 0(a0) 
	lw	a0, 0(a1) 
	addi	a0, a0, 64 
	sw	a0, 0(a1) 
	lw	a0, -20(s0) 
	lw	a1, -28(s0) 
	call	bd_write_block 
	bgez	a0, kernel_LBB13_18 
	j	kernel_LBB13_17 
kernel_LBB13_17:
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_18:
	lw	a0, -32(s0) 
	lw	a1, -24(s0) 
	call	bd_write_block 
	bgez	a0, kernel_LBB13_20 
	j	kernel_LBB13_19 
kernel_LBB13_19:
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_20:
kernel_Lpcrel_hi45:
	auipc	a0, %hi(%pcrel(kernel_L.str.8))
	addi	a0, a0, %lo(%larel(kernel_L.str.8,kernel_Lpcrel_hi45))
	call	print 
	lw	a0, -16(s0) 
	call	search_directory 
	bnez	a0, kernel_LBB13_22 
	j	kernel_LBB13_21 
kernel_LBB13_21:
kernel_Lpcrel_hi46:
	auipc	a0, %hi(%pcrel(kernel_L.str.9))
	addi	a0, a0, %lo(%larel(kernel_L.str.9,kernel_Lpcrel_hi46))
	call	print 
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_22:
	lw	a0, -28(s0) 
	call	deallocate 
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, 0 
	sw	a0, -12(s0) 
	j	kernel_LBB13_23 
kernel_LBB13_23:
	lw	a0, -12(s0) 
	lw	ra, 44(sp) # 4-byte Folded Reload 
	lw	s0, 40(sp) # 4-byte Folded Reload 
	addi	sp, sp, 48 
	ret	
kernel_Lfunc_end13:
	#	-- End function 
find_and_delete_dir_entry:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	sw	a0, -16(s0) 
kernel_Lpcrel_hi47:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi47))
	lw	a0, 0(a0) 
	lw	a0, 0(a0) 
	srli	a0, a0, 6 
	sw	a0, -20(s0) 
	li	a0, 0 
	sw	a0, -24(s0) 
	j	kernel_LBB14_1 
kernel_LBB14_1:
	lw	a0, -24(s0) 
	lw	a1, -20(s0) 
	bge	a0, a1, kernel_LBB14_6 
	j	kernel_LBB14_2 
kernel_LBB14_2:
kernel_Lpcrel_hi48:
	auipc	a0, %hi(%pcrel(directory_entries))
	addi	a0, a0, %lo(%larel(directory_entries,kernel_Lpcrel_hi48))
	lw	a0, 0(a0) 
	lw	a1, -24(s0) 
	slli	a1, a1, 6 
	add	a0, a0, a1 
	addi	a0, a0, 4 
	lw	a1, -16(s0) 
	li	a2, 60 
	call	string_compare 
	bnez	a0, kernel_LBB14_4 
	j	kernel_LBB14_3 
kernel_LBB14_3:
kernel_Lpcrel_hi49:
	auipc	a0, %hi(%pcrel(directory_entries))
	addi	a0, a0, %lo(%larel(directory_entries,kernel_Lpcrel_hi49))
	lw	a2, 0(a0) 
	lw	a1, -20(s0) 
	slli	a1, a1, 6 
	add	a1, a1, a2 
	lw	a1, -64(a1) 
	lw	a3, -24(s0) 
	slli	a3, a3, 6 
	add	a2, a2, a3 
	sw	a1, 0(a2) 
	lw	a2, 0(a0) 
	lw	a0, -24(s0) 
	slli	a0, a0, 6 
	add	a0, a2, a0 
	addi	a0, a0, 4 
	lw	a1, -20(s0) 
	slli	a1, a1, 6 
	add	a1, a1, a2 
	addi	a1, a1, -60 
	li	a2, 60 
	call	string_copy 
kernel_Lpcrel_hi50:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi50))
	lw	a1, 0(a0) 
	lw	a0, 0(a1) 
	addi	a0, a0, -64 
	sw	a0, 0(a1) 
	li	a0, 0 
	sw	a0, -12(s0) 
	j	kernel_LBB14_7 
kernel_LBB14_4:
	j	kernel_LBB14_5 
kernel_LBB14_5:
	lw	a0, -24(s0) 
	addi	a0, a0, 1 
	sw	a0, -24(s0) 
	j	kernel_LBB14_1 
kernel_LBB14_6:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB14_7 
kernel_LBB14_7:
	lw	a0, -12(s0) 
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end14:
	#	-- End function 
delete:
	#	%bb.0: 
	addi	sp, sp, -48 
	sw	ra, 44(sp) # 4-byte Folded Spill 
	sw	s0, 40(sp) # 4-byte Folded Spill 
	addi	s0, sp, 48 
	sw	a0, -16(s0) 
kernel_Lpcrel_hi51:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi51))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -16(s0) 
	beqz	a0, kernel_LBB15_2 
	j	kernel_LBB15_1 
kernel_LBB15_1:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -44(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -44(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB15_3 
	j	kernel_LBB15_2 
kernel_LBB15_2:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_3:
	lw	a0, -16(s0) 
	call	search_directory 
	sw	a0, -20(s0) 
	lw	a0, -20(s0) 
	bnez	a0, kernel_LBB15_5 
	j	kernel_LBB15_4 
kernel_LBB15_4:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_5:
	lui	a0, 1 
	call	allocate 
	sw	a0, -24(s0) 
	lw	a0, -24(s0) 
	bnez	a0, kernel_LBB15_7 
	j	kernel_LBB15_6 
kernel_LBB15_6:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_7:
	lw	a0, -20(s0) 
	lw	a1, -24(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB15_9 
	j	kernel_LBB15_8 
kernel_LBB15_8:
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_9:
	lui	a0, 1 
	call	allocate 
	sw	a0, -28(s0) 
	lw	a0, -28(s0) 
	bnez	a0, kernel_LBB15_11 
	j	kernel_LBB15_10 
kernel_LBB15_10:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_11:
kernel_Lpcrel_hi52:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi52))
	lw	a0, 0(a0) 
	lw	a0, 8(a0) 
	sw	a0, -32(s0) 
	lw	a0, -28(s0) 
	bnez	a0, kernel_LBB15_13 
	j	kernel_LBB15_12 
kernel_LBB15_12:
	lw	a0, -24(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_13:
	lw	a0, -32(s0) 
	lw	a1, -28(s0) 
	call	bd_read_block 
	bgez	a0, kernel_LBB15_15 
	j	kernel_LBB15_14 
kernel_LBB15_14:
	lw	a0, -24(s0) 
	call	deallocate 
	lw	a0, -28(s0) 
	call	deallocate 
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_15:
	lw	a0, -24(s0) 
	lw	a0, 0(a0) 
	lui	a1, 1 
	addi	a1, a1, -1 
	add	a0, a0, a1 
	srli	a0, a0, 12 
	sw	a0, -36(s0) 
	li	a0, 0 
	sw	a0, -40(s0) 
	j	kernel_LBB15_16 
kernel_LBB15_16:
	lw	a0, -40(s0) 
	lw	a1, -36(s0) 
	bge	a0, a1, kernel_LBB15_19 
	j	kernel_LBB15_17 
kernel_LBB15_17:
	lw	a0, -28(s0) 
	lw	a1, -24(s0) 
	lw	a2, -40(s0) 
	slli	a2, a2, 2 
	add	a1, a1, a2 
	lw	a1, 32(a1) 
	call	mark_free 
	j	kernel_LBB15_18 
kernel_LBB15_18:
	lw	a0, -40(s0) 
	addi	a0, a0, 1 
	sw	a0, -40(s0) 
	j	kernel_LBB15_16 
kernel_LBB15_19:
	lw	a0, -16(s0) 
	call	find_and_delete_dir_entry 
	beqz	a0, kernel_LBB15_21 
	j	kernel_LBB15_20 
kernel_LBB15_20:
	li	a0, -5 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_21:
	lw	a0, -28(s0) 
	lw	a1, -20(s0) 
	call	mark_free 
	li	a0, 0 
	sw	a0, -12(s0) 
	j	kernel_LBB15_22 
kernel_LBB15_22:
	lw	a0, -12(s0) 
	lw	ra, 44(sp) # 4-byte Folded Reload 
	lw	s0, 40(sp) # 4-byte Folded Reload 
	addi	sp, sp, 48 
	ret	
kernel_Lfunc_end15:
	#	-- End function 
rename:
	#	%bb.0: 
	addi	sp, sp, -48 
	sw	ra, 44(sp) # 4-byte Folded Spill 
	sw	s0, 40(sp) # 4-byte Folded Spill 
	addi	s0, sp, 48 
	sw	a0, -16(s0) 
	sw	a1, -20(s0) 
kernel_Lpcrel_hi53:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi53))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	lw	a0, -20(s0) 
	beqz	a0, kernel_LBB16_4 
	j	kernel_LBB16_1 
kernel_LBB16_1:
	lw	a0, -20(s0) 
	li	a1, 61 
	call	string_length 
	mv	a1, a0 
	li	a0, 60 
	blt	a0, a1, kernel_LBB16_4 
	j	kernel_LBB16_2 
kernel_LBB16_2:
	lw	a0, -16(s0) 
	beqz	a0, kernel_LBB16_4 
	j	kernel_LBB16_3 
kernel_LBB16_3:
	lw	a0, -16(s0) 
	li	a1, 61 
	sw	a1, -36(s0) # 4-byte Folded Spill 
	call	string_length 
	lw	a1, -36(s0) # 4-byte Folded Reload 
	blt	a0, a1, kernel_LBB16_5 
	j	kernel_LBB16_4 
kernel_LBB16_4:
	li	a0, -1 
	sw	a0, -12(s0) 
	j	kernel_LBB16_17 
kernel_LBB16_5:
	lw	a0, -16(s0) 
	call	search_directory 
	bnez	a0, kernel_LBB16_7 
	j	kernel_LBB16_6 
kernel_LBB16_6:
	li	a0, -2 
	sw	a0, -12(s0) 
	j	kernel_LBB16_17 
kernel_LBB16_7:
	lw	a0, -20(s0) 
	call	search_directory 
	beqz	a0, kernel_LBB16_9 
	j	kernel_LBB16_8 
kernel_LBB16_8:
	li	a0, -3 
	sw	a0, -12(s0) 
	j	kernel_LBB16_17 
kernel_LBB16_9:
kernel_Lpcrel_hi54:
	auipc	a0, %hi(%pcrel(directory_inode))
	addi	a0, a0, %lo(%larel(directory_inode,kernel_Lpcrel_hi54))
	lw	a0, 0(a0) 
	lw	a0, 0(a0) 
	srli	a0, a0, 6 
	sw	a0, -24(s0) 
	li	a0, 0 
	sw	a0, -28(s0) 
	j	kernel_LBB16_10 
kernel_LBB16_10:
	lw	a0, -28(s0) 
	lw	a1, -24(s0) 
	bge	a0, a1, kernel_LBB16_16 
	j	kernel_LBB16_11 
kernel_LBB16_11:
kernel_Lpcrel_hi55:
	auipc	a0, %hi(%pcrel(directory_entries))
	addi	a0, a0, %lo(%larel(directory_entries,kernel_Lpcrel_hi55))
	lw	a0, 0(a0) 
	lw	a1, -28(s0) 
	slli	a1, a1, 6 
	add	a0, a0, a1 
	sw	a0, -32(s0) 
	lw	a0, -32(s0) 
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB16_14 
	j	kernel_LBB16_12 
kernel_LBB16_12:
	lw	a0, -32(s0) 
	addi	a0, a0, 4 
	lw	a1, -16(s0) 
	li	a2, 60 
	call	string_compare 
	bnez	a0, kernel_LBB16_14 
	j	kernel_LBB16_13 
kernel_LBB16_13:
	lw	a0, -32(s0) 
	addi	a0, a0, 4 
	lw	a1, -20(s0) 
	li	a2, 60 
	call	string_copy 
	j	kernel_LBB16_14 
kernel_LBB16_14:
	j	kernel_LBB16_15 
kernel_LBB16_15:
	lw	a0, -28(s0) 
	addi	a0, a0, 1 
	sw	a0, -28(s0) 
	j	kernel_LBB16_10 
kernel_LBB16_16:
	li	a0, 0 
	sw	a0, -12(s0) 
	j	kernel_LBB16_17 
kernel_LBB16_17:
	lw	a0, -12(s0) 
	lw	ra, 44(sp) # 4-byte Folded Reload 
	lw	s0, 40(sp) # 4-byte Folded Reload 
	addi	sp, sp, 48 
	ret	
kernel_Lfunc_end16:
	#	-- End function 
do_syscall:
	#	%bb.0: 
	addi	sp, sp, -48 
	sw	ra, 44(sp) # 4-byte Folded Spill 
	sw	s0, 40(sp) # 4-byte Folded Spill 
	addi	s0, sp, 48 
	sw	a0, -12(s0) 
	sw	a1, -16(s0) 
	sw	a2, -20(s0) 
	sw	a3, -24(s0) 
	sw	a4, -28(s0) 
	sw	a5, -32(s0) 
kernel_Lpcrel_hi56:
	auipc	a0, %hi(%pcrel(preserved_epc))
	addi	a0, a0, %lo(%larel(preserved_epc,kernel_Lpcrel_hi56))
	lw	a0, 0(a0) 
kernel_Lpcrel_hi57:
	auipc	a1, %hi(%pcrel(current_process))
	addi	a1, a1, %lo(%larel(current_process,kernel_Lpcrel_hi57))
	lw	a2, 0(a1) 
	sw	a0, 12(a2) 
kernel_Lpcrel_hi58:
	auipc	a0, %hi(%pcrel(preserved_sp))
	addi	a0, a0, %lo(%larel(preserved_sp,kernel_Lpcrel_hi58))
	lw	a0, 0(a0) 
	lw	a1, 0(a1) 
	sw	a0, 16(a1) 
	li	a0, 0 
	sb	a0, -33(s0) 
	sw	a0, -40(s0) 
	lw	a0, -12(s0) 
	lui	a1, 827664 
	bne	a0, a1, kernel_LBB17_2 
	j	kernel_LBB17_1 
kernel_LBB17_1:
	call	do_noop 
	j	kernel_LBB17_35 
kernel_LBB17_2:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 1 
	bne	a0, a1, kernel_LBB17_6 
	j	kernel_LBB17_3 
kernel_LBB17_3:
	lw	a0, -16(s0) 
	call	do_exit 
kernel_Lpcrel_hi59:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi59))
	lw	a0, 0(a0) 
	bnez	a0, kernel_LBB17_5 
	j	kernel_LBB17_4 
kernel_LBB17_4:
kernel_Lpcrel_hi60:
	auipc	a0, %hi(%pcrel(kernel_L.str.10))
	addi	a0, a0, %lo(%larel(kernel_L.str.10,kernel_Lpcrel_hi60))
	call	print 
	call	halt_kernel 
	j	kernel_LBB17_5 
kernel_LBB17_5:
	j	kernel_LBB17_34 
kernel_LBB17_6:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 3 
	bne	a0, a1, kernel_LBB17_8 
	j	kernel_LBB17_7 
kernel_LBB17_7:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	call	do_run 
	sw	a0, -40(s0) 
	j	kernel_LBB17_33 
kernel_LBB17_8:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 2 
	bne	a0, a1, kernel_LBB17_10 
	j	kernel_LBB17_9 
kernel_LBB17_9:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	call	do_print 
	sw	a0, -40(s0) 
	j	kernel_LBB17_32 
kernel_LBB17_10:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 4 
	bne	a0, a1, kernel_LBB17_12 
	j	kernel_LBB17_11 
kernel_LBB17_11:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	call	getlength 
	sw	a0, -40(s0) 
kernel_Lpcrel_hi61:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi61))
	lw	a1, 0(a0) 
	lw	a0, 12(a1) 
	addi	a0, a0, 4 
	sw	a0, 12(a1) 
	j	kernel_LBB17_31 
kernel_LBB17_12:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 5 
	bne	a0, a1, kernel_LBB17_14 
	j	kernel_LBB17_13 
kernel_LBB17_13:
	lw	a0, -16(s0) 
	call	getdir 
	j	kernel_LBB17_30 
kernel_LBB17_14:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 6 
	bne	a0, a1, kernel_LBB17_16 
	j	kernel_LBB17_15 
kernel_LBB17_15:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	lw	a1, -20(s0) 
	lw	a2, -24(s0) 
	lw	a3, -28(s0) 
	call	read 
	sw	a0, -40(s0) 
	j	kernel_LBB17_29 
kernel_LBB17_16:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 7 
	bne	a0, a1, kernel_LBB17_18 
	j	kernel_LBB17_17 
kernel_LBB17_17:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	lw	a1, -20(s0) 
	lw	a2, -24(s0) 
	lw	a3, -28(s0) 
	call	write 
	sw	a0, -40(s0) 
	j	kernel_LBB17_28 
kernel_LBB17_18:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 8 
	bne	a0, a1, kernel_LBB17_20 
	j	kernel_LBB17_19 
kernel_LBB17_19:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	call	create 
	sw	a0, -40(s0) 
	j	kernel_LBB17_27 
kernel_LBB17_20:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 9 
	bne	a0, a1, kernel_LBB17_22 
	j	kernel_LBB17_21 
kernel_LBB17_21:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	call	delete 
	sw	a0, -40(s0) 
	j	kernel_LBB17_26 
kernel_LBB17_22:
	lw	a0, -12(s0) 
	lui	a1, 827664 
	addi	a1, a1, 10 
	bne	a0, a1, kernel_LBB17_24 
	j	kernel_LBB17_23 
kernel_LBB17_23:
	li	a0, 1 
	sb	a0, -33(s0) 
	lw	a0, -16(s0) 
	lw	a1, -20(s0) 
	call	rename 
	sw	a0, -40(s0) 
	j	kernel_LBB17_25 
kernel_LBB17_24:
	li	a0, -1 
	sw	a0, -40(s0) 
	j	kernel_LBB17_25 
kernel_LBB17_25:
	j	kernel_LBB17_26 
kernel_LBB17_26:
	j	kernel_LBB17_27 
kernel_LBB17_27:
	j	kernel_LBB17_28 
kernel_LBB17_28:
	j	kernel_LBB17_29 
kernel_LBB17_29:
	j	kernel_LBB17_30 
kernel_LBB17_30:
	j	kernel_LBB17_31 
kernel_LBB17_31:
	j	kernel_LBB17_32 
kernel_LBB17_32:
	j	kernel_LBB17_33 
kernel_LBB17_33:
	j	kernel_LBB17_34 
kernel_LBB17_34:
	j	kernel_LBB17_35 
kernel_LBB17_35:
	lbu	a0, -33(s0) 
	andi	a0, a0, 1 
	beqz	a0, kernel_LBB17_37 
	j	kernel_LBB17_36 
kernel_LBB17_36:
kernel_Lpcrel_hi62:
	auipc	a0, %hi(%pcrel(current_process))
	addi	a0, a0, %lo(%larel(current_process,kernel_Lpcrel_hi62))
	lw	a0, 0(a0) 
	lw	a0, 16(a0) 
	addi	a0, a0, -36 
	sw	a0, -44(s0) 
	lw	a0, -40(s0) 
	lw	a1, -44(s0) 
	sw	a0, 0(a1) 
	j	kernel_LBB17_37 
kernel_LBB17_37:
	call	cpu_scheduler 
	lw	ra, 44(sp) # 4-byte Folded Reload 
	lw	s0, 40(sp) # 4-byte Folded Reload 
	addi	sp, sp, 48 
	ret	
kernel_Lfunc_end17:
	#	-- End function 
do_alarm:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	sw	a0, -12(s0) 
	sw	a1, -16(s0) 
kernel_Lpcrel_hi63:
	auipc	a0, %hi(%pcrel(preserved_epc))
	addi	a0, a0, %lo(%larel(preserved_epc,kernel_Lpcrel_hi63))
	lw	a0, 0(a0) 
kernel_Lpcrel_hi64:
	auipc	a1, %hi(%pcrel(current_process))
	addi	a1, a1, %lo(%larel(current_process,kernel_Lpcrel_hi64))
	lw	a2, 0(a1) 
	sw	a0, 12(a2) 
kernel_Lpcrel_hi65:
	auipc	a0, %hi(%pcrel(preserved_sp))
	addi	a0, a0, %lo(%larel(preserved_sp,kernel_Lpcrel_hi65))
	lw	a0, 0(a0) 
	lw	a1, 0(a1) 
	sw	a0, 16(a1) 
	call	cpu_scheduler 
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end18:
	#	-- End function 
fs_init:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
kernel_Lpcrel_hi66:
	auipc	a0, %hi(%pcrel(fs_init.fs_metadata_blocks))
	addi	a0, a0, %lo(%larel(fs_init.fs_metadata_blocks,kernel_Lpcrel_hi66))
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB19_2 
	j	kernel_LBB19_1 
kernel_LBB19_1:
kernel_Lpcrel_hi67:
	auipc	a0, %hi(%pcrel(kernel_L.str.11))
	addi	a0, a0, %lo(%larel(kernel_L.str.11,kernel_Lpcrel_hi67))
	call	print 
	j	kernel_LBB19_10 
kernel_LBB19_2:
	call	mm_allocate 
	mv	a1, a0 
kernel_Lpcrel_hi68:
	auipc	a0, %hi(%pcrel(fs_init.fs_metadata_blocks))
	addi	a0, a0, %lo(%larel(fs_init.fs_metadata_blocks,kernel_Lpcrel_hi68))
	sw	a1, 0(a0) 
	lw	a0, 0(a0) 
	bnez	a0, kernel_LBB19_4 
	j	kernel_LBB19_3 
kernel_LBB19_3:
kernel_Lpcrel_hi69:
	auipc	a0, %hi(%pcrel(kernel_L.str.12))
	addi	a0, a0, %lo(%larel(kernel_L.str.12,kernel_Lpcrel_hi69))
	call	print 
	call	halt_kernel 
	j	kernel_LBB19_4 
kernel_LBB19_4:
kernel_Lpcrel_hi70:
	auipc	a0, %hi(%pcrel(fs_init.fs_metadata_blocks))
	addi	a0, a0, %lo(%larel(fs_init.fs_metadata_blocks,kernel_Lpcrel_hi70))
	lw	a1, 0(a0) 
kernel_Lpcrel_hi71:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi71))
	sw	a1, 0(a0) 
	lw	a1, 0(a0) 
	li	a0, 0 
	call	bd_read_block 
	bgez	a0, kernel_LBB19_6 
	j	kernel_LBB19_5 
kernel_LBB19_5:
kernel_Lpcrel_hi72:
	auipc	a0, %hi(%pcrel(kernel_L.str.13))
	addi	a0, a0, %lo(%larel(kernel_L.str.13,kernel_Lpcrel_hi72))
	call	print 
	call	halt_kernel 
	j	kernel_LBB19_6 
kernel_LBB19_6:
kernel_Lpcrel_hi73:
	auipc	a0, %hi(%pcrel(fs_init.fs_metadata_blocks))
	addi	a0, a0, %lo(%larel(fs_init.fs_metadata_blocks,kernel_Lpcrel_hi73))
	lw	a0, 0(a0) 
	lui	a1, 1 
	add	a0, a0, a1 
kernel_Lpcrel_hi74:
	auipc	a1, %hi(%pcrel(directory_inode))
	addi	a1, a1, %lo(%larel(directory_inode,kernel_Lpcrel_hi74))
	sw	a0, 0(a1) 
kernel_Lpcrel_hi75:
	auipc	a0, %hi(%pcrel(superblock))
	addi	a0, a0, %lo(%larel(superblock,kernel_Lpcrel_hi75))
	lw	a0, 0(a0) 
	lw	a0, 12(a0) 
	lw	a1, 0(a1) 
	call	bd_read_block 
	bgez	a0, kernel_LBB19_8 
	j	kernel_LBB19_7 
kernel_LBB19_7:
kernel_Lpcrel_hi76:
	auipc	a0, %hi(%pcrel(kernel_L.str.14))
	addi	a0, a0, %lo(%larel(kernel_L.str.14,kernel_Lpcrel_hi76))
	call	print 
	call	halt_kernel 
	j	kernel_LBB19_8 
kernel_LBB19_8:
kernel_Lpcrel_hi77:
	auipc	a0, %hi(%pcrel(fs_init.fs_metadata_blocks))
	addi	a0, a0, %lo(%larel(fs_init.fs_metadata_blocks,kernel_Lpcrel_hi77))
	lw	a0, 0(a0) 
	lui	a1, 2 
	add	a1, a0, a1 
kernel_Lpcrel_hi78:
	auipc	a0, %hi(%pcrel(directory_entries))
	addi	a0, a0, %lo(%larel(directory_entries,kernel_Lpcrel_hi78))
	sw	a1, 0(a0) 
	lui	a1, 1048575 
	sw	a1, -12(s0) 
	lw	a0, 0(a0) 
kernel_Lpcrel_hi79:
	auipc	a1, %hi(%pcrel(directory_inode))
	addi	a1, a1, %lo(%larel(directory_inode,kernel_Lpcrel_hi79))
	lw	a1, 0(a1) 
	lw	a2, -12(s0) 
	call	read_inode_to_buffer 
	bgez	a0, kernel_LBB19_10 
	j	kernel_LBB19_9 
kernel_LBB19_9:
kernel_Lpcrel_hi80:
	auipc	a0, %hi(%pcrel(kernel_L.str.15))
	addi	a0, a0, %lo(%larel(kernel_L.str.15,kernel_Lpcrel_hi80))
	call	print 
	call	halt_kernel 
	j	kernel_LBB19_10 
kernel_LBB19_10:
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end19:
	#	-- End function 
init_vm:
	#	%bb.0: 
	addi	sp, sp, -32 
	sw	ra, 28(sp) # 4-byte Folded Spill 
	sw	s0, 24(sp) # 4-byte Folded Spill 
	addi	s0, sp, 32 
	call	mm_allocate 
	sw	a0, -12(s0) 
	lw	a0, -12(s0) 
kernel_Lpcrel_hi81:
	auipc	a1, %hi(%pcrel(kernel_upt))
	addi	a1, a1, %lo(%larel(kernel_upt,kernel_Lpcrel_hi81))
	sw	a0, 0(a1) 
	li	a0, 0 
	sw	a0, -16(s0) 
	lui	a0, 1 
	sw	a0, -20(s0) 
	j	kernel_LBB20_1 
kernel_LBB20_1:
	lw	a0, -20(s0) 
	lw	a0, 0(a0) 
	beqz	a0, kernel_LBB20_6 
	j	kernel_LBB20_2 
kernel_LBB20_2:
	lw	a0, -20(s0) 
	lw	a1, 8(a0) 
	lw	a0, -16(s0) 
	bgeu	a0, a1, kernel_LBB20_4 
	j	kernel_LBB20_3 
kernel_LBB20_3:
	lw	a0, -20(s0) 
	lw	a0, 8(a0) 
	sw	a0, -16(s0) 
	j	kernel_LBB20_4 
kernel_LBB20_4:
	j	kernel_LBB20_5 
kernel_LBB20_5:
	lw	a0, -20(s0) 
	addi	a0, a0, 12 
	sw	a0, -20(s0) 
	j	kernel_LBB20_1 
kernel_LBB20_6:
	lui	a0, 1 
	sw	a0, -24(s0) 
	j	kernel_LBB20_7 
kernel_LBB20_7:
	lw	a0, -24(s0) 
	lw	a1, -16(s0) 
	bgeu	a0, a1, kernel_LBB20_10 
	j	kernel_LBB20_8 
kernel_LBB20_8:
kernel_Lpcrel_hi82:
	auipc	a0, %hi(%pcrel(kernel_upt))
	addi	a0, a0, %lo(%larel(kernel_upt,kernel_Lpcrel_hi82))
	lw	a0, 0(a0) 
	lw	a2, -24(s0) 
	li	a3, 28 
	mv	a1, a2 
	call	map_page 
	j	kernel_LBB20_9 
kernel_LBB20_9:
	lw	a0, -24(s0) 
	lui	a1, 1 
	add	a0, a0, a1 
	sw	a0, -24(s0) 
	j	kernel_LBB20_7 
kernel_LBB20_10:
kernel_Lpcrel_hi83:
	auipc	a0, %hi(%pcrel(kernel_upt))
	addi	a0, a0, %lo(%larel(kernel_upt,kernel_Lpcrel_hi83))
	lw	a0, 0(a0) 
	call	set_kernel_page_table 
	lw	ra, 28(sp) # 4-byte Folded Reload 
	lw	s0, 24(sp) # 4-byte Folded Reload 
	addi	sp, sp, 32 
	ret	
kernel_Lfunc_end20:
	#	-- End function 
run_init:
	#	%bb.0: 
	addi	sp, sp, -16 
	sw	ra, 12(sp) # 4-byte Folded Spill 
	sw	s0, 8(sp) # 4-byte Folded Spill 
	addi	s0, sp, 16 
	call	fs_init 
kernel_Lpcrel_hi84:
	auipc	a0, %hi(%pcrel(kernel_L.str.16))
	addi	a0, a0, %lo(%larel(kernel_L.str.16,kernel_Lpcrel_hi84))
	call	do_run 
	sw	a0, -12(s0) 
	lw	a0, -12(s0) 
	bgez	a0, kernel_LBB21_5 
	j	kernel_LBB21_1 
kernel_LBB21_1:
	lw	a0, -12(s0) 
	li	a1, -1 
	bne	a0, a1, kernel_LBB21_3 
	j	kernel_LBB21_2 
kernel_LBB21_2:
kernel_Lpcrel_hi85:
	auipc	a0, %hi(%pcrel(kernel_L.str.17))
	addi	a0, a0, %lo(%larel(kernel_L.str.17,kernel_Lpcrel_hi85))
	call	print 
	j	kernel_LBB21_4 
kernel_LBB21_3:
kernel_Lpcrel_hi86:
	auipc	a0, %hi(%pcrel(kernel_L.str.18))
	addi	a0, a0, %lo(%larel(kernel_L.str.18,kernel_Lpcrel_hi86))
	call	print 
	j	kernel_LBB21_4 
kernel_LBB21_4:
	call	halt_kernel 
	j	kernel_LBB21_5 
kernel_LBB21_5:
	call	cpu_scheduler 
	lw	ra, 12(sp) # 4-byte Folded Reload 
	lw	s0, 8(sp) # 4-byte Folded Reload 
	addi	sp, sp, 16 
	ret	
kernel_Lfunc_end21:
	#	-- End function 
current_process:
	.Numeric
	.word	0
next_process_ID:
	.word	0                               # 0x0
superblock:
	.word	0
directory_inode:
	.word	0
directory_entries:
	.word	0
kernel_upt:
	.word	0
kernel_L.str:
	.Text
	.asciz	"[debug: ] "
kernel_L.str.1:
	.asciz	"NOOP requested"
kernel_L.str.2:
	.asciz	"\n"
kernel_L.str.3:
	.asciz	"File: "
kernel_L.str.4:
	.asciz	"\nLength: "
kernel_L.str.5:
	.asciz	"[kernel:] EXIT pid "
kernel_L.str.6:
	.asciz	" with status "
kernel_L.str.7:
	.asciz	"[kernel:] RUN "
kernel_L.str.8:
	.asciz	"finished create!\n"
kernel_L.str.9:
	.asciz	"create failed"
kernel_L.str.10:
	.asciz	"[kernel:] All processes terminated\n"
fs_init.fs_metadata_blocks:
	.Numeric
	.word	0
kernel_L.str.11:
	.Text
	.asciz	"[kernel:] WARNING: fs_init() unexpectedly re-called\n"
kernel_L.str.12:
	.asciz	"[kernel:] Failed allocation for file system metadata\n"
kernel_L.str.13:
	.asciz	"[kernel:] Failed to read superblock\n"
kernel_L.str.14:
	.asciz	"[kernel:] Failed to read directory inode\n"
kernel_L.str.15:
	.asciz	"[kernel:] Failed to read directory file\n"
kernel_L.str.16:
	.asciz	"init.vmx"
kernel_L.str.17:
	.asciz	"[kernel:] No init.vmx found\n"
kernel_L.str.18:
	.asciz	"[kernel:] Failed to run init\n"
