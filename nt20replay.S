; ============================================================
; Noisetracker V2.0 Replay Routine
; Mahoney & Kaktus - HALLONSOFT 1990
;
; VBI-driven replayer for 4-channel MOD files.
; Supports effects 0-6, A-F (no tremolo, no E-commands).
;
; Entry points:
;   MusicInit    - parse module, set up channels
;   MusicSilence - silence all channels, stop playback
;   MusicTick    - call once per VBI to advance playback
;
; Requires:
;   ModuleData   - label pointing to the module
; ============================================================

MusicInit
	movem.l	d0-d2/a0-a2,-(a7)
	lea	ModuleData.l,a0
	lea	$3B8(a0),a1
	moveq	$7F,d0
	moveq	$0,d2
	moveq	$0,d1
L23C92
	move.b	(a1)+,d1
	cmp.b	d2,d1
	ble.b	L23C9A
	move.l	d1,d2
L23C9A
	dbra	d0,L23C92
	addq.b	$1,d2
	asl.l	#$8,d2
	asl.l	#$2,d2
	lea	($4,a1,d2*$1),a2
	lea	($C34,PC),a1
	adda.w	#$2A,a0
	moveq	$1E,d0
L23CB2
	clr.l	(a2)
	move.l	a2,(a1)+
	moveq	$0,d1
	move.w	(a0),d1
	asl.l	#$1,d1
	adda.l	d1,a2
	adda.l	#$1E,a0
	dbra	d0,L23CB2
	ori.b	#$2,CIAA_PRA.l
	move.b	#$6,L248d6.l
	moveq	$0,d0
	lea	BLTDDAT.l,a0
	move.w	d0,$A8(a0)
	move.w	d0,$B8(a0)
	move.w	d0,$C8(a0)
	move.w	d0,$D8(a0)
	clr.b	L248DA.l
	clr.b	L248d7.l
	clr.w	L248D8.l
	movem.l	(a7)+,d0-d2/a0-a2
	rts
MusicSilence
	clr.w	AUd0VOL.l
	clr.w	AUd1VOL.l
	clr.w	AUd2VOL.l
	clr.w	AUd3VOL.l
	move.w	#$F,DMACON.l
	rts
MusicTick
	movem.l	d0-d3/a0-a5,-(a7)
	lea	ModuleData.l,a0
	addq.b	$1,L248d7.l
	move.b	($B9B,PC),d0
	cmp.b	($B96,PC),d0
	blt.w	L23E70
	clr.b	L248d7.l
	lea	ModuleData.l,a0
	lea	$C(a0),a3
	lea	$3B8(a0),a2
	lea	$43C(a0),a0
	moveq	$0,d0
	moveq	$0,d1
	move.b	($B76,PC),d0
	move.b	($0,a2,d0*$1),d1
	lsl.w	#$8,d1
	lsl.w	#$2,d1
	add.w	($B68,PC),d1
	clr.w	L248DC.l
	lea	AUd0LCH.l,a5
	lea	($BDA,PC),a4
	bsr.w	L23EEA
	addq.l	$4,d1
	lea	AUd1LCH.l,a5
	lea	($BE6,PC),a4
	bsr.w	L23EEA
	addq.l	$4,d1
	lea	AUd2LCH.l,a5
	lea	($BF2,PC),a4
	bsr.w	L23EEA
	addq.l	$4,d1
	lea	AUd3LCH.l,a5
	lea	($BFE,PC),a4
	bsr.w	L23EEA
	move.w	($B24,PC),d0
	beq.b	L23DCE
	bsr.w	L23E54
	ori.w	#-$8000,d0
	move.w	d0,DMACON.l
	bsr.w	L23E54
L23DCE
	lea	($B8A,PC),a4
	lea	BLTDDAT.l,a3
	move.l	$A(a4),$a0(a3)
	move.w	$E(a4),$a4(a3)
	move.l	$26(a4),$B0(a3)
	move.w	$2A(a4),$B4(a3)
	move.l	$42(a4),$C0(a3)
	move.w	$46(a4),$C4(a3)
	move.l	$5E(a4),$d0(a3)
	move.w	$62(a4),$d4(a3)
	addi.w	#$10,L248D8.l
	cmpi.w	#$400,L248D8.l
	bne.b	L23E46
L23E1A
	clr.w	L248D8.l
	clr.b	L248DB.l
	addq.b	$1,L248DA.l
	andi.b	#$7F,L248DA.l
	move.b	-$2(a2),d0
	cmp.b	($Aa0,PC),d0
	bne.b	L23E46
	move.b	-$1(a2),L248DA.l
L23E46
	tst.b	L248DB.l
	bne.b	L23E1A
	movem.l	(a7)+,d0-d3/a0-a5
	rts
L23E54
	moveq	$3,d3
L23E56
	move.b	VHPOSR.l,d2
L23E5C
	cmp.b	VHPOSR.l,d2
	beq.b	L23E5C
	dbra	d3,L23E56
	moveq	$8,d2
L23E6A
	dbra	d2,L23E6A
	rts
L23E70
	lea	($AE8,PC),a4
	lea	AUd0LCH.l,a5
	bsr.w	L24130
	lea	($AF6,PC),a4
	lea	AUd1LCH.l,a5
	bsr.w	L24130
	lea	($B04,PC),a4
	lea	AUd2LCH.l,a5
	bsr.w	L24130
	lea	($B12,PC),a4
	lea	AUd3LCH.l,a5
	bsr.w	L24130
	bra.b	L23E46
L23EAA
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$1E
	dc.b	$00
	dc.b	$3C
	dc.b	$00
	dc.b	$5A
	dc.b	$00
	dc.b	$78
	dc.b	$00
	dc.b	$96
	dc.b	$00
	dc.b	$B4
	dc.b	$00
	dc.b	$D2
	dc.b	$00
	dc.b	$F0
	dc.b	$01
	dc.b	$0E
	dc.b	$01
	dc.b	$2C
	dc.b	$01
	dc.b	$4A
	dc.b	$01
	dc.b	$68
	dc.b	$01
	dc.b	$86
	dc.b	$01
	dc.b	$A4
	dc.b	$01
	dc.b	$C2
	dc.b	$01
	dc.b	$E0
	dc.b	$01
	dc.b	$FE
	dc.b	$02
	dc.b	$1C
	dc.b	$02
	dc.b	$3A
	dc.b	$02
	dc.b	$58
	dc.b	$02
	dc.b	$76
	dc.b	$02
	dc.b	$94
	dc.b	$02
	dc.b	$B2
	dc.b	$02
	dc.b	$D0
	dc.b	$02
	dc.b	$EE
	dc.b	$03
	dc.b	$0C
	dc.b	$03
	dc.b	$2A
	dc.b	$03
	dc.b	$48
	dc.b	$03
	dc.b	$66
	dc.b	$03
	dc.b	$84
	dc.b	$03
	dc.b	$A2
L23EEA
	move.l	($0,a0,d1*$1),(a4)
	moveq	$0,d2
	move.b	$2(a4),d2
	lsr.b	#$4,d2
	move.b	(a4),d0
	andi.b	#-$10,d0
	or.b	d0,d2
	beq.b	L23F5C
	lea	($9D8,PC),a1
	asl.w	#$2,d2
	move.l	($0,a1,d2*$1),$4(a4)
	lsr.w	#$1,d2
	move.w	(L23EAA,PC,d2*$1),d2
	move.w	($0,a3,d2*$1),$8(a4)
	move.w	($2,a3,d2*$1),$12(a4)
	moveq	$0,d3
	move.w	($4,a3,d2*$1),d3
	tst.w	d3
	beq.b	L23F42
	move.l	$4(a4),d0
	asl.w	#$1,d3
	add.l	d3,d0
	move.l	d0,$A(a4)
	move.w	($4,a3,d2*$1),d0
	add.w	($6,a3,d2*$1),d0
	move.w	d0,$8(a4)
	bra.b	L23F4C
L23F42
	move.l	$4(a4),d0
	add.l	d3,d0
	move.l	d0,$A(a4)
L23F4C
	move.w	($6,a3,d2*$1),$E(a4)
	moveq	$0,d0
	move.b	$13(a4),d0
	move.w	d0,$8(a5)
L23F5C
	move.w	(a4),d0
	andi.w	#$FFF,d0
	beq.w	L24210
	tst.w	$8(a4)
	beq.b	L23FBA
	tst.b	$12(a4)
	bne.b	L23FBA
	move.b	$2(a4),d0
	andi.b	#$F,d0
	cmpi.b	#$5,d0
	beq.b	L23FC6
	cmpi.b	#$3,d0
	beq.b	L23FC6
	move.w	(a4),$10(a4)
	andi.w	#$FFF,$10(a4)
	move.w	$1A(a4),DMACON.l
	clr.b	$19(a4)
	move.l	$4(a4),(a5)
	move.w	$8(a4),$4(a5)
	move.w	$10(a4),$6(a5)
	move.w	$1A(a4),d0
	or.w	d0,L248DC.l
	bra.w	L24210
L23FBA
	move.w	$1A(a4),DMACON.l
	bra.w	L24210
L23FC6
	move.w	(a4),d2
	andi.w	#$FFF,d2
	move.w	d2,$16(a4)
	move.w	$10(a4),d0
	clr.b	$14(a4)
	cmp.w	d0,d2
	beq.b	L23FEA
	bge.w	L24210
	move.b	#$1,$14(a4)
	bra.w	L24210
L23FEA
	clr.w	$16(a4)
	rts
L23FF0
	move.b	$3(a4),d0
	beq.b	L23FFE
	move.b	d0,$15(a4)
	clr.b	$3(a4)
L23FFE
	tst.w	$16(a4)
	beq.b	L2402E
	moveq	$0,d0
	move.b	$15(a4),d0
	tst.b	$14(a4)
	bne.b	L24030
	add.w	d0,$10(a4)
	move.w	$16(a4),d0
	cmp.w	$10(a4),d0
	bgt.b	L24028
	move.w	$16(a4),$10(a4)
	clr.w	$16(a4)
L24028
	move.w	$10(a4),$6(a5)
L2402E
	rts
L24030
	sub.w	d0,$10(a4)
	move.w	$16(a4),d0
	cmp.w	$10(a4),d0
	blt.b	L24028
	move.w	$16(a4),$10(a4)
	clr.w	$16(a4)
	move.w	$10(a4),$6(a5)
	rts
L24050
	dc.b	$00
	dc.b	$18
	dc.b	$31
	dc.b	$4A
	dc.b	$61
	dc.b	$78
	dc.b	$8D
	dc.b	$A1
	dc.b	$B4
	dc.b	$C5
	dc.b	$D4
	dc.b	$E0
	dc.b	$EB
	dc.b	$F4
	dc.b	$FA
	dc.b	$FD
	dc.b	$FF
	dc.b	$FD
	dc.b	$FA
	dc.b	$F4
	dc.b	$EB
	dc.b	$E0
	dc.b	$D4
	dc.b	$C5
	dc.b	$B4
	dc.b	$A1
	dc.b	$8D
	dc.b	$78
	dc.b	$61
	dc.b	$4A
	dc.b	$31
	dc.b	$18
L24070
	move.b	$3(a4),d0
	beq.b	L2407A
	move.b	d0,$18(a4)
L2407A
	move.b	$19(a4),d0
	lsr.w	#$2,d0
	andi.w	#$1F,d0
	moveq	$0,d2
	move.b	(L24050,PC,d0*$1),d2
	move.b	$18(a4),d0
	andi.w	#$F,d0
	mulu.w	d0,d2
	lsr.w	#$7,d2
	move.w	$10(a4),d0
	tst.b	$19(a4)
	bmi.b	L240a4
	add.w	d2,d0
	bra.b	L240a6
L240A4
	sub.w	d2,d0
L240A6
	move.w	d0,$6(a5)
	move.b	$18(a4),d0
	lsr.w	#$2,d0
	andi.w	#$3C,d0
	add.b	d0,$19(a4)
	rts
L240BA
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
	dc.b	$02
	dc.b	$00
	dc.b	$01
L240DA
	moveq	$0,d0
	move.b	($7F9,PC),d0
	move.b	(L240BA,PC,d0*$1),d0
	beq.b	L24118
	cmpi.b	#$2,d0
	beq.b	L240F6
	moveq	$0,d0
	move.b	$3(a4),d0
	lsr.b	#$4,d0
	bra.b	L24100
L240F6
	moveq	$0,d0
	move.b	$3(a4),d0
	andi.b	#$F,d0
L24100
	asl.w	#$1,d0
	move.w	$10(a4),d1
	andi.w	#$FFF,d1
	lea	($780,PC),a0
	moveq	$24,d2
L24110
	cmp.w	(a0)+,d1
	bge.b	L24120
	dbra	d2,L24110
L24118
	move.w	$10(a4),$6(a5)
	rts
L24120
	move.w	(-$2,a0,d0*$1),$6(a5)
	rts
L24128
	move.w	$10(a4),$6(a5)
	rts
L24130
	move.w	$2(a4),d0
	andi.w	#$FFF,d0
	beq.b	L24128
	move.b	$2(a4),d0
	andi.b	#$F,d0
	tst.b	d0
	beq.b	L240DA
	cmpi.b	#$1,d0
	beq.b	L2417C
	cmpi.b	#$2,d0
	beq.b	L2419E
	cmpi.b	#$3,d0
	beq.w	L23FF0
	cmpi.b	#$4,d0
	beq.w	L24070
	cmpi.b	#$5,d0
	beq.b	L241C6
	cmpi.b	#$6,d0
	beq.b	L241C0
	move.w	$10(a4),$6(a5)
	cmpi.b	#$A,d0
	beq.b	L241CA
	rts
L2417C
	moveq	$0,d0
	move.b	$3(a4),d0
	sub.w	d0,$10(a4)
	move.w	$10(a4),d0
	cmpi.w	#$71,d0
	bpl.b	L24196
	move.w	#$71,$10(a4)
L24196
	move.w	$10(a4),$6(a5)
	rts
L2419E
	moveq	$0,d0
	move.b	$3(a4),d0
	add.w	d0,$10(a4)
	move.w	$10(a4),d0
	cmpi.w	#$358,d0
	bmi.b	L241B8
	move.w	#$358,$10(a4)
L241B8
	move.w	$10(a4),$6(a5)
	rts
L241C0
	bsr.w	L2407A
	bra.b	L241CA
L241C6
	bsr.w	L23FFE
L241CA
	moveq	$0,d0
	move.b	$3(a4),d0
	lsr.b	#$4,d0
	beq.b	L241F2
	add.b	d0,$13(a4)
	cmpi.b	#$40,$13(a4)
	bmi.b	L241E6
	move.b	#$40,$13(a4)
L241E6
	moveq	$0,d0
	move.b	$13(a4),d0
	move.w	d0,$8(a5)
	rts
L241F2
	move.b	$3(a4),d0
	andi.b	#$F,d0
	sub.b	d0,$13(a4)
	bpl.b	L24204
	clr.b	$13(a4)
L24204
	moveq	$0,d0
	move.b	$13(a4),d0
	move.w	d0,$8(a5)
	rts
L24210
	move.b	$2(a4),d0
	andi.b	#$F,d0
	cmpi.b	#$E,d0
	beq.b	L24238
	cmpi.b	#$D,d0
	beq.b	L24252
	cmpi.b	#$B,d0
	beq.b	L2425C
	cmpi.b	#$C,d0
	beq.b	L24272
	cmpi.b	#$F,d0
	beq.b	L24290
	rts
L24238
	move.b	$3(a4),d0
	andi.b	#$1,d0
	asl.b	#$1,d0
	andi.b	#-$3,CIAA_PRA.l
	or.b	d0,CIAA_PRA.l
	rts
L24252
	move.b	#$1,L248DB.l
	rts
L2425C
	move.b	#$1,L248DB.l
	move.b	$3(a4),d0
	subq.b	$1,d0
	move.b	d0,L248DA.l
	rts
L24272
	cmpi.b	#$40,$3(a4)
	bls.b	L24280
	move.b	#$40,$3(a4)
L24280
	moveq	$0,d0
	move.b	$3(a4),d0
	move.b	d0,$13(a4)
	move.w	d0,$8(a5)
	rts
L24290
	moveq	$0,d0
	move.b	$3(a4),d0
	cmpi.b	#$1F,d0
	bls.b	L2429E
	moveq	$1F,d0
L2429E
	tst.w	d0
	bne.b	L242a4
	moveq	$1,d0
L242A4
	move.b	d0,L248d6.l
	rts

; --- Period table ---
L2488C
	dc.b	$03
	dc.b	$58
	dc.b	$03
	dc.b	$28
	dc.b	$02
	dc.b	$FA
	dc.b	$02
	dc.b	$D0
	dc.b	$02
	dc.b	$A6
	dc.b	$02
	dc.b	$80
	dc.b	$02
	dc.b	$5C
	dc.b	$02
	dc.b	$3A
	dc.b	$02
	dc.b	$1A
	dc.b	$01
	dc.b	$FC
	dc.b	$01
	dc.b	$E0
	dc.b	$01
	dc.b	$C5
	dc.b	$01
	dc.b	$AC
	dc.b	$01
	dc.b	$94
	dc.b	$01
	dc.b	$7D
	dc.b	$01
	dc.b	$68
	dc.b	$01
	dc.b	$53
	dc.b	$01
	dc.b	$40
	dc.b	$01
	dc.b	$2E
	dc.b	$01
	dc.b	$1D
	dc.b	$01
	dc.b	$0D
	dc.b	$00
	dc.b	$FE
	dc.b	$00
	dc.b	$F0
	dc.b	$00
	dc.b	$E2
	dc.b	$00
	dc.b	$D6
	dc.b	$00
	dc.b	$CA
	dc.b	$00
	dc.b	$BE
	dc.b	$00
	dc.b	$B4
	dc.b	$00
	dc.b	$AA
	dc.b	$00
	dc.b	$A0
	dc.b	$00
	dc.b	$97
	dc.b	$00
	dc.b	$8F
	dc.b	$00
	dc.b	$87
	dc.b	$00
	dc.b	$7F
	dc.b	$00
	dc.b	$78
	dc.b	$00
	dc.b	$71
	dc.b	$00
	dc.b	$00


; --- Player variables ---
L248D6
	dc.b	$06
L248D7
	ds.b	1,0
L248D8
	ds.b	2,0
L248DA
	ds.b	1,0
L248DB
	ds.b	1,0
L248DC
	ds.b	2,0

