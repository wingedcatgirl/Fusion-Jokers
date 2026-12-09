FusionJokers.fusions:add_fusion("j_six_slothful_joker", nil, false, "j_six_moonstone", nil, false, "j_fuse_moon_marauder", 12)

SMODS.Attribute{
    key = "six_moons",
    keys = {
        "j_six_slothful_joker",
        "j_six_moonstone"
    }
}

SMODS.Atlas {
    key = 'moon_marauder',
    path = "j_moon_marauder.png",
    px = 71,
    py = 95
}

SMODS.Joker {
    key = "moon_marauder",
    name = "Moon Marauder",
    atlas = 'moon_marauder',
    pos = {
        x = 0,
        y = 0
    },
    rarity = "fuse_fusion",
    cost = 12,
    unlocked = true,
    discovered = false,
    eternal_compat = true,
    perishable_compat = true,
    blueprint_compat = true,
    config = {
        extra = {
            odds = 3,
            joker1 = "j_six_slothful_joker",
            joker2 = "j_six_moonstone"
        }
    },
    attributes = {
        "suit", "six_moons", "generation", "playing_card", "enhancements", "modify_card"
    },
    loc_vars = function(self, info_queue, card)
        local luck, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "fusion_moonmarauder_desc", false)
        return {
            vars = {
                luck,
                odds,
                localize{type = 'name_text', key = card.ability.extra.joker1, set = 'Joker'},
                localize{type = 'name_text', key = card.ability.extra.joker2, set = 'Joker'}
            }
        }
    end,
    calculate = function(self, card, context)
        if context.before and (context.cardarea == G.jokers) then
            local moons = {}
            for _, v in ipairs(context.full_hand) do
                if v:is_suit('six_Moons') and not (v.ability.name == 'Glass Card') and SMODS.pseudorandom_probability(card, 'moon_marauder', 1, card.ability.extra.odds, 'moon_marauder') then
                    moons[#moons + 1] = v
                    v:set_ability(G.P_CENTERS.m_glass, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:juice_up()
                            return true
                        end
                    }))
                end
            end
            if #moons > 0 then
                return {
                    message = localize('k_glass'),
                    colour = G.C.SECONDARY_SET.Enhanced,
                    card = context.blueprint_card or card
                }
            end
        end
        
        if context.fix_probability and context.identifier == "glass" and context.trigger_obj:is_suit("six_Moons") then
            return {
                numerator = 0
            }
        end
    end
}

-- See localization/en-us.lua to create joker text