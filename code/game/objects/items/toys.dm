/* Toys!
 * Contains
 *		Balloons
 *		Fake singularity
 *		Toy gun
 *		Toy crossbow
 *		Toy swords
 *		Crayons
 *		Snap pops
 *		Mech prizes
 *		AI core prizes
 *		Toy codex gigas
 * 		Skeleton toys
 *		Cards
 *		Toy nuke
 *		Fake meteor
 *		Foam armblade
 *		Toy big red button
 *		Beach ball
 *		Toy xeno
 *      Kitty toys!
 *		Snowballs
 *		Clockwork Watches
 *		Toy Daggers
 */


/obj/item/toy
	throwforce = 0
	throw_speed = 1
	throw_range = 7
	force = 0
	item_weight = 125 GRAMS

/*
 * Snap pops
 */

/obj/item/toy/snappop
	name = "powder pack"
	desc = ""
	icon = 'icons/obj/toy.dmi'
	icon_state = "snappop"
	w_class = WEIGHT_CLASS_TINY
	var/ash_type = /obj/item/fertilizer/ash

/obj/item/toy/snappop/proc/pop_burst(n=3, c=1)
	var/datum/effect_system/spark_spread/s = new()
	s.set_up(n, c, src)
	s.start()
	new ash_type(loc)
	visible_message(span_warning("[src] explodes!"),
		span_hear("I hear an explosion!"))
	playsound(src, 'sound/blank.ogg', 50, TRUE)
	qdel(src)

/obj/item/toy/snappop/fire_act(added, maxstacks)
	pop_burst()

/obj/item/toy/snappop/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	if(!..())
		pop_burst()

/obj/item/toy/snappop/Crossed(H as mob|obj)
	if(ishuman(H)) //i guess carp and shit shouldn't set them off
		var/mob/living/carbon/M = H
		if(M.m_intent == MOVE_INTENT_RUN)
			to_chat(M, span_danger("I step on the snap pop!"))
			pop_burst(2, 0)

/obj/item/toy/snappop/phoenix
	name = "magic powder pack"
	desc = ""
	ash_type = /obj/item/fertilizer/ash/snappop_phoenix

/obj/item/fertilizer/ash/snappop_phoenix
	var/respawn_time = 300

/obj/item/fertilizer/ash/snappop_phoenix/Initialize()
	. = ..()
	addtimer(CALLBACK(src, PROC_REF(respawn)), respawn_time)

/obj/item/fertilizer/ash/snappop_phoenix/proc/respawn()
	new /obj/item/toy/snappop/phoenix(get_turf(src))
	qdel(src)

/obj/item/toy/cards
	resistance_flags = FLAMMABLE
	max_integrity = 50
	var/deckstyle = "syndicate"
	var/card_hitsound = null
	var/card_force = 0
	var/card_throwforce = 0
	var/card_throw_speed = 1
	var/card_throw_range = 7
	var/list/card_attack_verb = list("attacked")
	w_class = WEIGHT_CLASS_TINY

/obj/item/toy/cards/suicide_act(mob/living/carbon/user)
	user.visible_message(span_suicide("[user] is slitting [user.p_their()] wrists with the [src]! It looks like [user.p_they()] [user.p_have()] a crummy hand!"))
	playsound(src, 'sound/blank.ogg', 50, TRUE)
	return BRUTELOSS

/obj/item/toy/cards/proc/apply_card_vars(obj/item/toy/cards/newobj, obj/item/toy/cards/sourceobj) // Applies variables for supporting multiple types of card deck
	if(!istype(sourceobj))
		return

/obj/item/toy/cards/MouseDrop(atom/over_object)
	. = ..()
	var/mob/living/M = usr
	if(!istype(M) || !(M.mobility_flags & MOBILITY_PICKUP))
		return
	if(Adjacent(usr))
		if(over_object == M && loc != M)
			M.put_in_hands(src)
			to_chat(usr, span_notice("I pick up the [src]."))

		else if(istype(over_object, /atom/movable/screen/inventory/hand))
			var/atom/movable/screen/inventory/hand/H = over_object
			if(M.putItemFromInventoryInHandIfPossible(src, H.held_index))
				to_chat(usr, span_notice("I pick up the [src]."))

	else
		to_chat(usr, span_warning("I can't reach it from here!"))

/obj/item/toy/cards/deck
	name = "deck of cards"
	desc = ""
	icon = 'icons/obj/toy.dmi'
	deckstyle = "syndicate"
	icon_state = "deck_syndicate_full"
	w_class = WEIGHT_CLASS_TINY
	var/cooldown = 0
	var/list/cards = list()

/obj/item/toy/cards/deck/Initialize()
	. = ..()
	populate_deck()

///Generates all the cards within the deck.
/obj/item/toy/cards/deck/proc/populate_deck()
	icon_state = "deck_[deckstyle]_full"
	for(var/suit in list("Hearts", "Spades", "Clubs", "Diamonds"))
		cards += "Ace of [suit]"
		for(var/i in 2 to 10)
			cards += "[i] of [suit]"
		for(var/person in list("Jack", "Queen", "King"))
			cards += "[person] of [suit]"

/obj/item/toy/cards/deck/examine(mob/user)
	. = ..()
	if(ishuman(user))
		if(HAS_TRAIT(user, TRAIT_BLACKLEG))
			. += span_notice("Peeking under the top card, you see it reads: [cards[1]].")

//ATTACK HAND IGNORING PARENT RETURN VALUE
//ATTACK HAND NOT CALLING PARENT
/obj/item/toy/cards/deck/attack_hand(mob/user, list/modifiers)
	if (HAS_TRAIT(user, TRAIT_BLACKLEG))
		if LAZYACCESS(modifiers, RIGHT_CLICK)
			draw_card(user, length(cards))
			to_chat(user, span_notice("I discreetly draw from the bottom of the deck."))
			record_featured_stat(FEATURED_STATS_CRIMINALS, user)
			record_round_statistic(STATS_GAMES_RIGGED)
			return
	draw_card(user)

/obj/item/toy/cards/deck/proc/draw_card(mob/user, selection = 1)
	if(isliving(user))
		var/mob/living/L = user
		if(!(L.mobility_flags & MOBILITY_PICKUP))
			return
	var/choice = null
	if(length(cards) < selection)
		if (length(cards) < 1)
			to_chat(user, span_warning("There are no more cards to draw!"))
		else
			selection -= 1
		return
	var/obj/item/toy/cards/singlecard/H = new/obj/item/toy/cards/singlecard(user.loc)
	choice = cards[selection]
	H.cardname = choice
	var/O = src
	H.apply_card_vars(H,O)
	cards -= choice
	H.pickup(user)
	user.put_in_hands(H)
	user.visible_message(span_notice("[user] draws a card from the deck."), span_notice("I draw a card from the deck."))
	update_appearance(UPDATE_ICON_STATE)

/obj/item/toy/cards/deck/update_icon_state()
	. = ..()
	var/card_num = length(cards)
	if(card_num > 26)
		icon_state = "deck_[deckstyle]_full"
	else if(card_num > 13)
		icon_state = "deck_[deckstyle]_half"
	else if(card_num > 6)
		icon_state = "deck_[deckstyle]_low"
	else if(card_num < 1)
		qdel(src)

/obj/item/toy/cards/deck/attack_self(mob/user, list/modifiers)
	if(cooldown < world.time - 50)
		var/outcome = tgui_alert(user, "Shuffle, split, or fan the deck?", src, list("Fan", "Split", "Shuffle"))
		switch(outcome)
			if("Fan")
				fan_deck(user)
				return
			if("Split")
				split_deck(user)
				return
		if(HAS_TRAIT(user, TRAIT_BLACKLEG))
			outcome = browser_input_list(user, "How do you want to shuffle the deck?", "ILIOPE", list("False Shuffle","Force Top Card","Faro Shuffle","Reverse the Deck","Play fair"))
			switch(outcome)
				if("False Shuffle")
					record_featured_stat(FEATURED_STATS_CRIMINALS, user)
					record_round_statistic(STATS_GAMES_RIGGED)
					to_chat(user, span_notice("I shuffle the cards, then reverse the shuffle. Sneaky."))
				if("Force Top Card")
					record_featured_stat(FEATURED_STATS_CRIMINALS, user)
					record_round_statistic(STATS_GAMES_RIGGED)
					user.set_machine(src)
					force_card(user)
				if("Faro Shuffle")
					record_featured_stat(FEATURED_STATS_CRIMINALS, user)
					record_round_statistic(STATS_GAMES_RIGGED)
					faro_shuffle(user)
					to_chat(user, span_notice("I expertly interleave the cards."))
				if("Reverse the Deck")
					record_featured_stat(FEATURED_STATS_CRIMINALS, user)
					record_round_statistic(STATS_GAMES_RIGGED)
					reverse_deck()
					to_chat(user, span_notice("I carefully shuffle the cards to perfectly reverse their order."))
				if("Play fair")
					to_chat(user, span_notice("I, in a surprising show of good faith, shuffle the deck fairly."))
					riffle_shuffle()
		else
			to_chat(user, span_notice("I shuffle the deck."))
			riffle_shuffle()
		user.visible_message(span_notice("[user] shuffles the deck."))
		playsound(src, 'sound/blank.ogg', 50, TRUE)
		cooldown = world.time

/obj/item/toy/cards/deck/proc/fan_deck(mob/user)
	var/obj/item/toy/cards/cardhand/new_hand = new /obj/item/toy/cards/cardhand(loc)
	new_hand.currenthand = new_hand.currenthand.Cut()
	new_hand.currenthand += cards
	to_chat(user, span_notice("I fan out the deck into a hand of cards."))
	qdel(src)
	if(!user.put_in_active_hand(new_hand))
		user.dropItemToGround(new_hand)
	new_hand.update_appearance(UPDATE_ICON_STATE)

/obj/item/toy/cards/deck/proc/split_deck(mob/user)
	var/obj/item/toy/cards/deck/new_deck = new /obj/item/toy/cards/deck(loc)
	var/decklen = length(cards)
	new_deck.cards = new_deck.cards.Cut()
	new_deck.cards += cards.Copy(floor(decklen / 2) + 1)
	cards.Cut(floor(decklen / 2) + 1)
	if(!user.put_in_inactive_hand(new_deck))
		user.dropItemToGround(new_deck)
	new_deck.update_appearance(UPDATE_ICON_STATE)

/obj/item/toy/cards/deck/proc/riffle_shuffle()
	var/list/aux_list = list()
	for (var/i = 1 to length(cards))
		aux_list += rand()
	aux_list = sortList(aux_list)
	for (var/i = 1 to length(cards))
		aux_list[i] = (aux_list[i] * 2) %% 1
	for (var/i = 1 to length(cards))
		while (i > 1 && aux_list[i - 1] > aux_list[i])
			aux_list.Swap(i, i - 1)
			cards.Swap(i, i - 1)
			i -= 1

/obj/item/toy/cards/deck/proc/force_card(mob/user)
	var/dat = "The deck has<BR>"
	for(var/t in cards)
		dat += "<A href='byond://?src=[REF(src)];pick=[t]'>A [t].</A><BR>"
	dat += "Which card would you like to force?"
	var/datum/browser/popup = new(user, "deck", "Which card to force?", 400, 240)
	popup.set_content(dat)
	popup.open()

/obj/item/toy/cards/deck/proc/faro_shuffle(mob/user)
	var/outcome = tgui_alert(user, "Shuffle IN or OUT?","ILIOPE", list("OUT", "IN"))
	var/in_or_out = (outcome == "OUT")
	var/deck_length = length(cards)
	var/stack = cards.Copy(ceil((deck_length + 1) / 2), deck_length) //take the latter half of the deck
	for (var/i = 1 to floor(deck_length / 2)) //perfectly interleaf the cards
		var/j = floor(deck_length / 2) - i + 1
		cards[2 * j - in_or_out] = cards[j]
	for (var/i = 1 to length(stack))
		cards[2 * i - 1 + in_or_out] = stack[i]

/obj/item/toy/cards/deck/proc/reverse_deck()
	for (var/i = 1 to floor(length(cards) / 2))
		cards.Swap(i, length(cards) - i + 1)

/obj/item/toy/cards/deck/Topic(href, href_list)
	if(..())
		return
	if(usr.stat || !ishuman(usr))
		return
	var/mob/living/carbon/human/cardUser = usr
	if(!(cardUser.mobility_flags & MOBILITY_USE))
		return
	if(href_list["pick"] && HAS_TRAIT(cardUser, TRAIT_BLACKLEG))
		var/choice = href_list["pick"]
		cards -= choice
		cards = shuffle(cards)
		cards.Insert(1,choice)
		to_chat(cardUser, span_notice("I shuffle the deck, sneakily putting the [choice] on top."))
		cardUser << browse(null, "window=deck")
		return

/obj/item/toy/cards/deck/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if (!istype(tool, /obj/item/toy/cards))
		return
	if(!user.temporarilyRemoveItemFromInventory(tool))
		to_chat(user, span_warning("The [tool] is stuck to your hand, you can't add it to the deck!"))
		return ITEM_INTERACT_BLOCKING

	if(istype(tool, /obj/item/toy/cards/singlecard))
		var/obj/item/toy/cards/singlecard/SC = tool
		if (add_cards(user, modifiers, SC, list(SC.cardname)))
			qdel(SC)
			update_appearance(UPDATE_ICON_STATE)
			return ITEM_INTERACT_SUCCESS

	if(istype(tool, /obj/item/toy/cards/cardhand))
		var/obj/item/toy/cards/cardhand/CH = tool
		if (add_cards(user, modifiers, CH, CH.currenthand))
			qdel(CH)
			update_appearance(UPDATE_ICON_STATE)
			return ITEM_INTERACT_SUCCESS

	if (istype(tool, /obj/item/toy/cards/deck))
		var/obj/item/toy/cards/deck/deck2 = tool
		if (add_cards(user, modifiers, deck2, deck2.cards))
			qdel(deck2)
			update_appearance(UPDATE_ICON_STATE)
			return ITEM_INTERACT_SUCCESS

/obj/item/toy/cards/deck/proc/add_cards(mob/user, list/modifiers, obj/item/toy/cards/source, list/new_cards)
	var/outcome
	if (length(cards) + length(new_cards) > 52)
		outcome = tgui_alert(user, "The resulting deck would have too many cards, are you sure?", "Confirm", list("YES", "NO"))
		if (outcome == "NO")
			return FALSE
	for (var/card = 1 to length(cards))
		if (new_cards.Find(cards[card]))
			outcome = tgui_alert(user, "The resulting deck would have duplicate cards, are you sure?", "Confirm", list("YES", "NO"))
			if (outcome == "NO")
				return FALSE
			break
	if LAZYACCESS(modifiers, RIGHT_CLICK)
		cards.Insert(1, new_cards)
		user.visible_message(span_notice("[user] adds the [source] to the top of the deck."), span_notice("I add the [source] to the top of the deck."))
		return TRUE
	cards += new_cards
	user.visible_message(span_notice("[user] adds the [source] to the bottom of the deck."), span_notice("I add the [source] to the bottom of the deck."))


/obj/item/toy/cards/cardhand
	name = "hand of cards"
	desc = ""
	icon = 'icons/obj/toy.dmi'
	icon_state = "syndicate_hand2"
	w_class = WEIGHT_CLASS_TINY
	var/list/currenthand = list()
	var/choice = null


/obj/item/toy/cards/cardhand/attack_self(mob/user, list/modifiers)
	fan_hand(user)

/obj/item/toy/cards/cardhand/proc/fan_hand(mob/user)
	var/obj/item/toy/cards/deck/new_deck = new /obj/item/toy/cards/deck(loc)
	new_deck.cards = new_deck.cards.Cut()
	new_deck.cards += currenthand
	to_chat(user, span_notice("I collapse the hand of cards into a stack."))
	qdel(src)
	if(!user.put_in_active_hand(new_deck))
		user.dropItemToGround(new_deck)
	new_deck.update_appearance(UPDATE_ICON_STATE)

/obj/item/toy/cards/cardhand/examine(mob/user)
	. = ..()
	user.set_machine(src)
	pick_card(user)

/obj/item/toy/cards/cardhand/attack_hand(mob/user, list/modifiers)
	user.set_machine(src)
	interact(user)

/obj/item/toy/cards/cardhand/interact(mob/user)
	. = ..()
	user.set_machine(src)
	pick_card(user)

/obj/item/toy/cards/cardhand/proc/pick_card(mob/user)
	var/dat = "You have:<BR>"
	for(var/t in currenthand)
		dat += "<A href='byond://?src=[REF(src)];pick=[t]'>A [t].</A><BR>"
	dat += "Which card will you remove next?"
	var/datum/browser/popup = new(user, "cardhand", "Hand of Cards", 400, 240)
	popup.set_content(dat)
	popup.open()

/obj/item/toy/cards/cardhand/Topic(href, href_list)
	if(..())
		return
	if(usr.stat || !ishuman(usr))
		return
	var/mob/living/carbon/human/cardUser = usr
	if(!(cardUser.mobility_flags & MOBILITY_USE))
		return
	var/O = src
	if(href_list["pick"])
		if (cardUser.is_holding(src) || isturf(loc) && can_interact(cardUser))
			var/choice = href_list["pick"]
			var/obj/item/toy/cards/singlecard/C = new/obj/item/toy/cards/singlecard(cardUser.loc)
			currenthand -= choice
			C.cardname = choice
			C.apply_card_vars(C,O)
			C.pickup(cardUser)
			cardUser.put_in_hands(C)
			cardUser.visible_message(span_notice("[cardUser] draws a card from [cardUser.p_their()] hand."), span_notice("I take the [C.cardname] from my hand."))

			interact(cardUser)
			update_appearance(UPDATE_ICON_STATE)
			if(length(currenthand) == 1)
				var/obj/item/toy/cards/singlecard/N = new/obj/item/toy/cards/singlecard(loc)
				N.cardname = currenthand[1]
				N.apply_card_vars(N,O)
				qdel(src)
				N.pickup(cardUser)
				cardUser.put_in_hands(N)
				to_chat(cardUser, span_notice("I also take [currenthand[1]] and hold it."))
				cardUser << browse(null, "window=cardhand")
		return

/obj/item/toy/cards/cardhand/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if (istype(tool, /obj/item/toy/cards/cardhand))
		var/obj/item/toy/cards/cardhand/hand2 = tool
		currenthand += hand2.currenthand
		user.visible_message(span_notice("[user] adds some cards to [user.p_their()] hand."), span_notice("I add some cards to my hand."))
		qdel(hand2)
		interact(user)
		update_appearance(UPDATE_ICON_STATE)
		return ITEM_INTERACT_SUCCESS

	if(istype(tool, /obj/item/toy/cards/singlecard))
		var/obj/item/toy/cards/singlecard/card = tool
		currenthand += card.cardname
		user.visible_message(span_notice("[user] adds a card to [user.p_their()] hand."), span_notice("I add the [card.cardname] to my hand."))
		qdel(card)
		interact(user)
		update_appearance(UPDATE_ICON_STATE)
		return ITEM_INTERACT_SUCCESS

/obj/item/toy/cards/cardhand/apply_card_vars(obj/item/toy/cards/newobj,obj/item/toy/cards/sourceobj)
	..()
	newobj.deckstyle = sourceobj.deckstyle
	newobj.icon_state = "[deckstyle]_hand2" // Another dumb hack, without this the hand is invisible (or has the default deckstyle) until another card is added.
	newobj.card_hitsound = sourceobj.card_hitsound
	newobj.card_force = sourceobj.card_force
	newobj.card_throwforce = sourceobj.card_throwforce
	newobj.card_throw_speed = sourceobj.card_throw_speed
	newobj.card_throw_range = sourceobj.card_throw_range
	newobj.card_attack_verb = sourceobj.card_attack_verb
	newobj.resistance_flags = sourceobj.resistance_flags

/obj/item/toy/cards/cardhand/update_icon_state()
	. = ..()
	if (length(currenthand) < 1)
		qdel(src)
	else if(length(currenthand) < 5)
		icon_state = "[deckstyle]_hand[length(currenthand)]"
	else
		icon_state = "[deckstyle]_hand5"

/obj/item/toy/cards/singlecard
	name = "card"
	desc = ""
	icon = 'icons/obj/toy.dmi'
	icon_state = "singlecard_down_syndicate"
	w_class = WEIGHT_CLASS_TINY
	var/cardname = null
	var/flipped = 0
	SET_BASE_PIXEL(-5, 0)

/obj/item/toy/cards/singlecard/examine(mob/user)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/cardUser = user
		if(cardUser.is_holding(src))
			cardUser.visible_message(span_notice("[cardUser] checks [cardUser.p_their()] card."), span_notice("The card reads: [cardname]."))
		else if(HAS_TRAIT(user, TRAIT_BLACKLEG))
			. += span_notice("Peeking under the card, you see the card reads: [cardname].")
		else
			. += span_warning("You need to have the card in your hand to check it!")


/obj/item/toy/cards/singlecard/verb/Flip()
	set name = "Flip Card"
	set hidden = 1
	set src in range(1)

	if(!ishuman(usr) || !usr.can_perform_action(src, NEED_DEXTERITY))
		return
	if(!flipped)
		flipped = 1
		if (cardname)
			icon_state = "sc_[cardname]_[deckstyle]"
			name = cardname
		else
			icon_state = "sc_Ace of Spades_[deckstyle]"
			name = "What Card"
		pixel_x = base_pixel_x + 5
	else if(flipped)
		flipped = 0
		icon_state = "singlecard_down_[deckstyle]"
		name = "card"
		pixel_x = base_pixel_x - 5

/obj/item/toy/cards/singlecard/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/toy/cards/singlecard))
		var/obj/item/toy/cards/singlecard/C = tool
		var/obj/item/toy/cards/cardhand/H = new/obj/item/toy/cards/cardhand(loc)
		H.currenthand += C.cardname
		H.currenthand += cardname
		H.apply_card_vars(H,C)
		to_chat(user, span_notice("I combine the [C.cardname] and the [cardname] into a hand."))
		qdel(C)
		qdel(src)
		return ITEM_INTERACT_SUCCESS

	if(istype(tool, /obj/item/toy/cards/cardhand))
		var/obj/item/toy/cards/cardhand/H = tool
		H.currenthand += cardname
		user.visible_message(span_notice("[user] adds a card to [user.p_their()] hand."), span_notice("I add the [cardname] to mys hand."))
		qdel(src)
		H.interact(user)
		H.update_appearance(UPDATE_ICON_STATE)
		return ITEM_INTERACT_SUCCESS

/obj/item/toy/cards/singlecard/attack_self(mob/living/carbon/human/user, list/modifiers)
	if(!ishuman(user) || !(user.mobility_flags & MOBILITY_USE))
		return
	Flip()

/obj/item/toy/cards/singlecard/apply_card_vars(obj/item/toy/cards/singlecard/newobj,obj/item/toy/cards/sourceobj)
	..()
	newobj.deckstyle = sourceobj.deckstyle
	newobj.icon_state = "singlecard_down_[deckstyle]" // Without this the card is invisible until flipped. It's an ugly hack, but it works.
	newobj.card_hitsound = sourceobj.card_hitsound
	newobj.hitsound = newobj.card_hitsound
	newobj.card_force = sourceobj.card_force
	newobj.force = newobj.card_force
	newobj.card_throwforce = sourceobj.card_throwforce
	newobj.throwforce = newobj.card_throwforce
	newobj.card_throw_speed = sourceobj.card_throw_speed
	newobj.throw_speed = newobj.card_throw_speed
	newobj.card_throw_range = sourceobj.card_throw_range
	newobj.throw_range = newobj.card_throw_range
	newobj.card_attack_verb = sourceobj.card_attack_verb
	newobj.attack_verb = newobj.card_attack_verb


/*
|| Syndicate playing cards, for pretending you're Gambit and playing poker for the nuke disk. ||
*/

/obj/item/toy/cards/deck/syndicate
	name = "cards"
	desc = "A pack of cards."
	icon_state = "deck_syndicate_full"
	deckstyle = "syndicate"
	card_hitsound = 'sound/blank.ogg'
	card_force = 5
	card_throwforce = 10
	card_throw_speed = 1
	card_throw_range = 7
	card_attack_verb = list("attacked", "sliced", "diced", "slashed", "cut")
	resistance_flags = NONE
