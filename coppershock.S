; ============================================================================
; COPPERSHOCK
; by Amonia
;
; Theatre/Network X-mas Party, Lillestrom, Norway
; 26-29 December 1990
;
; Code:    Rubberduck
; Music:   Slimeball
; Logos:   Ace & Buzax
; Fonts:   Rubberduck
; Texts:   Buzax, Girton, Ghost, Vulture, Bozo, Kado
;
; Reassemblable AsmOne source
; Reconstructed from Tetragon-packed executable
; ============================================================================

; ----------------------------------------
; Hardware Registers
; ----------------------------------------

CIAB_PRA	equ	$BFD100
CIAA_PRA	equ	$BFE001
CIAA_CRA	equ	$BFED01
BLTDDAT	equ	$DFF000
DMACONR	equ	$DFF002
VPOSR	equ	$DFF004
VHPOSR	equ	$DFF006
CLXDAT	equ	$DFF00A
ADKCONR	equ	$DFF010
POT0DAT	equ	$DFF012
POTINP	equ	$DFF016
INTENAR	equ	$DFF01C
INTREQR	equ	$DFF01E
BLTCON0	equ	$DFF040
BLTCON1	equ	$DFF042
BLTAFWM	equ	$DFF044
BLTALWM	equ	$DFF046
BLTCPTH	equ	$DFF048
BLTCPTL	equ	$DFF04A
BLTBPTH	equ	$DFF04C
BLTBPTL	equ	$DFF04E
BLTAPTH	equ	$DFF050
BLTAPTL	equ	$DFF052
BLTDPTH	equ	$DFF054
BLTDPTL	equ	$DFF056
BLTSIZE	equ	$DFF058
BLTCMOD	equ	$DFF060
BLTBMOD	equ	$DFF062
BLTAMOD	equ	$DFF064
BLTDMOD	equ	$DFF066
COP1LCH	equ	$DFF080
COP1LCL	equ	$DFF082
COP2LCH	equ	$DFF084
COP2LCL	equ	$DFF086
COPJMP1	equ	$DFF088
COPJMP2	equ	$DFF08A
DIWSTRT_	equ	$DFF08E
DIWSTOP_	equ	$DFF090
DDFSTRT_	equ	$DFF092
DDFSTOP_	equ	$DFF094
DMACON	equ	$DFF096
CLXCON	equ	$DFF098
INTENA	equ	$DFF09A
INTREQ	equ	$DFF09C
AUD0LCH	equ	$DFF0A0
AUD0LCL	equ	$DFF0A2
AUD0LEN	equ	$DFF0A4
AUD0PER	equ	$DFF0A6
AUD0VOL	equ	$DFF0A8
AUD0DAT	equ	$DFF0AA
AUD1LCH	equ	$DFF0B0
AUD1LCL	equ	$DFF0B2
AUD1LEN	equ	$DFF0B4
AUD1PER	equ	$DFF0B6
AUD1VOL	equ	$DFF0B8
AUD1DAT	equ	$DFF0BA
AUD2LCH	equ	$DFF0C0
AUD2LCL	equ	$DFF0C2
AUD2LEN	equ	$DFF0C4
AUD2PER	equ	$DFF0C6
AUD2VOL	equ	$DFF0C8
AUD2DAT	equ	$DFF0CA
AUD3LCH	equ	$DFF0D0
AUD3LCL	equ	$DFF0D2
AUD3LEN	equ	$DFF0D4
AUD3PER	equ	$DFF0D6
AUD3VOL	equ	$DFF0D8
AUD3DAT	equ	$DFF0DA
BPL1PTH	equ	$DFF0E0
BPL1PTL	equ	$DFF0E2
BPL2PTH	equ	$DFF0E4
BPL2PTL	equ	$DFF0E6
BPL3PTH	equ	$DFF0E8
BPL3PTL	equ	$DFF0EA
BPL4PTH	equ	$DFF0EC
BPL4PTL	equ	$DFF0EE
BPL5PTH	equ	$DFF0F0
BPL5PTL	equ	$DFF0F2
BPLCON0	equ	$DFF100
BPLCON1	equ	$DFF102
BPLCON2	equ	$DFF104
BPL1MOD	equ	$DFF108
BPL2MOD	equ	$DFF10A
BPL1DAT	equ	$DFF110
COLOR00	equ	$DFF180
COLOR01	equ	$DFF182
COLOR02	equ	$DFF184
COLOR03	equ	$DFF186

; ----------------------------------------
; Exec Library Offsets
; ----------------------------------------

ExecBase	equ	4
_LVOForbid	equ	-132
_LVOPermit	equ	-138
_LVOSupervisor	equ	-30
_LVODisable	equ	-120
_LVOEnable	equ	-126

; ----------------------------------------
	section	coppershock,code_c
; ----------------------------------------


; ============================================================
; System Routines
; ============================================================

Entry
	bra.w	MainInit
PatchExecChecksum
	move.l	$4.w,a6
	clr.l	$2A(a6)
	move.l	#WarmRestart,$2E(a6)
L22014
	lea	$22(a6),a1
	move.w	#$16,d0
	clr.l	d1
L2201E
	add.w	(a1)+,d1
	dbra	d0,L2201E
	not.w	d1
	move.w	d1,$52(a0)
	rts
WarmRestart
	movem.l	d0-d7/a0-a6,-(a7)
	bsr.b	BlitClearScreen
L22032
	move.l	$4.w,a6
	clr.l	$2E(a6)
	bsr.b	L22014
	movem.l	(a7)+,d0-d7/a0-a6
	rts
ColdRestart
	movem.l	d0-d7/a0-a6,-(a7)
	bra.b	L22032
BlitClearScreen
	bsr.w	WaitBlitter
	move.l	#MainInit,BLTDPTH.l
	move.w	#$0,BLTDMOD.l
	move.l	#$1000000,BLTCON0.l
	move.w	#-$1,BLTSIZE.l
	move.l	#L458C4,d0
	bsr.w	WaitBlitter
	move.l	d0,BLTDPTH.l
	move.w	#-$1,BLTSIZE.l
	rts
BlitClearRestore
	bsr.b	BlitClearScreen
	bsr.b	ColdRestart
	movem.l	(a7)+,d0-d7/a0-a6
	rts
SetupLoadScreen
	bsr.b	BlitClearScreen
	move.l	#SmallLogoData,d0
	lea	L2213E.l,a0
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	move.l	#CopperlistLoading,COP1LCH.l
	clr.w	COPJMP1.l
	move.l	#IrqLoading,$6C.l
L220C6
	tst.b	LoadingCounter.l
	bne.b	L220C6
	move.l	$4.w,a6
	lea	($6,PC),a5
	jsr	-$1E(a6) ; Supervisor
	lea	$2.l,a0
	reset
	jmp	(a0)
IrqLoading
	move.w	INTREQR.l,d0
	btst.l	#$5,d0
	bne.b	L220F8
	move.w	d0,INTREQ.l
	bra.b	L22106
L220F8
	move.w	#$20,INTREQ.l
	subq.b	$1,LoadingCounter.l
L22106
	rte
WaitBlitter
	btst.b	#$E,DMACONR.l
	bne.b	WaitBlitter
	rts

LoadingCounter
	dc.b	0			; loading countdown

	even

CopperlistLoading
L2213E
	dc.w	$0100,$0000,$0096,$0020,$0092,$0038,$0094,$00D0
	dc.w	$0108,$0000,$0102,$0000,$0180,$0000,$0182,$011F
	dc.w	$A001,$FFFE,$0100,$1200
L2213E
	dc.w	$00E0,$0000,$00E2,$0000,$A111,$FFFE,$0182,$033F
	dc.w	$A211,$FFFE,$0182,$055F,$A311,$FFFE,$0182,$077F
	dc.w	$A411,$FFFE,$0182,$099F,$A511,$FFFE,$0182,$0BBF
	dc.w	$A611,$FFFE,$0182,$0DDF,$A711,$FFFE,$0182,$0FFF
	dc.w	$A801,$FFFE,$0100,$0000,$FFFF,$FFFE

SmallLogoData
	incbin	"data/smalllogo.raw"

; ============================================================
; Main Demo Code + Music Player
; ============================================================

; --------------------------------------------------------
; MainInit
; Main entry point of the demo. Takes over the system,
; initialises everything, then sequences through 4 phases
; by busy-waiting on flags set by the IRQ handlers.
; On exit, restores the system and returns to AmigaOS.
; --------------------------------------------------------
MainInit
	movem.l	d0-d7/a0-a6,-(a7)

	; Check if this is a warm-reboot entry. The spurious
	; interrupt vector ($60) is non-zero after a cold boot,
	; so we test it to detect first run vs warm restart.
	tst.b	$60.l			; spurious IRQ vector set?
	beq.b	.firstrun		; no -> first run, continue init
	tst.b	$7C.l			; NMI vector set? (warm reboot)
	bne.w	SetupLoadScreen		; yes -> show loading screen + reset

	; --- System takeover ---
.firstrun
	bsr.w	PatchExecChecksum	; install warm-reboot handler
	move.l	$4.w,a6
	jsr	-$84(a6)		; Forbid - kill multitasking
	move.b	#$7F,CIAA_CRA.l		; disable all CIA-A interrupts

	; --- Initialise subsystems ---
	bsr.w	L2277C			; init display/gfx memory
	bsr.w	MusicInit		; parse module, set up player
	move.w	#$80,DMACON.l		; disable copper DMA (while we set up)
	bsr.w	L22D88			; init copper effect area
	bsr.w	L22F8A			; init 4096-color tables
	bsr.w	SetupGfxPtrs		; patch bitplane pointers in copper lists
	bsr.w	L244A8			; init scrolltext state
	bsr.w	L245BE			; init credits scrolltext state
	bsr.w	SetupBplCredits		; set up credits bitplane pointers
	bsr.w	L2263C			; set up title bitplane pointer
	bsr.w	.waitvpos		; wait for vertical blank

	; --- Activate display ---
	move.l	#CopperlistTitle,COP1LCH.l
	clr.w	COPJMP1.l		; start copper
	move.w	#-$7F80,DMACON.l	; enable copper + bitplane DMA ($8080)

	; --- Take over interrupts ---
	move.w	INTENAR.l,SavedIntena.l	; save current interrupt state
	move.w	#$7FFF,INTENA.l		; disable all interrupts
	move.w	#-$3FE0,INTENA.l	; enable master + VBI only ($C020)
	move.l	$6C.w,SavedIrqVec.l	; save original level 3 vector
	move.l	#IrqPhase1,$6C.w	; install phase 1 handler

	; ======================================
	; Phase 1: Title screen fade-in
	; IrqPhase1 fades the logo in over ~140 frames.
	; When done, it sets FlagPhase1Done.
	; ======================================
.waitphase1
	tst.b	FlagPhase1Done.l
	beq.b	.waitphase1

	; ======================================
	; Phase 2: Copper show intro scroll
	; IrqPhase2 runs the scrolltext + music.
	; When the scroll script signals, it sets FlagPhase2Done.
	; ======================================
	move.l	#CopperlistCShow,COP1LCH.l
	clr.w	COPJMP1.l
.waitphase2
	tst.b	FlagPhase2Done.l
	beq.b	.waitphase2

	; ======================================
	; Phase 3: Main copper effect show
	; IrqPhase3 dispatches the 46 copper effects.
	; Left mouse button exits to phase 4.
	; ======================================
	move.l	#CopperlistCredits,COP1LCH.l
	clr.w	COPJMP1.l
	move.w	#-$7F80,DMACON.l	; ensure DMA on ($8080)
.waitphase3
	tst.b	FlagPhase3Done.l
	beq.b	.waitphase3

	; --- Transition: blank screen, build credits copper list ---
	move.w	#$0,BPLCON0.l		; display off
	move.w	#$80,DMACON.l		; disable copper DMA
	move.l	#IrqMusicOnly,$6C.l	; minimal IRQ: just keep music playing
	move.l	#$0,COLOR00.l		; black background
	move.l	#CopperlistBlank,COP1LCH.l
	clr.w	COPJMP1.l
	move.w	#-$7F80,DMACON.l	; re-enable DMA ($8080)
	bsr.w	L22654			; build credits copper list dynamically

	; Wait for left mouse button release before continuing
.waitlmb
	btst.b	#$6,CIAA_PRA.l		; left mouse button
	beq.b	.waitlmb		; held down? keep waiting

	; ======================================
	; Phase 4: Credits/end screen
	; IrqPhase4 runs credits scroll + music.
	; Right mouse button exits.
	; ======================================
	move.l	#EffectParams,COP1LCH.l	; credits copper list was built at EffectParams
	clr.w	COPJMP1.l
	move.l	#IrqPhase4,$6C.w
.waitphase4
	tst.b	FlagPhase4Done.l
	beq.b	.waitphase4

	; --- System restore ---
	move.l	SavedIrqVec.l,$6C.l	; restore original IRQ vector
	move.l	$4.w,a6			; ExecBase
	move.l	$9C(a6),a6		; GfxBase (from ExecBase->IntVects)
	move.l	$26(a6),COP1LCH.l	; restore system copper list (copinit)
	move.w	#$0,COPJMP1.l		; restart copper
	bsr.w	MusicSilence		; silence all audio channels
	move.b	#-$65,CIAA_CRA.l	; re-enable CIA-A interrupts ($9B)
	move.w	#-$7F60,DMACON.l	; enable copper + bitplane + sprite DMA ($80A0)
	move.w	SavedIntena.l,d0	; restore interrupt enable state
	bset.l	#$F,d0			; set master enable bit
	move.w	d0,INTENA.l
	move.l	$4.w,a6
	jsr	-$8A(a6)		; Permit - resume multitasking
	bra.w	BlitClearRestore	; clear screen + remove capture vectors + return

; --------------------------------------------------------
; WaitVposFf - wait for raster line $FF (bottom of screen)
; Used to sync with the display before activating copper.
; --------------------------------------------------------
.waitvpos
	cmpi.b	#-$1,VHPOSR.l
	bne.b	.waitvpos
	rts

; --------------------------------------------------------
; IrqPhase1 - Title screen fade-in
; Runs the colour fade routine each VBI, gradually
; bringing the Amonia logo from black to full palette.
; After 140 frames ($8C), chains to IrqPhase2.
; --------------------------------------------------------
IrqPhase1
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	INTREQR.l,d0
	btst.l	#$5,d0			; VBI?
	bne.b	.vbi
	move.w	d0,INTREQ.l		; not VBI - acknowledge and return
	bra.b	.done
.vbi
	move.w	#$20,INTREQ.l		; acknowledge VBI
	bsr.w	L24792			; update scroll timing
	bsr.w	L246F2			; fade colours toward target palette
	cmpi.w	#$8C,FadeCounter.l	; fade complete? (140 frames)
	blt.b	.done
	move.l	#IrqPhase2,$6C.w	; chain to next phase
	move.b	#$1,FlagPhase1Done.l	; signal main loop
.done
	movem.l	(a7)+,d0-d7/a0-a6
	rte

; --------------------------------------------------------
; IrqPhase2 - Copper show intro scroll
; Plays music and runs the intro scrolltext. When the
; scrolltext script sets the transition flag (L249F9),
; chains to IrqPhase3.
; --------------------------------------------------------
IrqPhase2
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	INTREQR.l,d0
	btst.l	#$5,d0
	bne.b	.vbi
	move.w	d0,INTREQ.l
	bra.b	.done
.vbi
	move.w	#$20,INTREQ.l
	bsr.w	MusicTick		; advance music
	bsr.w	L247C6			; advance scrolltext
	tst.b	L249F9.l		; scrolltext script says move on?
	beq.b	.done
	move.l	#IrqPhase3,$6C.w	; chain to main show
	move.b	#$1,FlagPhase2Done.l
.done
	movem.l	(a7)+,d0-d7/a0-a6
	rte

; --------------------------------------------------------
; IrqPhase3 - Main copper effect show
; The heart of the demo. Each VBI:
; 1. Looks up the current effect in EffectTable
; 2. Calls the effect routine (which renders copper bars)
; 3. Advances the scrolltext
; 4. Checks left mouse button to exit
; Right mouse button (POTINP bit 10) freezes the scroll.
; --------------------------------------------------------
IrqPhase3
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	INTREQR.l,d0
	btst.l	#$5,d0
	bne.b	.vbi
	move.w	d0,INTREQ.l
	bra.b	.done

.vbi
	move.w	#$20,INTREQ.l

	; --- Dispatch current effect ---
.dispatch
	clr.l	d0
	move.w	EffectIndex.l,d0	; current effect number
	mulu.w	#$4,d0			; *4 for longword table
	lea	EffectTable.l,a0
	adda.l	d0,a0
	cmpi.l	#$0,(a0)		; null entry = end of table
	bne.b	.run
	move.w	#$0,EffectIndex.l	; wrap to start
	bra.b	.dispatch
.run
	move.l	(a0),a0			; a0 = effect routine address
	bsr.w	WaitBlitter
	move.l	#$FFF0FFF,BLTAFWM.l	; set blitter masks for copper writes
	jsr	(a0)			; call effect!
	bsr.w	WaitBlitter
	move.l	#-$1,BLTAFWM.l		; restore blitter masks

	; --- Scrolltext (right mouse freezes) ---
	btst.b	#$A,POTINP.l		; right mouse button?
	beq.w	.noscroll		; pressed -> freeze scroll
	bsr.w	L242AC			; advance main scrolltext
.noscroll
	bsr.w	L244d2			; render small top scrolltext

	; --- Exit check ---
	btst.b	#$6,CIAA_PRA.l		; left mouse button?
	bne.b	.done			; not pressed -> continue
	move.l	SavedIrqVec.l,$6C.w	; restore system IRQ (temporary)
	move.b	#$1,FlagPhase3Done.l	; signal main loop to move to credits
.done
	movem.l	(a7)+,d0-d7/a0-a6
	rte

; --------------------------------------------------------
; IrqMusicOnly - Minimal VBI handler
; Just keeps the music playing during the phase 3->4
; transition while the credits screen is being built.
; --------------------------------------------------------
IrqMusicOnly
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	INTREQR.l,d0
	btst.l	#$5,d0
	bne.b	.vbi
	move.w	d0,INTREQ.l
	bra.b	.done
.vbi
	move.w	#$20,INTREQ.l
	bsr.w	MusicTick
.done
	movem.l	(a7)+,d0-d7/a0-a6
	rte

; --------------------------------------------------------
; IrqPhase4 - Credits/end screen
; Plays music, runs the credits scrolltext.
; Right mouse button (POTINP bit 10) exits the demo.
; On exit, sets FlagPhase4Done to unblock the main loop
; which then restores the system.
; --------------------------------------------------------
IrqPhase4
	movem.l	d0-d7/a0-a6,-(a7)
	move.w	INTREQR.l,d0
	btst.l	#$5,d0
	bne.b	.vbi
	move.w	d0,INTREQ.l
	bra.b	.done
.vbi
	move.w	#$20,INTREQ.l
	btst.b	#$A,POTINP.l		; right mouse button?
	beq.b	.noscroll		; pressed -> skip scroll update
	bsr.w	L245d6			; advance credits scrolltext
.noscroll
	bsr.w	MusicTick		; keep music going
	btst.b	#$A,POTINP.l		; right mouse button still?
	bne.b	.done			; not pressed -> continue
	move.l	SavedIrqVec.l,$6C.w	; restore original IRQ vector
	move.b	#$1,FlagPhase4Done.l	; signal main loop to exit
.done
	movem.l	(a7)+,d0-d7/a0-a6
	rte
SetupBplCredits
	lea	L51708.l,a0
	move.l	#CreditsGfxData,d0
	move.b	#$5,d1
L22622
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	swap	d0
	addi.l	#$6E0,d0
	addq.l	$8,a0
	subq.b	$1,d1
	bne.b	L22622
	rts
L2263C
	lea	L5175A.l,a0
	move.l	#L657AC,d0
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	rts
L22654
	movem.l	d0-d1/a0,-(a7)
	bsr.w	WaitBlitter
ClearPlayfield
	move.l	#L49a3E,BLTDPTH.l
	move.l	#$1000000,BLTCON0.l
	move.w	#$0,BLTDMOD.l
	move.w	#$4014,BLTSIZE.l
	bsr.w	WaitBlitter
	lea	EffectParams.l,a0
	move.l	#$1000000,(a0)+
	move.l	#$1800000,(a0)+
	move.l	#$1080000,(a0)+
	move.l	#$10200CC,(a0)+
	move.l	#$920030,(a0)+
	move.l	#$9400C8,(a0)+
	move.l	#$2C11FFFE,(a0)+
	move.l	#$1001200,(a0)+
	move.l	#$E00000,(a0)+
	move.l	#$E20000,(a0)+
	move.l	#$20,d0
	move.l	#$2CE1FFFE,d1
L226D2
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820823,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820a35,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820C47,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820E59,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820B6B,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$182077D,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$182038F,(a0)+
	move.l	d1,(a0)+
	addi.l	#$1000000,d1
	move.l	#$1820000,(a0)+
	subq.l	$1,d0
	bne.b	L226d2
	move.l	d1,(a0)+
	move.l	#$1000000,(a0)+
	move.l	#-$2,(a0)+
	move.l	a0,L249d0.l
	move.l	a0,d0
	lea	EffectParams.l,a0
	adda.l	#$20,a0
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	bsr.w	WaitBlitter
	movem.l	(a7)+,d0-d1/a0
	rts
L2277C
	bset.b	#$7,CIAB_PRA.l
	bclr.b	#$3,CIAB_PRA.l
	bset.b	#$7,CIAB_PRA.l
	bclr.b	#$4,CIAB_PRA.l
	bset.b	#$1,CIAA_PRA.l
	rts
SetupGfxPtrs
	lea	L51852.l,a0
	move.b	#$5,d0
	move.l	#LogoData,d1
L227B6
	move.w	d1,$6(a0)
	swap	d1
	move.w	d1,$2(a0)
	swap	d1
	addi.l	#$848,d1
	addq.l	$8,a0
	subq.b	$1,d0
	bne.b	L227B6
	rts
	bsr.w	MusicTick
	rts
	lea	EffectParams.l,a0
	lea	L4922E.l,a1
	move.l	(a0),(a1)
	move.l	$4(a0),$4(a1)
	move.b	#$0,L49236.l
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22E66
	bsr.w	MusicTick
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	EffectParams.l,a0
	lea	L4922E.l,a1
	move.l	(a0),(a1)
	move.l	$4(a0),$4(a1)
	move.b	#$1,L49236.l
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22E66
	bsr.w	MusicTick
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	L49212.l,a0
	lea	L4922E.l,a1
	move.l	(a0),(a1)
	move.l	$4(a0),$4(a1)
	move.b	#$1,L49236.l
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22E66
	bsr.w	MusicTick
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	L4921A.l,a0
	lea	L4922E.l,a1
	move.l	(a0),(a1)
	move.l	$4(a0),$4(a1)
	move.b	#$1,L49236.l
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22E66
	bsr.w	MusicTick
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	L49222.l,a0
	lea	L4922E.l,a1
	move.l	(a0),(a1)
	move.l	$4(a0),$4(a1)
	move.b	#$1,L49236.l
	move.b	#$1,L249DA.l
	bsr.w	L22E66
	bsr.w	MusicTick
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	L4975C.l,a0
	lea	SineSpeeds.l,a1
	move.l	#$C,d0
	bsr.b	L22996
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22FC4
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	lea	L49768.l,a0
	lea	SineSpeeds.l,a1
	move.l	#$C,d0
	bsr.b	L22996
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22FC4
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	lea	L49774.l,a0
	lea	SineSpeeds.l,a1
	move.l	#$C,d0
	bsr.b	L22996
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22FC4
	bsr.w	MusicTick
	rts
L22996
	move.b	(a0)+,(a1)+
	subq.b	$1,d0
	bne.b	L22996
	rts
	dc.b	$61
	dc.b	$00
	dc.b	$07
	dc.b	$DA
	dc.b	$13
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$DA
	dc.b	$61
	dc.b	$00
	dc.b	$13
	dc.b	$7E
	dc.b	$61
	dc.b	$00
	dc.b	$04
	dc.b	$44
	dc.b	$4E
	dc.b	$75
	dc.b	$61
	dc.b	$00
	dc.b	$08
	dc.b	$44
	dc.b	$13
	dc.b	$FC
	dc.b	$00
	dc.b	$23
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$DB
	dc.b	$13
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$DA
	dc.b	$61
	dc.b	$00
	dc.b	$13
	dc.b	$60
	dc.b	$61
	dc.b	$00
	dc.b	$04
	dc.b	$26
	dc.b	$4E
	dc.b	$75
	lea	L4a191.l,a0
	move.b	#$0,-$1(a0)
	move.b	#$0,(a0)
	move.b	#$0,$1(a0)
	bsr.w	L232BA
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	lea	L4a191.l,a0
	move.b	#$2,(a0)
	move.b	#$0,$1(a0)
	bsr.w	L232BA
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	lea	L4a191.l,a0
	move.b	#$2,(a0)
	move.b	#-$1,$1(a0)
	bsr.w	L232BA
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	lea	L4a191.l,a0
	move.b	#$2,(a0)
	move.b	#-$3,$1(a0)
	bsr.w	L232BA
	move.b	#$1,L249DA.l
	bsr.w	L22DF4
	bsr.w	MusicTick
	rts
	lea	L4a191.l,a0
	move.b	#$2,(a0)
	move.b	#-$7,$1(a0)
	bsr.w	L232BA
	move.b	#$1,L249DA.l
	bsr.w	L22DF4
	bsr.w	MusicTick
	rts
	bsr.w	MusicTick
	move.b	#$1,L4a198.l
	bsr.w	L23446
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	rts
	bsr.w	MusicTick
	bsr.w	L23446
	bsr.w	L234E8
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	rts
	bsr.w	MusicTick
	bsr.w	L234FA
	move.b	#$21,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	rts
	bsr.w	L23666
	bsr.w	MusicTick
	move.b	#$1,L249DA.l
	bsr.w	L22DF4
	rts
	bsr.w	L23738
	move.b	#$1,L249DA.l
	bsr.w	L22DF4
	bsr.w	MusicTick
	rts
	move.b	#$0,L4A959.l
	move.b	#$0,L4A95A.l
	move.b	#$0,L4A95B.l
	move.b	#$0,L4A958.l
	bsr.w	L237FE
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	move.b	#$0,L4A959.l
	move.b	#$0,L4A95A.l
	move.b	#$2,L4A95B.l
	bsr.w	L237FE
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	move.b	#$0,L4A959.l
	move.b	#$14,L4A95A.l
	move.b	#$2,L4A95B.l
	bsr.w	L237FE
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	move.b	#-$1,L4A959.l
	move.b	#$14,L4A95A.l
	move.b	#$2,L4A95B.l
	bsr.w	L237FE
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	move.b	#$2,L4A959.l
	move.b	#$14,L4A95A.l
	move.b	#$2,L4A95B.l
	bsr.w	L237FE
	move.b	#$1,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	bsr.w	L2388C
	lea	L4A98E.l,a0
	bsr.w	L22CF2
	bsr.w	MusicTick
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	bsr.w	L2388C
	lea	L4A996.l,a0
	bsr.w	L22CF2
	bsr.w	MusicTick
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	bsr.w	L2388C
	lea	L4A99E.l,a0
	bsr.w	L22CF2
	bsr.w	MusicTick
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	bsr.w	L2388C
	lea	L4A9a6.l,a0
	bsr.w	L22CF2
	bsr.w	MusicTick
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	L22DF4
	bsr.w	L22F3E
	rts
	lea	L4A98E.l,a0
	bsr.w	L22CF2
	bra.b	L22d48
L22CF2
	move.b	#$8,d0
	lea	L4A986.l,a1
L22CFC
	move.b	(a0)+,(a1)+
	subq.b	$1,d0
	bne.b	L22CFC
	rts
	bsr.w	L23978
	move.b	#$1F,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
	move.w	#$1,L277F2.l
	bsr.w	L23Ad2
	move.b	#$25,L249DB.l
	move.b	#$0,L249DA.l
	bsr.w	MusicTick
	bsr.w	L22DF4
	rts
L22D48
	bsr.w	MusicTick
	lea	L5192C.l,a0
	move.b	#$32,d0
L22D56
	bsr.w	WaitBlitter
	move.w	#$CA,BLTDMOD.l
	move.l	#$1000000,BLTCON0.l
	move.l	a0,BLTDPTH.l
	move.w	#$2001,BLTSIZE.l
	addq.l	$4,a0
	subq.b	$1,d0
	bne.b	L22d56
	addq.w	$1,EffectIndex.l
	rts
L22D88
	lea	L51926.l,a0
	move.l	#$80,d0
	move.l	#$7721FFFE,d1
L22D9A
	move.l	#$32,d2
	move.l	d1,(a0)+
	bsr.b	L22DB0
	addi.l	#$1000000,d1
	subq.b	$1,d0
	bne.b	L22D9A
	rts
L22DB0
	move.l	#$1800000,(a0)+
	subq.b	$1,d2
	bne.b	L22DB0
	rts
	dc.b	$0C
	dc.b	$39
	dc.b	$00
	dc.b	$01
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$FC
	dc.b	$67
	dc.b	$1A
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$02
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$16
	dc.b	$66
	dc.b	$0E
	dc.b	$52
	dc.b	$79
	dc.b	$00
	dc.b	$02
	dc.b	$4B
	dc.b	$46
	dc.b	$13
	dc.b	$FC
	dc.b	$00
	dc.b	$01
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$FC
	dc.b	$4E
	dc.b	$75
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$02
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$16
	dc.b	$66
	dc.b	$02
	dc.b	$4E
	dc.b	$75
	dc.b	$42
	dc.b	$39
	dc.b	$00
	dc.b	$02
	dc.b	$49
	dc.b	$FC
	dc.b	$4E
	dc.b	$75
L22DF4
	cmpi.b	#$1,L249DA.l
	bne.b	L22E46
	move.l	L249d6.l,a0
	cmpi.b	#-$1,(a0)
	beq.b	L22E30
	move.b	#-$80,d0
	lea	L51926.l,a1
L22E14
	cmpi.b	#-$1,(a0)
	beq.b	L22E3C
	move.b	(a0)+,$1(a1)
	adda.l	#$CC,a1
	subq.b	$1,d0
	bne.b	L22E14
	addq.l	$1,L249d6.l
	rts
L22E30
	move.l	#L249DC,L249d6.l
	bra.b	L22DF4
L22E3C
	move.l	#L249DC,a0
	bra.b	L22E14
	dc.b	$4E
	dc.b	$75
L22E46
	lea	L51926.l,a0
	lea	L249DB.l,a1
	move.b	#-$80,d0
L22E56
	move.b	(a1),$1(a0)
	adda.l	#$CC,a0
	subq.b	$1,d0
	bne.b	L22E56
	rts
L22E66
	bsr.w	WaitBlitter
	move.l	#$9F00000,BLTCON0.l
	move.w	#$0,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$32,d0
	lea	L5192C.l,a1
	clr.l	d1
	clr.l	d2
	clr.l	d3
	move.b	L4922A.l,d1
	move.b	L4922B.l,d2
	move.b	L4922C.l,d3
	move.b	L4922D.l,d4
	lea	SineTable.l,a0
L22EB4
	lea	L49238.l,a2
	clr.l	d5
	move.b	($0,a0,d1*$1),d5
	add.b	($0,a0,d2*$1),d5
	add.b	($0,a0,d3*$1),d5
	add.b	($0,a0,d4*$1),d5
	mulu.w	#$2,d5
	adda.l	d5,a2
	bsr.b	L22F24
	add.b	L49232.l,d1
	add.b	L49233.l,d2
	add.b	L49234.l,d3
	add.b	L49235.l,d4
	addq.l	$4,a1
	subq.b	$1,d0
	bne.b	L22EB4
	move.b	L4922E.l,d0
	add.b	d0,L4922A.l
	move.b	L4922F.l,d0
	add.b	d0,L4922B.l
	move.b	L49230.l,d0
	add.b	d0,L4922C.l
	move.b	L49231.l,d0
	add.b	d0,L4922D.l
	rts
L22F24
	bsr.w	WaitBlitter
	move.l	a2,BLTAPTH.l
	move.l	a1,BLTDPTH.l
	move.w	#$2001,BLTSIZE.l
	rts
L22F3E
	cmpi.b	#$1,L49236.l
	bne.b	L22F88
	bsr.b	L22F8A
	lea	L495B8.l,a0
	move.w	(a0)+,d0
	bsr.w	WaitBlitter
	move.l	#$9F00000,BLTCON0.l
	move.l	#$0,BLTAMOD.l
	move.l	a0,BLTAPTH.l
	move.l	#L495B8,BLTDPTH.l
	move.w	#$3441,BLTSIZE.l
	move.w	d0,L4975A.l
L22F88
	rts
L22F8A
	move.b	#$38,d0
	lea	L495B8.l,a0
	lea	L49238.l,a2
L22F9A
	move.l	a0,a1
	move.b	#$8,d1
L22FA0
	move.w	(a1)+,d3
	move.w	d3,(a2)+
	subq.b	$1,d1
	bne.b	L22Fa0
	addq.l	$2,a0
Effect4096Color
	subq.b	$1,d0
	bne.b	L22F9A
	rts
	bsr.w	MusicTick
	lea	L4922A.l,a0
	clr.l	(a0)
	addq.w	$1,EffectIndex.l
	rts
L22FC4
	clr.l	d1
	clr.l	d2
	clr.l	d3
	clr.l	d4
	clr.l	d5
	clr.l	d6
	move.b	SinePhases.l,d1
	move.b	L49781.l,d2
	move.b	L49782.l,d3
	move.b	L49783.l,d4
	move.b	L49784.l,d5
	move.b	L49785.l,d6
	move.b	#$18,d0
	lea	BLTDDAT.l,a6
	lea	SineTable.l,a0
	lea	L532E2.l,a1
	addq.l	$6,a1
	bsr.w	WaitBlitter
	move.w	#$CA,$60(a6)
	move.w	#$0,$62(a6)
	move.w	#$0,$64(a6)
	move.w	#$CA,$66(a6)
L23028
	clr.l	d7
	lea	ColorTableRed.l,a2
	move.b	($0,a0,d1*$1),d7
	add.b	($0,a0,d2*$1),d7
	lsl.l	#$1,d7
	adda.l	d7,a2
	bsr.w	L230E4
	clr.l	d7
	lea	ColorTableGreen.l,a2
	move.b	($0,a0,d3*$1),d7
	add.b	($0,a0,d4*$1),d7
	lsl.l	#$1,d7
	adda.l	d7,a2
	bsr.w	L23100
	clr.l	d7
	lea	ColorTableBlue.l,a2
	move.b	($0,a0,d5*$1),d7
	add.b	($0,a0,d6*$1),d7
	lsl.l	#$1,d7
	adda.l	d7,a2
	bsr.w	L23100
	add.b	SineDeltas.l,d1
	add.b	L4978D.l,d2
	add.b	L4978E.l,d3
	add.b	L4978F.l,d4
	add.b	L49790.l,d5
	add.b	L49791.l,d6
	addq.l	$4,a1
	subq.b	$1,d0
	bne.b	L23028
	move.b	SineSpeeds.l,d0
	add.b	d0,SinePhases.l
	move.b	L49787.l,d0
	add.b	d0,L49781.l
	move.b	L49788.l,d0
	add.b	d0,L49782.l
	move.b	L49789.l,d0
	add.b	d0,L49783.l
	move.b	L4978A.l,d0
	add.b	d0,L49784.l
	move.b	L4978B.l,d0
	add.b	d0,L49785.l
	rts
L230E4
	bsr.w	WaitBlitter
	move.l	#$9F00000,$40(a6)
	move.l	a2,$50(a6)
	move.l	a1,$54(a6)
	move.w	#$1001,$58(a6)
	rts
L23100
	bsr.w	WaitBlitter
	move.l	#$FCa0000,$40(a6)
	move.l	a1,$48(a6)
	move.l	a2,$4C(a6)
	move.l	a2,$50(a6)
	move.l	a1,$54(a6)
	move.w	#$1001,$58(a6)
	rts
	dc.b	$0C
	dc.b	$39
	dc.b	$00
	dc.b	$D7
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$06
	dc.b	$6D
	dc.b	$F6
	dc.b	$4D
	dc.b	$F9
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$00
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$05
	dc.b	$32
	dc.b	$E2
	dc.b	$5C
	dc.b	$88
	dc.b	$10
	dc.b	$3C
	dc.b	$00
	dc.b	$18
	dc.b	$61
	dc.b	$00
	dc.b	$EF
	dc.b	$C6
	dc.b	$3D
	dc.b	$7C
	dc.b	$00
	dc.b	$CA
	dc.b	$00
	dc.b	$66
	dc.b	$2D
	dc.b	$7C
	dc.b	$01
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$40
	dc.b	$2D
	dc.b	$48
	dc.b	$00
	dc.b	$54
	dc.b	$3D
	dc.b	$7C
	dc.b	$20
	dc.b	$01
	dc.b	$00
	dc.b	$58
	dc.b	$58
	dc.b	$88
	dc.b	$53
	dc.b	$00
	dc.b	$66
	dc.b	$DE
	dc.b	$4E
	dc.b	$75
SpectrumAnalyser
	bsr.w	MusicTick
	lea	SinePhases.l,a0
	clr.l	(a0)+
	clr.w	(a0)
	addq.w	$1,EffectIndex.l
	rts
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$66
	dc.b	$12
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BC
	dc.b	$61
	dc.b	$1E
	dc.b	$08
	dc.b	$79
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$4E
	dc.b	$75
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BC
	dc.b	$50
	dc.b	$88
	dc.b	$61
	dc.b	$0A
	dc.b	$08
	dc.b	$79
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$4E
	dc.b	$75
	dc.b	$20
	dc.b	$3C
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$32
	dc.b	$43
	dc.b	$F9
	dc.b	$00
	dc.b	$05
	dc.b	$19
	dc.b	$26
	dc.b	$D3
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$06
	dc.b	$66
	dc.b	$61
	dc.b	$00
	dc.b	$EF
	dc.b	$4A
	dc.b	$33
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$64
	dc.b	$33
	dc.b	$FC
	dc.b	$00
	dc.b	$CA
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$66
	dc.b	$23
	dc.b	$FC
	dc.b	$09
	dc.b	$F0
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$40
	dc.b	$61
	dc.b	$00
	dc.b	$EF
	dc.b	$2C
	dc.b	$23
	dc.b	$C8
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$50
	dc.b	$23
	dc.b	$C9
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$54
	dc.b	$33
	dc.b	$FC
	dc.b	$1E
	dc.b	$01
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$58
	dc.b	$58
	dc.b	$89
	dc.b	$53
	dc.b	$00
	dc.b	$66
	dc.b	$E2
	dc.b	$4E
	dc.b	$75
	dc.b	$43
	dc.b	$F9
	dc.b	$00
	dc.b	$05
	dc.b	$19
	dc.b	$26
	dc.b	$D3
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$06
	dc.b	$66
	dc.b	$61
	dc.b	$0E
	dc.b	$61
	dc.b	$2E
	dc.b	$61
	dc.b	$4E
	dc.b	$08
	dc.b	$79
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$4E
	dc.b	$75
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$66
	dc.b	$0E
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9D
	dc.b	$B4
	dc.b	$10
	dc.b	$3C
	dc.b	$00
	dc.b	$13
	dc.b	$61
	dc.b	$50
	dc.b	$4E
	dc.b	$75
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9D
	dc.b	$B4
	dc.b	$50
	dc.b	$88
	dc.b	$60
	dc.b	$EE
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$66
	dc.b	$0E
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9E
	dc.b	$AC
	dc.b	$10
	dc.b	$3C
	dc.b	$00
	dc.b	$0F
	dc.b	$61
	dc.b	$2E
	dc.b	$4E
	dc.b	$75
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9E
	dc.b	$AC
	dc.b	$50
	dc.b	$88
	dc.b	$60
	dc.b	$EE
	dc.b	$08
	dc.b	$39
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$04
	dc.b	$9C
	dc.b	$BA
	dc.b	$66
	dc.b	$0E
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9F
	dc.b	$A4
	dc.b	$10
	dc.b	$3C
	dc.b	$00
	dc.b	$10
	dc.b	$61
	dc.b	$0C
	dc.b	$4E
	dc.b	$75
	dc.b	$41
	dc.b	$F9
	dc.b	$00
	dc.b	$04
	dc.b	$9F
	dc.b	$A4
	dc.b	$50
	dc.b	$88
	dc.b	$60
	dc.b	$EE
	dc.b	$61
	dc.b	$00
	dc.b	$EE
	dc.b	$8A
	dc.b	$33
	dc.b	$FC
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$64
	dc.b	$33
	dc.b	$FC
	dc.b	$00
	dc.b	$CA
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$66
	dc.b	$23
	dc.b	$FC
	dc.b	$09
	dc.b	$F0
	dc.b	$00
	dc.b	$00
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$40
	dc.b	$61
	dc.b	$00
	dc.b	$EE
	dc.b	$6C
	dc.b	$23
	dc.b	$C8
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$50
	dc.b	$23
	dc.b	$C9
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$54
	dc.b	$33
	dc.b	$FC
	dc.b	$1E
	dc.b	$01
	dc.b	$00
	dc.b	$DF
	dc.b	$F0
	dc.b	$58
	dc.b	$58
	dc.b	$89
	dc.b	$53
	dc.b	$00
	dc.b	$66
	dc.b	$E2
	dc.b	$4E
	dc.b	$75
L232BA
	bsr.w	L2340A
	bsr.w	WaitBlitter
	move.l	#L4a09C,BLTAPTH.l
	move.l	#L4a116,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$F01,BLTSIZE.l
	clr.l	d3
	clr.l	d4
	move.b	L4a190.l,d3
	lea	SineTable.l,a1
	move.l	#L51926,d2
	addi.l	#$2310,d2
	addq.l	$6,d2
	move.b	#$32,d0
L23314
	clr.l	d5
	move.b	($0,a1,d3*$1),d5
	divu.w	#$2,d5
	andi.l	#$FF,d5
	mulu.w	#$CC,d5
	move.l	d2,a0
	adda.l	d5,a0
	bsr.b	L2334E
	addq.l	$4,d2
	bsr.b	L23386
	add.b	L4a192.l,d3
	subq.b	$1,d0
	bne.b	L23314
	bsr.w	L233C8
	move.b	L4a191.l,d0
	add.b	d0,L4a190.l
	rts
L2334E
	bsr.w	WaitBlitter
	move.l	#L4a116,BLTAPTH.l
	move.l	a0,BLTDPTH.l
	move.w	#$6,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$201,BLTSIZE.l
	rts
L23386
	move.w	L4a116.l,d1
	bsr.w	WaitBlitter
	move.l	#L4a118,BLTAPTH.l
	move.l	#L4a116,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$F01,BLTSIZE.l
	move.w	d1,L4a18E.l
	rts
L233C8
	move.w	L4a09C.l,d0
	bsr.w	WaitBlitter
	move.l	#L4a09E,BLTAPTH.l
	move.l	#L4a09C,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$F01,BLTSIZE.l
	move.w	d0,L4a114.l
	rts
L2340A
	move.b	#$32,d0
	lea	L51926.l,a0
	adda.l	#$2316,a0
L2341A
	bsr.w	WaitBlitter
	move.l	#$1000000,BLTCON0.l
	move.w	#$CA,BLTDMOD.l
	move.l	a0,BLTDPTH.l
	move.w	#$a01,BLTSIZE.l
	addq.l	$4,a0
	subq.b	$1,d0
	bne.b	L2341A
	rts
L23446
	lea	L51948.l,a1
	lea	L4a194.l,a2
	lea	L2495A.l,a0
	bsr.b	L23474
	lea	L24976.l,a0
	bsr.b	L23474
	lea	L24992.l,a0
	bsr.b	L23474
	lea	L249AE.l,a0
	bsr.b	L23474
	rts
L23474
	tst.w	(a0)
	bne.b	L23484
	tst.b	(a2)
	beq.b	L2347E
	subq.b	$4,(a2)
L2347E
	bsr.b	L23496
	addq.l	$1,a2
	rts
L23484
	move.b	$13(a0),d5
	andi.b	#-$4,d5
	addi.b	#$18,d5
	move.b	d5,(a2)
	clr.w	(a0)
	bra.b	L2347E
L23496
	move.b	L4a198.l,d0
	clr.l	d1
	move.b	(a2),d1
	lsl.w	#$1,d1
	lea	L4a19A.l,a3
	adda.l	d1,a3
	bsr.w	WaitBlitter
	move.w	#$0,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
L234C8
	bsr.w	WaitBlitter
	move.l	a1,BLTDPTH.l
	move.l	a3,BLTAPTH.l
	move.w	#$2001,BLTSIZE.l
	addq.l	$4,a1
	subq.b	$1,d0
	bne.b	L234C8
	rts
L234E8
	cmpi.b	#$A,L4a198.l
	beq.b	L234F8
	addq.b	$1,L4a198.l
L234F8
	rts
L234FA
	bsr.b	L23506
	bsr.w	L235F2
	bsr.w	L2364E
	rts
L23506
	lea	L2488C.l,a1
	lea	L4a350.l,a2
	lea	L4a34A.l,a3
	lea	L2495A.l,a0
	bsr.b	L2353A
	lea	L24976.l,a0
	bsr.b	L2353A
	lea	L24992.l,a0
	bsr.b	L2353A
	lea	L249AE.l,a0
	bsr.b	L2353A
	rts
L2353A
	tst.w	(a0)
	bne.b	L23540
	rts
L23540
	clr.l	d0
	clr.l	d2
	move.w	(a0),d1
L23546
	cmp.w	($0,a1,d2*$1),d1
	beq.b	L2355A
	tst.w	($0,a1,d2*$1)
	beq.w	L235EE
	addq.l	$1,d0
	addq.l	$2,d2
	bra.b	L23546
L2355A
	move.b	(a3),d4
	add.b	d4,($0,a2,d0*$1)
	cmpi.b	#$5A,($0,a2,d0*$1)
	ble.b	L2356E
	move.b	#$5A,($0,a2,d0*$1)
L2356E
	move.b	($0,a2,d0*$1),d4
	cmp.b	(-$1,a2,d0*$1),d4
	ble.b	L2358E
	move.b	$1(a3),d4
	add.b	d4,(-$1,a2,d0*$1)
	cmpi.b	#$58,(-$1,a2,d0*$1)
	ble.b	L2358E
	move.b	#$58,(-$1,a2,d0*$1)
L2358E
	move.b	($0,a2,d0*$1),d4
	cmp.b	($1,a2,d0*$1),d4
	ble.b	L235AE
	move.b	$1(a3),d4
	add.b	d4,($1,a2,d0*$1)
	cmpi.b	#$58,($1,a2,d0*$1)
	ble.b	L235AE
	move.b	#$58,($1,a2,d0*$1)
L235AE
	move.b	(-$1,a2,d0*$1),d4
	cmp.b	(-$2,a2,d0*$1),d4
	ble.b	L235CE
	move.b	$2(a3),d4
	add.b	d4,(-$2,a2,d0*$1)
	cmpi.b	#$56,(-$2,a2,d0*$1)
	ble.b	L235CE
	move.b	#$56,(-$2,a2,d0*$1)
L235CE
	move.b	($1,a2,d0*$1),d4
	cmp.b	($2,a2,d0*$1),d4
	ble.b	L235EE
	move.b	$2(a3),d4
	add.b	d4,($2,a2,d0*$1)
	cmpi.b	#$56,($2,a2,d0*$1)
	ble.b	L235EE
	move.b	#$56,($2,a2,d0*$1)
L235EE
	clr.w	(a0)
	rts
L235F2
	lea	L51940.l,a0
	lea	L4a34D.l,a1
	move.b	#$2C,d0
	bsr.w	WaitBlitter
	move.l	#$9F00000,BLTCON0.l
	move.w	#$0,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
L23620
	lea	L4a37A.l,a2
	clr.l	d1
	move.b	(a1)+,d1
	lsl.w	#$1,d1
	adda.l	d1,a2
	bsr.w	WaitBlitter
	move.l	a2,BLTAPTH.l
	move.l	a0,BLTDPTH.l
	move.w	#$2001,BLTSIZE.l
	addq.l	$4,a0
	subq.b	$1,d0
	bne.b	L23620
	rts
L2364E
	lea	L4a34E.l,a0
	move.b	#$2A,d0
L23658
	tst.b	(a0)
	beq.b	L2365E
	subq.b	$1,(a0)
L2365E
	addq.l	$1,a0
	subq.b	$1,d0
	bne.b	L23658
	rts
L23666
	lea	SineTable.l,a0
	lea	L5192C.l,a1
	clr.l	d1
	clr.l	d2
	clr.l	d3
	clr.l	d4
	move.b	L4a52E.l,d1
	move.b	L4a52F.l,d2
	move.b	L4a530.l,d3
	move.b	L4a531.l,d4
	move.b	#$32,d0
L23696
	clr.l	d5
	move.b	($0,a0,d1*$1),d5
	add.b	($0,a0,d2*$1),d5
	add.b	($0,a0,d3*$1),d5
	add.b	($0,a0,d4*$1),d5
	lsl.w	#$1,d5
	bsr.b	L236FC
	add.b	L4a536.l,d1
	add.b	L4a537.l,d2
	add.b	L4a538.l,d3
	add.b	L4a539.l,d4
	addq.l	$4,a1
	subq.b	$1,d0
	bne.b	L23696
	move.b	L4a532.l,d0
	add.b	d0,L4a52E.l
	move.b	L4a533.l,d0
	add.b	d0,L4a52F.l
	move.b	L4a534.l,d0
	add.b	d0,L4a530.l
	move.b	L4a535.l,d0
	add.b	d0,L4a531.l
	rts
L236FC
	lea	L4a53A.l,a2
	adda.l	d5,a2
	bsr.w	WaitBlitter
	move.l	a1,BLTDPTH.l
	move.l	a2,BLTAPTH.l
	move.w	#$CA,BLTDMOD.l
	move.w	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$2001,BLTSIZE.l
	rts
L23738
	lea	L4a7B2.l,a0
	btst.b	#$0,(a0)
	bne.b	L23758
	cmpi.b	#$50,$1(a0)
	beq.b	L23752
	addq.b	$4,$1(a0)
	bra.b	L2376C
L23752
	bset.b	#$0,(a0)
	bra.b	L23738
L23758
	cmpi.b	#$0,$1(a0)
	beq.b	L23766
	subq.b	$4,$1(a0)
	bra.b	L2376C
L23766
	bclr.b	#$0,(a0)
	bra.b	L23738
L2376C
	bclr.b	#$0,$1(a0)
	clr.l	d7
	move.b	(a0),d7
	clr.l	d6
	move.b	$1(a0),d6
	lea	L5192C.l,a1
	move.l	#$32,d0
L23788
	btst.l	#$0,d7
	bne.b	L237a0
	cmpi.l	#$50,d6
	beq.b	L2379A
	addq.l	$4,d6
	bra.b	L237B2
L2379A
	bset.l	#$0,d7
	bra.b	L23788
L237A0
	cmpi.l	#$0,d6
	beq.b	L237AC
	subq.l	$4,d6
	bra.b	L237B2
L237AC
	bclr.l	#$0,d7
	bra.b	L23788
L237B2
	clr.l	d2
	bclr.l	#$0,d6
	move.b	d6,d2
	lsl.l	#$1,d2
	lea	L4a7B4.l,a2
	adda.l	d2,a2
	bsr.w	WaitBlitter
	move.l	a2,BLTAPTH.l
	move.l	a1,BLTDPTH.l
	move.w	#$0,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$2001,BLTSIZE.l
	addq.l	$4,a1
	subq.l	$1,d0
	bne.b	L23788
	rts
L237FE
	clr.l	d6
	move.b	L4A958.l,d6
	move.l	#$3,d7
	lea	SineTable.l,a0
L23812
	move.l	d6,d1
	move.l	#$30,d0
	lea	L52C54.l,a2
L23820
	move.l	a2,a1
	clr.l	d5
	move.b	($0,a0,d1*$1),d5
	mulu.w	#$CC,d5
	adda.l	d5,a1
	bsr.b	L23854
	add.b	L4A959.l,d1
	addq.l	$4,a2
	subq.l	$1,d0
	bne.b	L23820
	add.b	L4A95A.l,d6
	subq.l	$1,d7
	bne.b	L23812
	move.b	L4A95B.l,d0
	add.b	d0,L4A958.l
	rts
L23854
	bsr.w	WaitBlitter
	move.l	a1,BLTDPTH.l
	move.l	#L4A95C,BLTAPTH.l
	move.w	#$CA,BLTDMOD.l
	move.w	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$4C1,BLTSIZE.l
	rts
L2388C
	bsr.w	L2393E
	clr.l	d1
	clr.l	d2
	clr.l	d3
	clr.l	d4
	move.b	L4A982.l,d1
	move.b	L4A983.l,d2
	move.b	L4A984.l,d3
	move.b	L4A985.l,d4
	lea	SineTable.l,a0
	lea	L495B8.l,a2
	move.b	#$6E,d0
L238C0
	clr.l	d5
	move.b	($0,a0,d1*$1),d5
	add.b	($0,a0,d2*$1),d5
	mulu.w	#$CC,d5
	lea	L5195C.l,a1
	adda.l	d5,a1
	clr.l	d5
	move.b	($0,a0,d3*$1),d5
	add.b	($0,a0,d4*$1),d5
	andi.b	#-$4,d5
	adda.l	d5,a1
	move.w	(a2),(a1)
	move.w	(a2),$CC(a1)
	move.w	(a2)+,$198(a1)
	add.b	L4A986.l,d1
	add.b	L4A987.l,d2
	add.b	L4A988.l,d3
	add.b	L4A989.l,d4
	subq.b	$1,d0
	bne.b	L238C0
	move.b	L4A98A.l,d0
	add.b	d0,L4A982.l
	move.b	L4A98B.l,d0
	add.b	d0,L4A983.l
	move.b	L4A98C.l,d0
	add.b	d0,L4A984.l
	move.b	L4A98D.l,d0
	add.b	d0,L4A985.l
	rts
L2393E
	lea	L5195C.l,a0
	move.b	#$1F,d0
	bsr.w	WaitBlitter
	move.l	#$1000000,BLTCON0.l
	move.w	#$CA,BLTDMOD.l
L2395E
	bsr.w	WaitBlitter
	move.l	a0,BLTDPTH.l
	move.w	#$2001,BLTSIZE.l
	addq.l	$4,a0
	subq.b	$1,d0
	bne.b	L2395E
	rts
L23978
	clr.l	d1
	move.b	L4A9AE.l,d1
	move.b	#$32,d0
	lea	L5192C.l,a1
	lea	SineTable.l,a0
L23990
	lea	L4AB50.l,a2
	clr.l	d2
	move.b	($0,a0,d1*$1),d2
	lsl.l	#$1,d2
	adda.l	d2,a2
	bsr.b	L239C0
	addq.l	$4,a1
	add.b	L4A9AF.l,d1
	subq.b	$1,d0
	bne.b	L23990
	move.b	L4A9B0.l,d0
	add.b	d0,L4A9AE.l
	bsr.b	L239F4
	bsr.b	CopperVUMeter
	rts
L239C0
	bsr.w	WaitBlitter
	move.l	a1,BLTDPTH.l
	move.l	a2,BLTAPTH.l
	move.w	#$0,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$2001,BLTSIZE.l
	rts
L239F4
	bsr.w	WaitBlitter
	move.l	#L4A9BA,BLTAPTH.l
	move.l	#L4AB50,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$2F01,BLTSIZE.l
	rts
CopperVUMeter
	clr.l	d1
	clr.l	d2
	clr.l	d3
	move.b	L4A9B1.l,d1
	move.b	L4A9B2.l,d2
	move.b	L4A9B3.l,d3
	move.l	#$F,d0
	lea	SineTable.l,a0
L23A4E
	clr.l	d4
	move.b	($0,a0,d1*$1),d4
	add.b	($0,a0,d2*$1),d4
	add.b	($0,a0,d3*$1),d4
	lsl.l	#$1,d4
	lea	L4AB50.l,a2
	adda.l	d4,a2
	bsr.w	WaitBlitter
	move.l	#L4AB32,BLTAPTH.l
	move.l	a2,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$3C1,BLTSIZE.l
	add.b	L4A9B4.l,d1
	add.b	L4A9B5.l,d2
	add.b	L4A9B6.l,d3
	subq.b	$1,d0
	bne.b	L23a4E
	move.b	L4A9B7.l,d0
	add.b	d0,L4A9B1.l
	move.b	L4A9B8.l,d0
	add.b	d0,L4A9B2.l
	move.b	L4A9B9.l,d0
	add.b	d0,L4A9B3.l
	rts
L23AD2
	bsr.w	L23BFE
	tst.b	L4ACE0.l
	beq.b	L23AE6
	subq.b	$1,L4ACE0.l
	rts
L23AE6
	bsr.w	L23BC2
	tst.b	L4ACE1.l
	beq.b	L23AFA
	subq.b	$1,L4ACE1.l
	rts
L23AFA
	move.l	L277EC.l,a0
	clr.l	d1
	cmpi.b	#$2A,(a0)
	beq.w	L23B9A
	cmpi.b	#$40,(a0)
	beq.w	L23Ba4
	move.l	#$2F,d0
	move.b	(a0),d1
	lea	L4ACE5.l,a0
	clr.l	d2
L23B22
	cmp.b	(a0),d1
	beq.b	L23B34
	addq.l	$1,a0
	addq.l	$1,d2
	subq.l	$1,d0
	bne.b	L23B22
	move.l	#$2A,d2
L23B34
	mulu.w	#$1E0,d2
	lea	L4Ad14.l,a0
	adda.l	d2,a0
	move.l	#$6,d0
	lea	L50654.l,a1
L23B4C
	bsr.b	L23B66
	addq.l	$2,a0
	addq.l	$2,a1
	subq.l	$1,d0
	bne.b	L23B4C
	move.b	#$5,L4ACE1.l
L23B5E
	addq.l	$1,L277EC.l
	rts
L23B66
	bsr.w	WaitBlitter
	move.l	a0,BLTAPTH.l
	move.l	a1,BLTDPTH.l
	move.w	#$A,BLTAMOD.l
	move.w	#$62,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$a01,BLTSIZE.l
	rts
L23B9A
	move.b	#-$38,L4ACE0.l
	bra.b	L23B5E
L23BA4
	clr.w	EffectIndex.l
	move.w	#$0,L277F2.l
	lea	L277EC.l,a0
	move.l	#L2792A,d0
	move.l	d0,(a0)
	rts
L23BC2
	bsr.w	WaitBlitter
	move.l	#L505FE,BLTAPTH.l
	move.l	#L505FC,BLTDPTH.l
	move.w	#$2,BLTAMOD.l
	move.w	#$2,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$a31,BLTSIZE.l
	rts
L23BFE
	clr.l	d1
	move.b	L4ACE2.l,d1
	move.l	#$2C,d0
	lea	SineTable.l,a0
	lea	L522CC.l,a1
	lea	L50534.l,a3
L23C1E
	clr.l	d2
	move.l	a1,a2
	move.b	($0,a0,d1*$1),d2
	mulu.w	#$CC,d2
	adda.l	d2,a2
	bsr.b	L23C4A
	addq.l	$2,a3
	addq.l	$4,a1
	add.b	L4ACE3.l,d1
	subq.l	$1,d0
	bne.b	L23C1E
	move.b	L4ACE4.l,d0
	add.b	d0,L4ACE2.l
	rts
L23C4A
	bsr.w	WaitBlitter
	move.l	a3,BLTAPTH.l
	move.l	a2,BLTDPTH.l
	move.w	#$62,BLTAMOD.l
	move.w	#$CA,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$B01,BLTSIZE.l
	rts
; --- Noisetracker 2.0 replayer (separate file) ---
	include	"nt20replay.s"

L242AC
	clr.l	d0
L242AE
	move.b	VHPOSR.l,d0
	cmpi.w	#$a0,d0
	ble.b	L242AE
	cmpi.w	#$0,L24C4C.l
	beq.b	ScrollParser
	subq.w	$1,L24C4C.l
	rts
ScrollParser
	bsr.w	L243DA
	cmpi.b	#$0,L24C4F.l
	beq.b	L242E2
	subq.b	$1,L24C4F.l
	rts
L242E2
	move.l	L24C50.l,a0
	cmpi.b	#$20,(a0)
	bne.b	L242F2
	bsr.w	L243B0
L242F2
	move.b	(a0),d1
	cmpi.b	#$40,d1
	beq.w	L24498
	cmpi.b	#$41,d1
	beq.w	L24418
	cmpi.b	#$42,d1
	beq.w	L24428
	cmpi.b	#$43,d1
	beq.w	L24444
	cmpi.b	#$44,d1
	beq.w	L24460
	cmpi.b	#$45,d1
	beq.w	L2447C
	move.b	#$3C,d0
	lea	CharMap.l,a1
L2432E
	cmp.b	(a1),d1
	beq.b	L2434C
	addq.l	$1,a1
	subq.b	$1,d0
	bne.b	L2432E
	bsr.b	L243B0
L2433A
	move.b	L24C4E.l,L24C4F.l
	addq.l	$1,L24C50.l
	rts
L2434C
	move.l	a1,d2
	subi.l	#CharMap,d2
	lsl.l	#$2,d2
	lea	ScrollPtrTable.l,a0
	move.l	($0,a0,d2*$1),a1
	move.l	#$3,d0
	lea	L63DEA.l,a2
L2436C
	bsr.w	WaitBlitter
	move.l	a1,BLTAPTH.l
	move.l	a2,BLTDPTH.l
	move.w	#$24,BLTAMOD.l
	move.w	#$30,BLTDMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$a02,BLTSIZE.l
	adda.l	#$2580,a1
	adda.l	#$820,a2
	subq.l	$1,d0
	bne.b	L2436C
	bra.b	L2433A
L243B0
	bsr.w	WaitBlitter
	move.l	#L63DEA,BLTDPTH.l
	move.w	#$30,BLTDMOD.l
	move.l	#$1000000,BLTCON0.l
	move.w	#$1E02,BLTSIZE.l
	rts
L243DA
	bsr.w	WaitBlitter
	move.l	#L63DBC,BLTAPTH.l
	move.l	#DisplayBuffers,BLTDPTH.l
	move.l	L24C48.l,d0
	move.l	d0,BLTCON0.l
	move.w	#$0,BLTAMOD.l
	move.w	#$0,BLTDMOD.l
	move.w	#$1E1A,BLTSIZE.l
	rts
L24418
	move.w	#$C8,L24C4C.l
	addq.l	$1,L24C50.l
	rts
L24428
	move.l	#-$6100000,L24C48.l
	move.b	#$1F,L24C4E.l
	addq.l	$1,L24C50.l
	bra.w	L242E2
L24444
	move.l	#-$16100000,L24C48.l
	move.b	#$F,L24C4E.l
	addq.l	$1,L24C50.l
	bra.w	L242E2
L24460
	move.l	#-$36100000,L24C48.l
	move.b	#$7,L24C4E.l
	addq.l	$1,L24C50.l
	bra.w	L242E2
L2447C
	move.l	#-$76100000,L24C48.l
	move.b	#$3,L24C4E.l
	addq.l	$1,L24C50.l
	bra.w	L242E2
L24498
	move.l	#L24D80,d0
	move.l	d0,L24C50.l
	bra.w	L242E2
L244A8
	move.l	#L63DBC,d0
	lea	L57FAA.l,a0
	move.b	#$3,d1
L244B8
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	swap	d0
	addi.l	#$820,d0
	addq.l	$8,a0
	subq.b	$1,d1
	bne.b	L244B8
	rts
L244D2
	tst.w	L277F2.l
	beq.b	L244DC
	rts
L244DC
	bsr.w	L24588
	cmpi.b	#$0,L277F0.l
	beq.b	L244F2
	subq.b	$1,L277F0.l
	rts
L244F2
	move.l	L277EC.l,a0
	cmpi.b	#$58,(a0)
	beq.b	L24562
	cmpi.b	#$20,(a0)
	bne.b	L24506
	bsr.b	L24570
L24506
	move.b	#$3E,d0
	clr.l	d2
	lea	L277F4.l,a1
	move.b	(a0),d1
L24514
	cmp.b	(a1),d1
	beq.b	L24532
	addq.l	$1,a1
	addq.l	$1,d2
	subq.b	$1,d0
	bne.b	L24514
	bsr.b	L24570
L24522
	move.b	#$7,L277F0.l
	addq.l	$1,L277EC.l
	rts
L24532
	lsl.l	#$2,d2
	lea	FontPtrTable.l,a0
	adda.l	d2,a0
	move.l	(a0),a0
	move.l	#$7,d0
	lea	L6567E.l,a1
L2454A
	move.b	(a0),(a1)
	clr.b	$1(a1)
	adda.l	#$1E,a0
	adda.l	#$32,a1
	subq.b	$1,d0
	bne.b	L2454A
	bra.b	L24522
L24562
	addq.w	$1,EffectIndex.l
	addq.l	$1,L277EC.l
	bra.b	L244F2
L24570
	lea	L6567E.l,a0
	move.b	#$7,d0
L2457A
	clr.w	(a0)
	adda.l	#$32,a0
	subq.b	$1,d0
	bne.b	L2457A
	rts
L24588
	bsr.w	WaitBlitter
	move.l	#L65650,BLTAPTH.l
	move.l	#L6564E,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#-$6100000,BLTCON0.l
	move.w	#$1D9,BLTSIZE.l
	rts
L245BE
	move.l	#L65650,d0
	lea	L5189E.l,a0
	move.w	d0,$6(a0)
	swap	d0
	move.w	d0,$2(a0)
	rts
L245D6
	tst.w	L286EA.l
	beq.w	L2466C
L245E0
	move.l	L286E6.l,a0
	cmpi.b	#$40,(a0)
	beq.w	L246E4
	cmpi.b	#$20,(a0)
	beq.b	L2460E
	move.b	#$3E,d0
	lea	L277F4.l,a1
	move.b	(a0),d1
	clr.l	d2
L24602
	cmp.b	(a1),d1
	beq.b	L24632
	addq.l	$1,a1
	addq.l	$1,d2
	subq.b	$1,d0
	bne.b	L24602
L2460E
	addq.b	$1,L286EA.l
	cmpi.b	#$28,L286EA.l
	bne.b	L24624
	clr.b	L286EA.l
L24624
	addq.l	$1,L286E6.l
	clr.b	L286EB.l
	rts
L24632
	move.l	L249d0.l,a0
	adda.l	#$26E8,a0
	clr.l	d3
	move.b	L286EA.l,d3
	adda.l	d3,a0
	move.b	#$7,d0
	lsl.l	#$2,d2
	lea	FontPtrTable.l,a3
	adda.l	d2,a3
	move.l	(a3),a3
L24658
	move.b	(a3),(a0)
	adda.l	#$1E,a3
	adda.l	#$28,a0
	subq.b	$1,d0
	bne.b	L24658
	bra.b	L2460E
L2466C
	bsr.w	WaitBlitter
	move.l	L249d0.l,d0
	addi.l	#$140,d0
	move.l	d0,BLTAPTH.l
	move.l	L249d0.l,BLTDPTH.l
	move.l	#$0,BLTAMOD.l
	move.l	#$9F00000,BLTCON0.l
	move.w	#$3E14,BLTSIZE.l
	bsr.w	WaitBlitter
	move.l	L249d0.l,d0
	addi.l	#$26E8,d0
	move.l	d0,BLTDPTH.l
	move.w	#$0,BLTDMOD.l
	move.l	#$1000000,BLTCON0.l
	move.w	#$214,BLTSIZE.l
	move.b	#$1,L286EB.l
	bra.w	L245E0
L246E4
	move.l	#ScrolltextCredits,L286E6.l
	bra.w	L245E0
L246F2
	tst.b	L249FF.l
	beq.b	L24702
	subq.b	$1,L249FF.l
	rts
L24702
	move.b	#$20,d6
	lea	L51680.l,a0
	move.l	L24a04.l,a1
ColorFade
	bsr.b	L24728
	adda.l	#$4,a0
	subq.b	$1,d6
	bne.b	ColorFade
	move.b	#$1,L249FF.l
	rts
L24728
	move.w	$2(a0),d0
	move.w	(a1)+,d3
	cmp.w	d0,d3
	beq.b	L2476C
	move.w	d0,d1
	move.w	d0,d2
	move.w	d3,d4
	move.w	d3,d5
	andi.w	#$F,d0
	andi.w	#$F0,d1
	andi.w	#$F00,d2
	andi.w	#$F,d3
	andi.w	#$F0,d4
	andi.w	#$F00,d5
	cmp.w	d3,d0
	blt.b	L2476E
	bgt.b	L24774
L24758
	cmp.w	d4,d1
	blt.b	L2477A
	bgt.b	L24780
L2475E
	cmp.w	d5,d2
	blt.b	L24786
	bgt.b	L2478C
L24764
	or.w	d2,d0
	or.w	d1,d0
	move.w	d0,$2(a0)
L2476C
	rts
L2476E
	addi.w	#$1,d0
	bra.b	L24758
L24774
	subi.w	#$1,d0
	bra.b	L24758
L2477A
	addi.w	#$10,d1
	bra.b	L2475E
L24780
	subi.w	#$10,d1
	bra.b	L2475E
L24786
	addi.w	#$100,d2
	bra.b	L24764
L2478C
	subi.w	#$100,d2
	bra.b	L24764
L24792
	cmpi.w	#$A,FadeCounter.l
	beq.b	L247AE
	cmpi.w	#$64,FadeCounter.l
	beq.b	L247BA
L247A6
	addq.w	$1,FadeCounter.l
	rts
L247AE
	move.l	#L24a4A,L24a04.l
	bra.b	L247a6
L247BA
	move.l	#L24a0A,L24a04.l
	bra.b	L247a6
L247C6
	tst.b	L249FB.l
	beq.b	L247d6
	subq.b	$1,L249FB.l
	rts
L247D6
	move.l	L24a00.l,a0
	cmpi.b	#$40,(a0)
	beq.w	L24882
	cmpi.b	#-$1,(a0)
	beq.w	L2486C
	move.b	#$3E,d0
	move.b	(a0),d1
	lea	L277F4.l,a0
	clr.l	d2
L247FA
	cmp.b	(a0),d1
	beq.b	L24816
	addq.l	$1,d2
	addq.l	$1,a0
	subq.b	$1,d0
	bne.b	L247FA
	bsr.b	L2484A
L24808
	addq.b	$1,L249FD.l
	addq.l	$1,L24a00.l
	rts
L24816
	lea	FontPtrTable.l,a0
	lsl.l	#$2,d2
	adda.l	d2,a0
	clr.l	d2
	move.b	L249FD.l,d2
	lea	L657AC.l,a1
	adda.l	d2,a1
	move.b	#$7,d3
	move.l	(a0),a0
L24836
	move.b	(a0),(a1)
	adda.l	#$1E,a0
	adda.l	#$28,a1
	subq.b	$1,d3
	bne.b	L24836
	bra.b	L24808
L2484A
	clr.l	d2
	move.b	L249FD.l,d2
	lea	L657AC.l,a0
	adda.l	d2,a0
	move.b	#$7,d3
L2485E
	clr.b	(a0)
	adda.l	#$28,a0
	subq.b	$1,d3
	bne.b	L2485E
	rts
L2486C
	clr.b	L249FD.l
	move.b	#$4B,L249FB.l
	addq.l	$1,L24a00.l
	rts
L24882
	move.b	#$1,L249F9.l
	rts
; ============================================================
; Variables
; ============================================================
L248DE
	ds.b	124,0
L2495A
	ds.b	16,0
	dc.b	$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
L24976
	ds.b	16,0
	dc.b	$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02
L24992
	ds.b	16,0
	dc.b	$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04
L249AE
	ds.b	16,0
	dc.b	$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08
SavedIrqVec
	ds.b	4,0
SavedIntena
	ds.b	2,0
L249D0
	ds.b	6,0
L249D6
	dc.b	$00,$02,$49,$DC
L249DA
	dc.b	$01
L249DB
	dc.b	$1F
L249DC
	dc.b	$1B,$1B,$1B,$1D,$1D,$1F,$1F,$21,$23,$25,$25,$27,$27,$29,$29,$29
	dc.b	$27,$27,$25,$25,$23,$21,$1F,$1F,$1D,$1D,$FF
FlagPhase3Done
	ds.b	1,0
FlagPhase4Done
	ds.b	1,0
L249F9
	ds.b	1,0
FlagPhase2Done
	ds.b	1,0
L249FB
	ds.b	1,0
L249FC
	ds.b	1,0
L249FD
	ds.b	1,0
FlagPhase1Done
	ds.b	1,0
L249FF
	ds.b	1,0
L24A00
	dc.b	$00,$02,$8F,$0E
L24A04
	dc.b	$00,$02,$4A,$0A
FadeCounter
	ds.b	2,0
L24A0A
	ds.b	64,0
L24A4A
	dc.b	$00,$00,$0F,$CA,$0B,$AB,$01,$03,$01,$5A,$00,$36,$01,$04,$00,$49
	dc.b	$06,$56,$0F,$CF,$0E,$BE,$0D,$AD,$0C,$9C,$0B,$8B,$0A,$7A,$09,$69
	dc.b	$08,$58,$07,$47,$06,$26,$05,$25,$0D,$BF,$0C,$AF,$0B,$9E,$0A,$8D
	dc.b	$09,$7C,$08,$6B,$07,$5B,$06,$4A,$05,$38,$04,$27,$03,$16,$02,$05

; ============================================================
; EffectTable
; ============================================================
EffectTable
	dc.l	L22D48
	dc.l	L227D0
	dc.l	L22FB0
	dc.l	L227D6
	dc.l	L22814
	dc.l	L22852
	dc.l	L22890
	dc.l	L228CE
	dc.l	L23164
	dc.l	L22D48
	dc.l	L22904
	dc.l	L22936
	dc.l	L22968
	dc.l	L22D48
	dc.l	L2299E
	dc.l	L229B4
	dc.l	L22D48
	dc.l	L229D2
	dc.l	L229FE
	dc.l	L22A24
	dc.l	L22A4A
	dc.l	L22A70
	dc.l	L22D48
	dc.l	L22A96
	dc.l	L22ABC
	dc.l	L22ADE
	dc.l	L22AFC
	dc.l	L22B12
	dc.l	L22D48
	dc.l	L22B28
	dc.l	L22B66
	dc.l	L22D48
	dc.l	L22B9C
	dc.l	L22D48
	dc.l	L22BD2
	dc.l	L22D48
	dc.l	L22C08
	dc.l	L22D48
	dc.l	L22C36
	dc.l	L22C62
	dc.l	L22C8E
	dc.l	L22CBA
	dc.l	L22CE6
	dc.l	L22D04
	dc.l	L22D48
	dc.l	L22D22
	dc.l	$00000000

; ============================================================
; EffectIndex
; ============================================================
EffectIndex
	dc.w	$0000

; ============================================================
; SineTable
; ============================================================
SineTable
	dc.b	$1E,$1F,$1F,$20,$21,$22,$22,$23,$24,$25,$25,$26,$27,$27,$28,$29
	dc.b	$29,$2A,$2B,$2B,$2C,$2D,$2D,$2E,$2F,$2F,$30,$30,$31,$32,$32,$33
	dc.b	$33,$34,$34,$35,$35,$36,$36,$37,$37,$37,$38,$38,$38,$39,$39,$39
	dc.b	$3A,$3A,$3A,$3A,$3B,$3B,$3B,$3B,$3B,$3C,$3C,$3C,$3C,$3C,$3C,$3C
	dc.b	$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3B,$3B,$3B,$3B,$3B,$3A,$3A,$3A
	dc.b	$3A,$39,$39,$39,$38,$38,$38,$37,$37,$37,$36,$36,$35,$35,$34,$34
	dc.b	$33,$33,$32,$32,$31,$30,$30,$2F,$2F,$2E,$2D,$2D,$2C,$2B,$2B,$2A
	dc.b	$29,$29,$28,$27,$27,$26,$25,$25,$24,$23,$22,$22,$21,$20,$1F,$1F
	dc.b	$1E,$1D,$1D,$1C,$1B,$1A,$1A,$19,$18,$17,$17,$16,$15,$15,$14,$13
	dc.b	$13,$12,$11,$11,$10,$0F,$0F,$0E,$0D,$0D,$0C,$0C,$0B,$0A,$0A,$09
	dc.b	$09,$08,$08,$07,$07,$06,$06,$05,$05,$05,$04,$04,$04,$03,$03,$03
	dc.b	$02,$02,$02,$02,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00
	dc.b	$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$02,$02,$02
	dc.b	$02,$03,$03,$03,$04,$04,$04,$05,$05,$05,$06,$06,$07,$07,$08,$08
	dc.b	$09,$09,$0A,$0A,$0B,$0C,$0C,$0D,$0D,$0E,$0F,$0F,$10,$11,$11,$12
	dc.b	$13,$13,$14,$15,$15,$16,$17,$17,$18,$19,$1A,$1A,$1B,$1C,$1D,$1D

; ============================================================
; ScrollData
; ============================================================
L24C48
	dc.b	$F9,$F0,$00,$00
L24C4C
	dc.b	$00,$00
L24C4E
	dc.b	$1F
L24C4F
	dc.b	$00
L24C50
	dc.b	$00,$02,$4D,$80
L24C54
	dc.b	$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6E,$6F,$70
	dc.b	$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A,$E6,$F8,$E5,$3F,$30,$31
	dc.b	$32,$33,$34,$35,$36,$37,$38,$39,$21,$2E,$2C,$27,$22,$24,$23,$3A
	dc.b	$3B,$2F,$28,$29,$2D,$2B,$3D,$56,$57,$58,$59,$5A
L24C90
	dc.l	CopperGradientData+$4CCE
	dc.l	CopperGradientData+$4CD2
	dc.l	CopperGradientData+$4CD6
	dc.l	CopperGradientData+$4CDA
	dc.l	CopperGradientData+$4CDE
	dc.l	CopperGradientData+$4CE2
	dc.l	CopperGradientData+$4CE6
	dc.l	CopperGradientData+$4CEA
	dc.l	CopperGradientData+$4CEE
	dc.l	CopperGradientData+$4CF2
	dc.l	CopperGradientData+$530E
	dc.l	CopperGradientData+$5312
	dc.l	CopperGradientData+$5316
	dc.l	CopperGradientData+$531A
	dc.l	CopperGradientData+$531E
	dc.l	CopperGradientData+$5322
	dc.l	CopperGradientData+$5326
	dc.l	CopperGradientData+$532A
	dc.l	CopperGradientData+$532E
	dc.l	CopperGradientData+$5332
	dc.l	CopperGradientData+$594E
	dc.l	CopperGradientData+$5952
	dc.l	CopperGradientData+$5956
	dc.l	CopperGradientData+$595A
	dc.l	CopperGradientData+$595E
	dc.l	CopperGradientData+$5962
	dc.l	CopperGradientData+$5966
	dc.l	CopperGradientData+$596A
	dc.l	CopperGradientData+$596E
	dc.l	CopperGradientData+$5972
	dc.l	CopperGradientData+$5F8E
	dc.l	CopperGradientData+$5F92
	dc.l	CopperGradientData+$5F96
	dc.l	CopperGradientData+$5F9A
	dc.l	CopperGradientData+$5F9E
	dc.l	CopperGradientData+$5FA2
	dc.l	CopperGradientData+$5FA6
	dc.l	CopperGradientData+$5FAA
	dc.l	CopperGradientData+$5FAE
	dc.l	CopperGradientData+$5FB2
	dc.l	CopperGradientData+$65CE
	dc.l	CopperGradientData+$65D2
	dc.l	CopperGradientData+$65D6
	dc.l	CopperGradientData+$65DA
	dc.l	CopperGradientData+$65DE
	dc.l	CopperGradientData+$65E2
	dc.l	CopperGradientData+$65E6
	dc.l	CopperGradientData+$65EA
	dc.l	CopperGradientData+$65EE
	dc.l	CopperGradientData+$65F2
	dc.l	CopperGradientData+$6C0E
	dc.l	CopperGradientData+$6C12
	dc.l	CopperGradientData+$6C16
	dc.l	CopperGradientData+$6C1A
	dc.l	CopperGradientData+$6C1E
	dc.l	CopperGradientData+$6C22
	dc.l	CopperGradientData+$6C26
	dc.l	CopperGradientData+$6C2A
	dc.l	CopperGradientData+$6C2E
	dc.l	CopperGradientData+$6C32
; ============================================================
; ScrolltextMain
; ============================================================
ScrolltextMain
	dc.b	'2B  VWXYZ   welcomes you to a journey into the world of copp'
	dc.b	'er.          Cwe are'
	dc.b	$0A
	dc.b	'proud to present copperschock. this is our contribution to t'
	dc.b	'he democompetition'
	dc.b	$0A
	dc.b	'at the theatre/network x-mas party in lillestr'
	dc.b	$F8
	dc.b	'm.           Di guess you',"'",'ve'
	dc.b	$0A
	dc.b	'never heard about amonia before, so let us give you some fac'
	dc.b	'ts about this'
	dc.b	$0A
	dc.b	'new group:   '
	dc.b	$0A
	dc.b	'we have 15 members and we are all located in norway. amonia '
	dc.b	'is a fusion'
	dc.b	$0A
	dc.b	'between lynxor and edge. edge needed coders and they contact'
	dc.b	'ed lynxor and'
	dc.b	$0A
	dc.b	'asked about this idea. lynxor thought about it and they were'
	dc.b	' positive to our'
	dc.b	$0A
	dc.b	'suggestion. we met and formed          VWXYZ          we hop'
	dc.b	'e to'
	dc.b	$0A
	dc.b	'release many good productions in the future. well, i (buzax '
	dc.b	'if you haven',"'",'t'
	dc.b	$0A
	dc.b	'noticed already) (hmm,but how could you?) think i better giv'
	dc.b	'e you the'
	dc.b	$0A
	dc.b	'contact addresses before we can go any further. contact us f'
	dc.b	'or the latest:'
	dc.b	$0A
	dc.b	'(use right mouse button to freeze text)C      buzax     sand'
	dc.b	'brekkeveien 63a'
	dc.b	$0A
	dc.b	'      n-5050 nesttun      norway     or     ghost      fried'
	dc.b	'a fasmersvei 38'
	dc.b	$0A
	dc.b	'      n-5071 loddefjord      norway      or     girton      '
	dc.b	'frieda fasmersvei 29'
	dc.b	$0A
	dc.b	'      n-5071 loddefjord      norway      or     never mind  '
	dc.b	'    kattatveit 78'
	dc.b	$0A
	dc.b	'      n-5400 stord      norway           Dpheew, that was th'
	dc.b	'e last one.          '
	dc.b	$0A
	dc.b	'Cif you are waiting for a bunch of greetings then i can tell'
	dc.b	' you that they'
	dc.b	$0A
	dc.b	'ain',"'",'t coming yet. be patient!!! let us have a small theatre/'
	dc.b	'network'
	dc.b	$0A
	dc.b	'party-report.          D'
	dc.b	$0A
	dc.b	'the party is in lillestr'
	dc.b	$F8
	dc.b	'm (which of course is in norway) in a quite'
	dc.b	$0A
	dc.b	'big hall called "tandberghallen". there are about 300 people'
	dc.b	' present here.'
	dc.b	$0A
	dc.b	'groups like cryptoburners, fraxion, pure metal coders, wizzc'
	dc.b	'at, motion,'
	dc.b	$0A
	dc.b	'illusion, crusaders, cinefex design, vision, anarchy, pyrox '
	dc.b	'(what!!?) and of course ourselves and'
	dc.b	$0A
	dc.b	'many more!!!! this party was supposed to be a 64 and amiga p'
	dc.b	'arty, but i'
	dc.b	$0A
	dc.b	'have fortunately only seen 4 or 5 of these ugly (that is my '
	dc.b	'opinion!) 64'
	dc.b	$0A
	dc.b	'machines. this party is also supposed to be 100 percent lega'
	dc.b	'l, but........'
	dc.b	$0A
	dc.b	'there has of course not been any competitions yet, but a kic'
	dc.b	'koff contest is'
	dc.b	$0A
	dc.b	'about to start in a few minutes. i must stop here because ou'
	dc.b	'r kickoff'
	dc.b	$0A
	dc.b	'maniac, bozo, is going to compete. we must all be there to h'
	dc.b	'elp him to'
	dc.b	$0A
	dc.b	'victory, and we must of course have some practise rounds wit'
	dc.b	'h him first.'
	dc.b	$0A
	dc.b	'well, buzax is signing off. here we go with the greetings li'
	dc.b	'st in a'
	dc.b	$0A
	dc.b	'absolute sick order: the undertakers  --  t.i.a  --  delicio'
	dc.b	'us dreams  --'
	dc.b	$0A
	dc.b	'profex  --  cave  --  cavemen  --  troon  --  r. von v.  --'
	dc.b	$0A
	dc.b	'  z-dream/alpha flight  --  neon  --  bastards  --  megaligh'
	dc.b	't  --'
	dc.b	$0A
	dc.b	'  resolution 101  --  orion  --  system 5  --  pyrox  --  do'
	dc.b	's drivers  --'
	dc.b	$0A
	dc.b	'  cryptoburners  --  wizzcat  --  free mem inc.  --  digifre'
	dc.b	'ak  --  jmj  --'
	dc.b	$0A
	dc.b	'  merlin  --  dr. kamikaze  --  bopski  --  micro pal  --  e'
	dc.b	'cstasy  --'
	dc.b	$0A
	dc.b	'  wiper  --  p.o.w  --  angel of death  --  b.c.y  --  campe'
	dc.b	'r         '
	dc.b	$0A
	dc.b	'Well, buzax is back with the speed as a fart!!! the rest of '
	dc.b	'amonia begged'
	dc.b	$0A
	dc.b	'me to write more, and since i',"'",'m such a nice fella i prommise'
	dc.b	'd to write lots'
	dc.b	$0A
	dc.b	'of scrolly. i will start this marathon-scrolly with a nice j'
	dc.b	'oke to get us'
	dc.b	$0A
	dc.b	'all in the right mood: (i don',"'",'t know how it is going to be i'
	dc.b	'n english)'
	dc.b	$0A
	dc.b	'kari-kari was walking in the bush. then some mean and ugly m'
	dc.b	'en came and'
	dc.b	$0A
	dc.b	'took her clothes. but kari-kari only laughed, coz she knew t'
	dc.b	'hat her clothes '
	dc.b	$0A
	dc.b	'wouldn',"'",'t fit them at all!!! funny eyyhhh???? don',"'",'t you think'
	dc.b	' so??? anyway,'
	dc.b	$0A
	dc.b	'try it again after some bottles of beer!! (or in bozo',"'",'s case'
	dc.b	', after a round'
	dc.b	$0A
	dc.b	'of thrash metal) well, i must tell you that i',"'",'m out of inspi'
	dc.b	'ration (i'
	dc.b	$0A
	dc.b	'haven',"'",'t slept much lately) so before i stopp i would like to'
	dc.b	' send some'
	dc.b	$0A
	dc.b	'personal hellos to some good friends: deathstrike and elwood'
	dc.b	'/neon, sultan/'
	dc.b	$0A
	dc.b	'delicious dreams, r. von v and all others!!! contact me for '
	dc.b	'the latest'
	dc.b	$0A
	dc.b	'stuff and for friendship!!! i hand the keyboard over to    g'
	dc.b	'irton....          '
	dc.b	$0A
	dc.b	'yeah, man! i am back (back?) with some news. i just discover'
	dc.b	'ed a new (for'
	dc.b	$0A
	dc.b	'me it is) virus. it',"'",'s called the cccp virus. i have just dis'
	dc.b	'assembled it'
	dc.b	$0A
	dc.b	'with resource v4, and i will try to find out about it later.'
	dc.b	' right now the'
	dc.b	$0A
	dc.b	'party-holders are having a kick-off 2 football competition. '
	dc.b	'i am not a'
	dc.b	$0A
	dc.b	'contestant, because i haven',"'",'t played kick off 2. games are n'
	dc.b	'ot my strong'
	dc.b	$0A
	dc.b	'side. rubberduck and i just got a cokecan digitized. i hear '
	dc.b	'excitement from'
	dc.b	$0A
	dc.b	'the arena of the kick-off competition. well, maybe that isn',"'",''
	dc.b	't so very'
	dc.b	$0A
	dc.b	'strange, cause there is a money-price for the winner. bozo i'
	dc.b	's now about to'
	dc.b	$0A
	dc.b	'play. he is going to play at 23.00, and the time is now 22.5'
	dc.b	'8. i hope he'
	dc.b	$0A
	dc.b	'wins the whole competition. (he is the only one from amonia '
	dc.b	'competing.)'
	dc.b	$0A
	dc.b	'aaaaaarrrrggggghhhhhhh!!!!!!!!!!!!!!!!!!!!!!!   i   h  a  t '
	dc.b	' e   this'
	dc.b	$0A
	dc.b	'norwegian keymap.....  bozo is now playing against dark walk'
	dc.b	'er.'
	dc.b	$0A
	dc.b	'somebody just turned on some really loud music. i think it',"'",'s'
	dc.b	' something'
	dc.b	$0A
	dc.b	'about ',"'",'thunder',"'",' or something. well, i am out of inspiration '
	dc.b	'just now, but i'
	dc.b	$0A
	dc.b	'will come back later... signing off for now: girton/amn...  '
	dc.b	' i wonder who'
	dc.b	$0A
	dc.b	'the next one coming up is..  well i',"'",'ll better watch bozo pla'
	dc.b	'ying kick off'
	dc.b	$0A
	dc.b	'.. see ya... i just got to know that bozo is leading with tw'
	dc.b	'o goals, but'
	dc.b	$0A
	dc.b	'they',"'",'re only quarter-time.. well i guess i have to stop now '
	dc.b	'because i'
	dc.b	$0A
	dc.b	'have already signed off this text...     well, there he went'
	dc.b	', and now it is'
	dc.b	$0A
	dc.b	'me, ghost who are writing. just now bozo won his match 4-0!!'
	dc.b	'!!! a very '
	dc.b	$0A
	dc.b	'convincing victory, if you ask me!!! in the next match our f'
	dc.b	'ootball-hero'
	dc.b	$0A
	dc.b	'is going to play against paal g. (who the heck is he????) an'
	dc.b	'y way this guy '
	dc.b	$0A
	dc.b	'won only 3-1 over andre johansen! and now i will tell you a '
	dc.b	'joke: -gee,'
	dc.b	$0A
	dc.b	'i just love atari-owners! -i just do not know how long they '
	dc.b	'are supposed '
	dc.b	$0A
	dc.b	'to boil!! okey, okey! it wasn',"'",'t that funny! i feel like some'
	dc.b	' tropic-juice!'
	dc.b	$0A
	dc.b	'i get so thirsty when i',"'",'m writing scroll-texts! i think i wi'
	dc.b	'll give the'
	dc.b	$0A
	dc.b	'keyboard to someone else! but who??'
	dc.b	$0A
	dc.b	'ho ho ha ha the vulture is back let',"'",'s see if he',"'",'s got someth'
	dc.b	'ing for ya.'
	dc.b	$0A
	dc.b	'ok , bozo is about to play his second round now so i',"'",'ll leav'
	dc.b	'e you now.'
	dc.b	$0A
	dc.b	'hello, it',"'",'s me girton again. i just want to say something ab'
	dc.b	'out the new'
	dc.b	$0A
	dc.b	'demo cryptoburners are going to release soon. it',"'",'s with real'
	dc.b	' 3d'
	dc.b	$0A
	dc.b	'vector-graphics, and you have to use those "glasses" you kno'
	dc.b	'w with one'
	dc.b	$0A
	dc.b	'green and one red eye! i have tried it and i must say that i'
	dc.b	' think it is a'
	dc.b	$0A
	dc.b	'cool idea. with tec',"'",'s coding it is well succeded. well i',"'",'ll '
	dc.b	'better say'
	dc.b	$0A
	dc.b	'goodbye now, but i may be back....   bozo is right now playi'
	dc.b	'ng against'
	dc.b	$0A
	dc.b	'"paal g" (???)           ok, now girton has left the keyboar'
	dc.b	'd, and the author'
	dc.b	$0A
	dc.b	'of the following text is the coder of this demo, rubberduck.'
	dc.b	' (yeah! that',"'",'s'
	dc.b	$0A
	dc.b	'me!)   i have not controlled the text displayed before, beca'
	dc.b	'use i',"'",'ve been'
	dc.b	$0A
	dc.b	'busy reading anarchy',"'",'s "stolen data issue #5".   aargh, i',"'",'m '
	dc.b	'so tired! in'
	dc.b	$0A
	dc.b	'the previous two days, i',"'",'ve only slept 4 and a half hour. i '
	dc.b	'gave up coding'
	dc.b	$0A
	dc.b	'about two hours ago. (i was not able to find the bugs in my '
	dc.b	'copperlist! now'
	dc.b	$0A
	dc.b	'the rest of the present guys in amonia came here to tell me '
	dc.b	'that bozo lost'
	dc.b	$0A
	dc.b	'4-5 on penalty in kickoff 2.  now i',"'",'m so tired, i can hardly'
	dc.b	' spell proper'
	dc.b	$0A
	dc.b	'endglish, so i will hand the keyboard over to vulture... bye'
	dc.b	'!          '
	dc.b	$0A
	dc.b	'hodidei this is vulture schribbling this scrolly as we go al'
	dc.b	'ong.'
	dc.b	$0A
	dc.b	'what shall i write, all my predecessors have told a joke so '
	dc.b	'why not me too.'
	dc.b	$0A
	dc.b	'once there was a parrot who llllooovvveeeddd to fuck. it was'
	dc.b	' always fucking '
	dc.b	$0A
	dc.b	'the farmers hen. one day the farmer was so tired of his cons'
	dc.b	'tant screwing'
	dc.b	$0A
	dc.b	'so he decided to warn the parrot. he said:if you fuck as muc'
	dc.b	'h one more hen'
	dc.b	$0A
	dc.b	'i',"'",'ll fucking kill ya. the very next day he saw the parrot sc'
	dc.b	'rewing away.'
	dc.b	$0A
	dc.b	'he went totally red, grabbed the parrot and took him out in '
	dc.b	'the desert were'
	dc.b	$0A
	dc.b	'he nailed him to a tree. a couple of days later the farmer d'
	dc.b	'ecided to go'
	dc.b	$0A
	dc.b	'out in the desert to see the rotting corpse of his parrot.'
	dc.b	$0A
	dc.b	'when he was closing in on the tree he saw vultures above the'
	dc.b	' tree and his'
	dc.b	$0A
	dc.b	'parrot was looking up on them. the farmer said:what the hell'
	dc.b	' are you still'
	dc.b	$0A
	dc.b	'alive????? the parrot answered :shut up, cunts in the air.'
	dc.b	$0A
	dc.b	'the worst about this joke is that it isn',"'",'t funny at all,but '
	dc.b	'it was the only'
	dc.b	$0A
	dc.b	'one i could remember so i included it.'
	dc.b	$0A
	dc.b	'signing off and leaving the keyboard to bozo...            '
	dc.b	$0A
	dc.b	'this is bozo writing. i',"'",'ve just been defeated in kickoff, so'
	dc.b	' i don',"'",'t think'
	dc.b	$0A
	dc.b	'it is worth going on living. i will now commit suicide by sq'
	dc.b	'ueezing my'
	dc.b	$0A
	dc.b	'joystick down my throat. bleaaaaaaarghhhhh.......           '
	dc.b	' '
	dc.b	$0A
	dc.b	'hmm.... it seem that bozo is gone forever. by the way, this '
	dc.b	'is kado.'
	dc.b	$0A
	dc.b	'everyone have written their text, some good jokes, some repo'
	dc.b	'rt about the'
	dc.b	$0A
	dc.b	'party. and now i don',"'",'t have much to write, but luckly enough'
	dc.b	' the kick-off 2'
	dc.b	$0A
	dc.b	'competition final is going to begin in a couple of minuts. s'
	dc.b	'o, please be'
	dc.b	$0A
	dc.b	'patient and give me a little more time, and i will tell you '
	dc.b	'who is the'
	dc.b	$0A
	dc.b	'kick-off 2 championmaster. aohh, the match just began.....  '
	dc.b	'          '
	dc.b	$0A
	dc.b	'well, 20 minuts have passed and the match is finished. the w'
	dc.b	'inner is major'
	dc.b	$0A
	dc.b	'asshole, he beat ratletor with 6-5. before i finish this scr'
	dc.b	'olltext, i gone'
	dc.b	$0A
	dc.b	'to tell you some jokes (i hope you still have humor for more'
	dc.b	' jokes, but don',"'",'t'
	dc.b	$0A
	dc.b	'worry i',"'",'ll tell those jokes in norwegian, if you don',"'",'t mind)'
	dc.b	'.   '
	dc.b	$0A
	dc.b	'-"mamma, mamma! jeg vil ikke ha hamburger!", -"ti stille og '
	dc.b	'putt h'
	dc.b	$E5
	dc.b	'nden nedi'
	dc.b	$0A
	dc.b	'kj'
	dc.b	$F8
	dc.b	'ttkvernen!!"....     "jeg liker bedre atari-eiere enn en l'
	dc.b	$F8
	dc.b	'k, fordi jeg'
	dc.b	$0A
	dc.b	'griner ikke n'
	dc.b	$E5
	dc.b	'r jeg skj'
	dc.b	$E6
	dc.b	'rer i atari-eieren...."      now, at last... an'
	dc.b	$0A
	dc.b	'end joke from girton . well, here he goes: (girton is now pr'
	dc.b	'esent at the'
	dc.b	$0A
	dc.b	'keyboard... well, the joke.. hmm...      on second thought..'
	dc.b	'.  i think i',"'",'ll'
	dc.b	$0A
	dc.b	'drop it. it is so boring....   this text is soon approaching'
	dc.b	' approximately'
	dc.b	$0A
	dc.b	'9400 bytes, but i think that is too small for a text to be. '
	dc.b	'i mean this is'
	dc.b	$0A
	dc.b	'our first demo as amonia. see the joindemo for further infor'
	dc.b	'mation. i think'
	dc.b	$0A
	dc.b	'i',"'",'ll write this text, until it reaches the size of 10240 byt'
	dc.b	'es (10kbytes)'
	dc.b	$0A
	dc.b	'Well, it looks like buzax wants to use the machine, so i',"'",'ll '
	dc.b	'move to my'
	dc.b	$0A
	dc.b	'own... hang on.......moving...      aaaaahh!!! i have moved '
	dc.b	'and i am ready'
	dc.b	$0A
	dc.b	'for action-writing again. Well the size is now 9685 bytes, a'
	dc.b	'nd i am'
	dc.b	$0A
	dc.b	'beginning to run out of ideas...  buzax is now playing a gam'
	dc.b	'e called ',"'",'bang',"'",''
	dc.b	$0A
	dc.b	'it seems quite strange to me, but that is probably because i'
	dc.b	' haven',"'",'t tried'
	dc.b	$0A
	dc.b	'it yet.. well the size is now 9887 bytes, so i have a few by'
	dc.b	'tes left to'
	dc.b	$0A
	dc.b	'fill...instead of talking about bytes used (approx.9980) i c'
	dc.b	'an talk about'
	dc.b	$0A
	dc.b	'the music-videos we are watching here at the wall. right now'
	dc.b	' they show a'
	dc.b	$0A
	dc.b	'psychotic musicvideo with a baaad soundtrack. (you know mtv '
	dc.b	'and their'
	dc.b	$0A
	dc.b	'boooring musicvideoes.) well, anyway. i am so angry because '
	dc.b	'we didn',"'",'t bring'
	dc.b	$0A
	dc.b	'any ghettoblasters with us, it',"'",'s so booring to sit here with'
	dc.b	' the ear'
	dc.b	$0A
	dc.b	'squeezed into the 1w speaker in our monitors. especially whe'
	dc.b	'n we are'
	dc.b	$0A
	dc.b	'sampling and replaying it. well, this text has now reached i'
	dc.b	't',"'",'s end, and i'
	dc.b	$0A
	dc.b	'am signing off now...... restarting text...restarting text..'
	dc.b	'.restarting text...'
	dc.b	$0A
	dc.b	'restarting text...restarting text...restarting text...restar'
	dc.b	'ting text...'
	dc.b	$0A
	dc.b	'restarting text...restarting text...restarting text...restar'
	dc.b	'ting text...'
	dc.b	$0A
	dc.b	'restarting text...restarting text...restarting text...restar'
	dc.b	'ting text...'
	dc.b	$0A
	dc.b	'restarting text...restarting text...restarting text...    it'
	dc.b	'',"'",'s coming'
	dc.b	$00
	dc.b	'@'
	dc.b	$00,$00,$02
	dc.b	'y*'
	ds.b	4,0
L277F4
	dc.b	'^^abcdefghijklmnopqrstuvwxyz'
	dc.b	$E6,$F8,$E5
	dc.b	'/0123456789?!#.,*+-',"'",'$%()[]<>:;='

; ============================================================
; FontPtrTable
; ============================================================
FontPtrTable
	dc.l	FontData
	dc.l	FontData
	dc.l	FontData
	dc.l	FontData+$1
	dc.l	FontData+$2
	dc.l	FontData+$3
	dc.l	FontData+$4
	dc.l	FontData+$5
	dc.l	FontData+$6
	dc.l	FontData+$7
	dc.l	FontData+$8
	dc.l	FontData+$9
	dc.l	FontData+$A
	dc.l	FontData+$B
	dc.l	FontData+$C
	dc.l	FontData+$D
	dc.l	FontData+$E
	dc.l	FontData+$F
	dc.l	FontData+$10
	dc.l	FontData+$11
	dc.l	FontData+$12
	dc.l	FontData+$13
	dc.l	FontData+$14
	dc.l	FontData+$15
	dc.l	FontData+$16
	dc.l	FontData+$17
	dc.l	FontData+$18
	dc.l	FontData+$19
	dc.l	FontData+$1A
	dc.l	FontData+$1B
	dc.l	FontData+$1C
	dc.l	FontData+$1D
	dc.l	FontData+$D2
	dc.l	FontData+$D3
	dc.l	FontData+$D4
	dc.l	FontData+$D5
	dc.l	FontData+$D6
	dc.l	FontData+$D7
	dc.l	FontData+$D8
	dc.l	FontData+$D9
	dc.l	FontData+$DA
	dc.l	FontData+$DB
	dc.l	FontData+$DC
	dc.l	FontData+$DD
	dc.l	FontData+$DE
	dc.l	FontData+$DF
	dc.l	FontData+$E0
	dc.l	FontData+$E1
	dc.l	FontData+$E2
	dc.l	FontData+$E3
	dc.l	FontData+$E4
	dc.l	FontData+$E5
	dc.l	FontData+$E6
	dc.l	FontData+$E7
	dc.l	FontData+$E8
	dc.l	FontData+$E9
	dc.l	FontData+$EA
	dc.l	FontData+$EB
	dc.l	FontData+$EC
	dc.l	FontData+$ED
	dc.l	FontData+$EE
	dc.l	FontData+$EF

; ============================================================
; ScrolltextSmall
; ============================================================
ScrolltextSmall
	dc.b	'=             welcome to ',"'",'coppershock',"'",'    produced for the'
	dc.b	$0A
	dc.b	'democompetition at the network/theatre demo-conference in li'
	dc.b	'llestr'
	dc.b	$F8
	dc.b	'm 26-29'
	dc.b	$0A
	dc.b	'december 1990.      X this is a routine... (ha!)    and this'
	dc.b	'X is the same'
	dc.b	$0A
	dc.b	'routine, only developed a bit.  (oh, you won',"'",'t say...)    Xt'
	dc.b	'his is a more'
	dc.b	$0A
	dc.b	'advanced version of the same routine.  i',"'",'ll make it wilder. '
	dc.b	'  X    but this'
	dc.b	$0A
	dc.b	'is only vertical sinus. now i will show vertical and horison'
	dc.b	'tal copper'
	dc.b	$0A
	dc.b	'sinus.     Xyeah!    ok, this is just a taste of what will c'
	dc.b	'ome, so fasten'
	dc.b	$0A
	dc.b	'your seatbelts...     X   now what can this be... is it a bi'
	dc.b	'rd? is it a'
	dc.b	$0A
	dc.b	'plane?   nooo!!! it',"'",'s a brand new 4096-color-generator!  you'
	dc.b	', can',"'",'t see the'
	dc.b	$0A
	dc.b	'colors?  now, study it Xclosely... ah, now we',"'",'re getting now'
	dc.b	'here(?)   and'
	dc.b	$0A
	dc.b	'watch thisX...     lovely, ain',"'",'t it?   now another routine. '
	dc.b	'X  what you can'
	dc.b	$0A
	dc.b	'see on the screen now is 31 different shades of grey (includ'
	dc.b	'ing black).'
	dc.b	$0A
	dc.b	'i',"'",'s ofcourse done using 31 different shades of Xred, green a'
	dc.b	'nd blue. this'
	dc.b	$0A
	dc.b	'is a special modus in the agnus. it',"'",'s a little bug in this m'
	dc.b	'odus, so'
	dc.b	$0A
	dc.b	'commodore computers didn',"'",'t publish it in the hardware manual'
	dc.b	'. in this'
	dc.b	$0A
	dc.b	'modus, the computer is able to produce approx. 30000 colors.'
	dc.b	'  enough about'
	dc.b	$0A
	dc.b	'that.   X amazing'
	dc.b	$0A
	dc.b	'effect!!    (audience goes: buuuuuuh!!)   Xdoes sinus help? '
	dc.b	'    i mean,'
	dc.b	$0A
	dc.b	'real sinus?   X     noo! stop crying! X   you',"'",'re spilling te'
	dc.b	'ars on the screen!'
	dc.b	$0A
	dc.b	'X   now look what you',"'",'ve done!!!     gotta clean the screen '
	dc.b	'and show a new'
	dc.b	$0A
	dc.b	'routine.   X  copper-beat-o-metres!!     a bit small...   X '
	dc.b	'  ah, not'
	dc.b	$0A
	dc.b	'anymore!        aber, mit vu-metres, it must be possible to '
	dc.b	'make a'
	dc.b	$0A
	dc.b	'spectrum-analyser...   Xand so it is!     nice routine, but '
	dc.b	'sooo(!) ugly'
	dc.b	$0A
	dc.b	'colors. you see, i was tired of making colortables...  X  aa'
	dc.b	'h! relaxing'
	dc.b	$0A
	dc.b	'effect!  purely included because i wanted to...(?)     X  aa'
	dc.b	'rgh!   don',"'",'t'
	dc.b	$0A
	dc.b	'look to much at this routine, cause there is huge possibilit'
	dc.b	'ies of getting'
	dc.b	$0A
	dc.b	'heart-failure, pneumonia, erection and serious cases of hypn'
	dc.b	'osis!!     X'
	dc.b	$0A
	dc.b	'hm... this is probably the first thing a coder learns to do.'
	dc.b	'.. after a'
	dc.b	$0A
	dc.b	'while they do this, too.X    and after some more time they d'
	dc.b	'o this...X     '
	dc.b	$0A
	dc.b	'   and this...X    but now the border is reached, and there '
	dc.b	'is not much more'
	dc.b	$0A
	dc.b	'to do.       except from this...X      ok, folks, i will now'
	dc.b	' show you'
	dc.b	$0A
	dc.b	'something you',"'",'ve never seen before...  the first real cob-sn'
	dc.b	'ake routine'
	dc.b	$0A
	dc.b	'ever made on the amiga!X   isn',"'",'t this some routine!!   after'
	dc.b	' seeing this, a'
	dc.b	$0A
	dc.b	'hell lot of people will try to doX this better than me (and '
	dc.b	'they will'
	dc.b	$0A
	dc.b	'succeed),X but do allways remember this:   amonia was first!'
	dc.b	'!      and'
	dc.b	$0A
	dc.b	'don',"'",'t you dare forgetting it!X      oooh!!  enjoy it, while '
	dc.b	'i develop some'
	dc.b	$0A
	dc.b	'more routines...                  ok, here i am with a routi'
	dc.b	'ne inspired by'
	dc.b	$0A
	dc.b	'heatseekers intro in the cryptoburners megademo 2X   not dif'
	dc.b	'ficult to do.'
	dc.b	$0A
	dc.b	'(hi to windwalker and bimbex). now i will start the last rou'
	dc.b	'tine in this'
	dc.b	$0A
	dc.b	'demo and the text will be written by some other guys. they w'
	dc.b	'ill present'
	dc.b	$0A
	dc.b	'themselves...                                              X'
	dc.b	'   helolo'
	dc.b	$0A
	dc.b	'this is tough one of pyrox writing.  i just want to give you'
	dc.b	' my address'
	dc.b	$0A
	dc.b	' saelsvei 47c    5071   loddefjord   in case you didn',"'",'t get '
	dc.b	'it all you '
	dc.b	$0A
	dc.b	'will have to look at this great demo all over again! i hope '
	dc.b	'pyrox will be'
	dc.b	$0A
	dc.b	'releasing two sine intros and my first pyrox pack.  only tim'
	dc.b	'e will show.'
	dc.b	$0A
	dc.b	'i send some regards to all members of amoniaS at the party. '
	dc.b	' nice meeting'
	dc.b	$0A
	dc.b	'you!  well i think you are tired of my writing so i will sto'
	dc.b	'p after my'
	dc.b	$0A
	dc.b	'apologise to  rune S nilssenS.   sorry the delay, i will try'
	dc.b	' to be'
	dc.b	$0A
	dc.b	'quicker in the new year!  tough one of pyrox signing off....'
	dc.b	'...bye!...'
	dc.b	$0A
	dc.b	'          @'
	dc.b	$00,$00,$02,$86,$EC,$00,$00

; ============================================================
; ScrolltextCredits
; ============================================================
ScrolltextCredits
	dc.b	'               ***********                             * the'
	dc.b	' end *                             ***********              '
	dc.b	'                                                            '
	dc.b	'                           well, this is the end of the     '
	dc.b	'            ',"'",'coppershock-demo',"'",'                              '
	dc.b	'                        press right mousebutton to exit.    '
	dc.b	'                                          now i will sling o'
	dc.b	'ut some thanks and           helloes to some people...      '
	dc.b	'                                             hello to all me'
	dc.b	'mbers of amonia:          nice to be in the same group      '
	dc.b	'                 as you!                                    '
	dc.b	'                     hello to all people i met at the party '
	dc.b	'                                           thanks to the tou'
	dc.b	'gh one from pyrox:      allways remember: it was i who      '
	dc.b	'found and fixed the bug in this demo...    and by the way, m'
	dc.b	'asterseka rules!                                            '
	dc.b	'                                                     *******'
	dc.b	'********                         * contact us: *            '
	dc.b	'             ***************                                '
	dc.b	'                           buzax                            '
	dc.b	'       sandbrekkeveien 63a                     n-5050  nestt'
	dc.b	'un                         norway                           '
	dc.b	'                                               girton       '
	dc.b	'                           friedafasmersvei 29              '
	dc.b	'       n-5071  loddefjord                      norway       '
	dc.b	'                                                            '
	dc.b	'       ghost                                   friedafasmers'
	dc.b	'vei 38                     n-5071  loddefjord               '
	dc.b	'       norway                                               '
	dc.b	'                                                            '
	dc.b	'           that',"'",'s it folks!!                little text will'
	dc.b	' restart now...                                             '
	dc.b	'                                                            '
	dc.b	'                                                            '
	dc.b	'                                        @'
	dc.b	$00
	dc.b	'                presents:               '
	dc.b	$FF
	dc.b	'           >>> coppershock <<<          '
	dc.b	$FF
	dc.b	'  contribution for the democompetition  '
	dc.b	$FF
	dc.b	'      at the network/theatre party      '
	dc.b	$FF
	dc.b	'          in lillestr'
	dc.b	$F8
	dc.b	'm, norway,        '
	dc.b	$FF
	dc.b	'          26.-29. december 1990         '
	dc.b	$FF
	dc.b	'         **** the  credits ****         '
	dc.b	$FF
	dc.b	'           coding: rubberduck           '
	dc.b	$FF
	dc.b	'            music: slimeball            '
	dc.b	$FF
	dc.b	'            fonts: rubberduck           '
	dc.b	$FF
	dc.b	'          logos: ace and buzax          '
	dc.b	$FF
	dc.b	'  scrolltexts: various people at party  '
	dc.b	$FF
	dc.b	'   now, let',"'",'s start the entertainment   '
	dc.b	$FF
	dc.b	'@'

; ============================================================
; ModuleData
; ============================================================
ModuleData
	incbin	"data/mod.hey"

; ============================================================
; EffectParams
; ============================================================
EffectParams
	incbin	"data/effectdata.raw"

; ============================================================
; CopperLists
; ============================================================
CopperlistBlank
CopperlistTitle
L51680
L51708
CopperlistCShow
L5175A
CopperlistCredits
L51852
L5189E
L51926
L5192C
	dc.w	$0100,$0000,$0180,$0000,$FFFF,$FFFE
CopperlistTitle
	dc.w	$0100,$0000,$0096,$0020,$0108,$0000,$010A,$0000
	dc.w	$0092,$0058,$0094,$00A8,$0102,$0044
L51680
	dc.w	$0180,$0000,$0182,$0000,$0184,$0000,$0186,$0000
	dc.w	$0188,$0000,$018A,$0000,$018C,$0000,$018E,$0000
	dc.w	$0190,$0000,$0192,$0000,$0194,$0000,$0196,$0000
	dc.w	$0198,$0000,$019A,$0000,$019C,$0000,$019E,$0000
	dc.w	$01A0,$0000,$01A2,$0000,$01A4,$0000,$01A6,$0000
	dc.w	$01A8,$0000,$01AA,$0000,$01AC,$0000,$01AE,$0000
	dc.w	$01B0,$0000,$01B2,$0000,$01B4,$0000,$01B6,$0000
	dc.w	$01B8,$0000,$01BA,$0000,$01BC,$0000,$01BE,$0000
	dc.w	$8001,$FFFE,$0100,$5200
L51708
	dc.w	$00E0,$0000,$00E2,$0000,$00E4,$0000,$00E6,$0000
	dc.w	$00E8,$0000,$00EA,$0000,$00EC,$0000,$00EE,$0000
	dc.w	$00F0,$0000,$00F2,$0000,$D011,$FFFE,$0100,$0000
	dc.w	$FFFE
CopperlistCShow
	dc.w	$0100,$0000,$0096,$0020,$0092,$0030,$0094,$00C8
	dc.w	$0108,$0000,$0102,$0088,$A801,$FFFE,$0100,$1200
L5175A
	dc.w	$00E0,$0000,$00E2,$0000,$0180,$0000,$0182,$0823
	dc.w	$A911,$FFFE,$0182,$0A35,$AA11,$FFFE,$0182,$0C47
	dc.w	$AB11,$FFFE,$0182,$0E59,$AC11,$FFFE,$0182,$0B6B
	dc.w	$AD11,$FFFE,$0182,$077D,$AE11,$FFFE,$0182,$038F
	dc.w	$AF11,$FFFE,$0100,$0000,$FFFF,$FFFE
CopperlistCredits
	dc.w	$0100,$0000,$0096,$0020,$008E,$2111,$0090,$40FF
	dc.w	$0092,$0030,$0094,$00C8,$0102,$00BB,$0108,$0000
	dc.w	$010A,$0000,$0180,$0000,$0182,$0000,$0184,$0FE0
	dc.w	$0186,$0FE1,$0188,$0FE2,$018A,$0FE4,$018C,$0FE5
	dc.w	$018E,$0FE6,$0190,$0FE7,$0192,$0FE8,$0194,$0FE9
	dc.w	$0196,$0FEB,$0198,$0FFC,$019A,$0FFD,$019C,$0FFE
	dc.w	$019E,$0FFF,$01A0,$0000,$01A2,$0000,$01A4,$0000
	dc.w	$01A6,$0000,$01A8,$0333,$01AA,$0444,$01AC,$0000
	dc.w	$01AE,$0000,$01B0,$0FF8,$01B2,$0777,$01B4,$0888
	dc.w	$01B6,$0AAA,$01B8,$0000,$01BA,$0000,$01BC,$0000
	dc.w	$01BE,$0000,$2F01,$FFFE,$0100,$5200
L51852
	dc.w	$00E0,$0000,$00E2,$0000,$00E4,$0000,$00E6,$0000
	dc.w	$00E8,$0000,$00EA,$0000,$00EC,$0000,$00EE,$0000
	dc.w	$00F0,$0000,$00F2,$0000,$6411,$FFFE,$0100,$0000
	dc.w	$0092,$0028,$0094,$00D8,$0108,$0004,$010A,$0000
	dc.w	$0102,$0000,$6711,$FFFE,$0100,$1200
L5189E
	dc.w	$00E0,$0000,$00E2,$0000,$0180,$0000,$0182,$0823
	dc.w	$6811,$FFFE,$0182,$0A35,$6911,$FFFE,$0182,$0C47
	dc.w	$6A11,$FFFE,$0182,$0E59,$6B11,$FFFE,$0182,$0B6B
	dc.w	$6C11,$FFFE,$0182,$077D,$6D11,$FFFE,$0182,$038F
	dc.w	$6E11,$FFFE,$0100,$0000,$6F11,$FFFE,$0180,$0110
	dc.w	$7011,$FFFE,$0180,$0321,$7111,$FFFE,$0180,$0532
	dc.w	$7211,$FFFE,$0180,$0753,$7311,$FFFE,$0180,$0975
	dc.w	$7411,$FFFE,$0180,$0B97,$7511,$FFFE,$0180,$0DB9
	dc.w	$7611,$FFFE,$0180,$0FDB
L51926
	dc.w	$0000,$0000,$0000
L5192C
	dc.w	$0000,$0000

; ============================================================
; CopperScrollBuf
; ============================================================
CopperScrollBuf
	ds.w	8,0
L51940
	ds.w	4,0
L51948
	ds.w	10,0
L5195C
	ds.w	1208,0
L522CC
	ds.w	1220,0
L52C54
	ds.w	839,0
L532E2
	ds.w	15,0

; ============================================================
; CopperGradientData
; ============================================================
CopperGradientData
	ds.w	9747,0			; runtime buffer
	incbin	"data/copperdata.raw"	; pre-computed gradients

; ============================================================
; FontData
; ============================================================
FontData
	incbin	"data/font.raw"

; ============================================================
; LogoData
; ============================================================
LogoData
	incbin	"data/logo.raw"

; ============================================================
; CreditsGfxData
; ============================================================
CreditsGfxData
	incbin	"data/credits.raw"

; ============================================================
; DisplayBuffers
; ============================================================
DisplayBuffers
	ds.w	24867,0

; ============================================================================
; End of source
; ============================================================================