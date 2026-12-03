HallOfFame_Script:
	call EnableAutoTextBoxDrawing
	ld hl, HallOfFame_ScriptPointers
	ld a, [wHallOfFameCurScript]
	jp CallFunctionInTable

HallofFameRoomClearScripts: ; unreferenced
	xor a
	ld [wJoyIgnore], a
	ld [wHallOfFameCurScript], a
	ret

HallOfFame_ScriptPointers:
	def_script_pointers
	dw_const HallOfFameDefaultScript,            SCRIPT_HALLOFFAME_DEFAULT
	dw_const HallOfFameOakCongratulationsScript, SCRIPT_HALLOFFAME_OAK_CONGRATULATIONS
	dw_const HallOfFameResetEventsAndSaveScript, SCRIPT_HALLOFFAME_RESET_EVENTS_AND_SAVE
	dw_const HallOfFameNoopScript,               SCRIPT_HALLOFFAME_NOOP

HallOfFameNoopScript:
	ret

HallOfFameResetEventsAndSaveScript:
	call Delay3
	ld a, [wLetterPrintingDelayFlags]
	push af
	xor a
	ld [wJoyIgnore], a
	predef HallOfFamePC
	pop af
	ld [wLetterPrintingDelayFlags], a
	ld hl, wStatusFlags7
	res BIT_NO_MAP_MUSIC, [hl]
	ASSERT wStatusFlags7 + 1 == wElite4Flags
	inc hl
	set BIT_UNUSED_BEAT_ELITE_4, [hl] ; unused
	xor a ; SCRIPT_*_DEFAULT
	ld hl, wLoreleisRoomCurScript
	ld [hli], a ; wLoreleisRoomCurScript
	ld [hli], a ; wBrunosRoomCurScript
	ld [hl], a ; wAgathasRoomCurScript
	ld [wLancesRoomCurScript], a
	ld [wHallOfFameCurScript], a
	; Elite 4 events
	ResetEventRange INDIGO_PLATEAU_EVENTS_START, INDIGO_PLATEAU_EVENTS_END, 1
	xor a
	ld [wHallOfFameCurScript], a
	ld a, PALLET_TOWN
	ld [wLastBlackoutMap], a
	farcall SaveGameData
	ld b, 5
.delayLoop
	ld c, 600 / 5
	call DelayFrames
	dec b
	jr nz, .delayLoop
	call WaitForTextScrollButtonPress
	jp Init

HallOfFameDefaultScript:
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld hl, wSimulatedJoypadStatesEnd
	ld de, HallOfFameEntryMovement
	call DecodeRLEList
	dec a
	ld [wSimulatedJoypadStatesIndex], a
	call StartSimulatingJoypadStates
	ld a, SCRIPT_HALLOFFAME_OAK_CONGRATULATIONS
	ld [wHallOfFameCurScript], a
	ret

HallOfFameEntryMovement:
	db PAD_UP, 5
	db -1 ; end

HallOfFameOakCongratulationsScript:
	ld a, [wSimulatedJoypadStatesIndex]
	and a
	ret nz
	ld a, PLAYER_DIR_RIGHT
	ld [wPlayerMovingDirection], a
	ld a, HALLOFFAME_OAK
	ldh [hSpriteIndex], a
	call SetSpriteMovementBytesToFF
	ld a, SPRITE_FACING_LEFT
	ldh [hSpriteFacingDirection], a
	call SetSpriteFacingDirectionAndDelay
	call Delay3
	xor a
	ld [wJoyIgnore], a
	inc a ; PLAYER_DIR_RIGHT
	ld [wPlayerMovingDirection], a
	ld a, TEXT_HALLOFFAME_OAK
	CheckEvent EVENT_INDIGO_LEAGUE_REMATCHES
	jr z, .no_rematch
	ld a, TEXT_HALLOFFAME_OAK_AGAIN
.no_rematch
	ldh [hTextID], a
	call DisplayTextID
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld a, TOGGLE_CERULEAN_CAVE_GUY
	ld [wToggleableObjectIndex], a
	predef HideObject
	CheckEvent EVENT_INDIGO_LEAGUE_REMATCHES
	jr z, .skip_reward_rematches
	SetEvent EVENT_BEAT_INDIGO_LEAGUE_REMATCHES
	ld hl, wPokedexOwned + 17
	bit 7, [hl]
	jr nz, .articuno_captured
	ResetEvent EVENT_BEAT_ARTICUNO
.articuno_captured
	ld hl, wPokedexOwned + 18
	bit 0, [hl]
	jr nz, .zapdos_captured
	ResetEvent EVENT_BEAT_ZAPDOS
.zapdos_captured
	ld hl, wPokedexOwned + 18
	bit 1, [hl]
	jr nz, .moltres_captured
	ResetEvent EVENT_BEAT_MOLTRES
.moltres_captured
	ld hl, wPokedexOwned + 18
	bit 5, [hl]
	jr nz, .mewtwo_captured
	ResetEvent EVENT_BEAT_MEWTWO
.mewtwo_captured
	ld a, TOGGLE_STARTER_BALL_1
	ld [wToggleableObjectIndex], a
	predef ShowObject
	ld a, TOGGLE_STARTER_BALL_2
	ld [wToggleableObjectIndex], a
	predef ShowObject
	ld a, TOGGLE_STARTER_BALL_3
	ld [wToggleableObjectIndex], a
	predef ShowObject
	CheckEvent EVENT_GOT_STARTER
	jr z, .skip_reset_oak
	ResetEvents EVENT_BEAT_OAK, EVENT_PROF_OAK_WIN
.skip_reward_rematches
.skip_reset_oak
	CheckEvent EVENT_INDIGO_LEAGUE_REMATCHES
	jr nz, .gym_leaders_reset
	CheckEvent EVENT_PLAYER_IS_CHAMPION
	jr nz, .gym_leaders_no_reset
.gym_leaders_reset
	ResetEvents EVENT_BEAT_BROCK, EVENT_BEAT_MISTY, EVENT_BEAT_LT_SURGE, EVENT_BEAT_ERIKA, EVENT_BEAT_KOGA, EVENT_BEAT_SABRINA, EVENT_BEAT_BLAINE, EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI
.gym_leaders_no_reset
	SetEvent EVENT_PLAYER_IS_CHAMPION
	ResetEvents EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD, EVENT_GOT_DOME_FOSSIL, EVENT_GOT_HELIX_FOSSIL, EVENT_GOT_EEVEE_GIFT, EVENT_DEFEATED_FIGHTING_DOJO, EVENT_BEAT_KARATE_MASTER, EVENT_GOT_HITMONLEE, EVENT_GOT_HITMONCHAN
	ld a, SCRIPT_HALLOFFAME_RESET_EVENTS_AND_SAVE
	ld [wHallOfFameCurScript], a
	ret

HallOfFame_TextPointers:
	def_text_pointers
	dw_const HallOfFameOakText, TEXT_HALLOFFAME_OAK
	dw_const HallOfFameOakAgainText, TEXT_HALLOFFAME_OAK_AGAIN

HallOfFameOakText:
	text_far _HallOfFameOakText
	text_end

HallOfFameOakAgainText:
	text_far _HallOfFameOakAgainText
	text_end
