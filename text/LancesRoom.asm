_LancesRoomLanceBeforeBattleText::
	text "Ah! Enfin..."
	line "J'ai entendu"
	cont "parler de toi, "
	cont "<PLAYER>!"

	para "Je règne sur le"
	line "CONSEIL des 4!"
	cont "Mon nom est PETER"
	cont "le dresseur de"
	cont "dragons!"

	para "Les dragons sont"
	line "des #MON"
	cont "mystiques!"

	para "Les capturer et"
	line "les entraîner est"
	cont "difficile mais"
	cont "leurs pouvoirs"
	cont "sont supérieurs!"

	para "Ils sont presque"
	line "invincibles!"

	para "Le glas de la"
	line "défaite et de la"
	cont "honte sonne pour"
	cont "toi..."

	para "L'entends-tu?"
	done

_LancesRoomLanceEndBattleText::
	text "Incroyable!"

	para "Tu as bien mérité"
	line "le titre de..."
	cont "Maître #MON!"
	prompt

_LancesRoomLanceAfterBattleText::
	text "Comment mes"
	line "dragons ont-ils"
	cont "pu succomber à"
	cont "tes attaques,"
	cont "<PLAYER>?"

	para "Tu es désormais"
	line "champion de la"
	cont "LIGUE #MON!"

	para "Enfin..."
	line "Pas tout à fait."
	cont "Une épreuve doit"
	cont "encore t'être"
	cont "imposée..."

	para "Un grand dresseur"
	line "t'attend. Son nom"
	cont "est..."

	para "<RIVAL>!"
	line "Il a vaincu le"
	cont "CONSEIL des 4"
	cont "avant toi!"

	para "Il est le vrai"
	line "champion #MON!@"
	text_end

_LanceBeforeRematchText::
	text "Tu es revenu."

	para "<RIVAL> est un"
	line "Maître qui fait"
	cont "exception."

	para "Le CONSEIL des 4"
	line "n'a jamais été"
	cont "aussi puissant"
	cont "que sous son"
	cont "règne, bien que"
	cont "ça me fasse mal"
	cont "de le dire."

	para "Mais quoi qu'il"
	line "en soit, cette"
	cont "puissance, c'est"
	cont "à toi que nous"
	cont "la devons."

	para "De fait, il est"
	line "légitime que tu"
	cont "soit le premier"
	cont "à goûter à mon"
	cont "nouveau pouvoir."

	para "Prépare-toi!"
	done

_LanceEndRematchText::
	text "Tu n'as pas"
	line "usurpé ton titre,"
	cont "Maître <PLAYER>."
	prompt

_LanceAfterRematchText::
	text "Bien."
	
	para "Ne perds pas plus"
	line "de temps avec"
	cont "moi."

	para "Tout le monde"
	line "n'attend qu'une"
	cont "seule chose, et"
	cont "elle se déroule"
	cont "dans la pièce"
	cont "suivante."
	done
