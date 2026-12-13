"""Economy data, from design/economy.md v1.1 and GDD v3.0 (§6, §8, §9, §10).
GAP marks values no document fixed (tech/data-schemas.md §9).
"""

ECONOMY = {
    "version": 1, "source": "design/economy.md v1.1",
    "offerings": {   # §3
        "wave_value": {"base": 53, "growth": 1.007},            # W(D) = base × growth^D
        "infinite": {"per_wave_w": 1, "boss_wave_every": 10, "boss_wave_mult": 5},
        "story_replay_w": 9,                                     # × W(D of the act's last wave)
        "story_first_clear": {"base": 1000, "per_act": 0.1, "boss_act_mult": 2, "boss_acts": [5, 10]},
        "legend_w": 24,   # 10-wave stages (owner 2026-12-13): doubled with the length
        "raid_w": {"bronze": 50, "silver": 80, "gold": 120, "divine": 200},
        "infinite_first_milestone_w": 50,
        "daily_cap_by_chapters_cleared": {"0": 100000, "1": 250000, "2": 500000, "3": 750000, "4": 1000000},
        "cap_counts": ["infinite", "story_replay", "legend", "raid", "offline"],
        "manual_ult_bonus": 0.10,     # GDD: Infinite pays +10% Offerings for manual play (combat §3.5 note)
        "ad_boost": {"mult": 2, "minutes": 30, "per_day": 3, "counts_toward_cap": True},
    },
    "xp_gold": {   # §5
        "xp_to_next": {"k": 40, "exp": 2},                       # 40 × L²
        "gold_per_xp": 1,
        "xp_scroll": 100,
        "per_wave": {"xp": {"base": 800, "growth": 1.004}, "gold": {"base": 1200, "growth": 1.004}},
        "act_finish_waves": 15, "first_clear_mult": 3,
    },
    "ore": {"per_wave": {"base": 0.5, "growth": 1.006}, "boss_wave_mult": 10,
            "raid": {"bronze": 50, "silver": 100, "gold": 200, "divine": 400}},
    "sigils": {"first_clear": 10, "replay": 2, "replay_boosted": 4, "boosted_replays_per_day": 3,
               "infinite_wave_chance": 0.02, "infinite_boss_wave": 2, "infinite_first_milestone": 10,
               "daily_cap_per_myth": 100},
    "crests": {"first_clear": [2, 2, 3, 3, 5], "replay": [1, 1, 1, 2, 2]},
    "dust": {"infinite_boss_first": 10, "infinite_boss_repeat": 1, "daily_cap": 40, "offline_per_hour": 1},
    "cores": {"raid": {"gold": 1, "divine": 2}, "weekly_quests": 1, "event": [3, 5]},
    "relics": {"infinite_first_milestone": 5, "infinite_repeat_milestone": 1, "daily_cap_per_myth": 30,
               "raid": {"bronze": 2, "silver": 4, "gold": 6, "divine": 10}, "event": [10, 20]},
    "skill_upgrade": {"relics": [5, 10, 20, 40], "gold": [10000, 30000, 80000, 200000]},
    "shiny_transfer": {"gold": 50000, "relics": 20},
    "raid_gear_drops": {"bronze": ["common"], "silver": ["rare", "common"], "gold": ["epic", "rare"], "divine": ["legendary", "epic"]},
    "raid_tickets": {"chance": {"regular": 0.005, "elite": 0.03, "boss": 0.10}, "daily_cap": 6, "hold_cap": 10,
                     "from_chapter": 2, "cost_per_raid": 1},
    "friendship": {"shop": [{"item": "raid_ticket", "n": 1, "fp": 300, "limit": "weekly"},
                            {"item": "xp_scroll", "n": 10, "fp": 50}, {"item": "ore", "n": 20, "fp": 50}, {"item": "gold", "n": 20000, "fp": 50}],
                   "fp_lender_per_borrow": 10, "fp_lender_daily_cap": 300, "fp_borrower_per_borrow": 5, "fp_per_send": 5, "daily_send_cap": 30},   # GDD §9.6; send = a daily greeting to each friend (C6 §9)
    "fate_threads": {"story_first_clear": 1, "story_boss_first_clear": 3, "legend_first_clear": 2, "infinite_first_milestone": 1,
                     "raid": {"silver": 1, "gold": 1, "divine": 2}, "login_daily": 1, "daily_quests": 2, "weekly_quests": 10,
                     "pass_free_tiers": {"10": 10, "20": 10, "30": 10, "40": 10}, "event": 30, "unlock_gift": 20},
    "eggs": {"chance": {"regular": 0.002, "elite": 0.02, "boss": 0.25}, "daily_cap_kills": 5,
             "infinite_milestone": {"every": 50, "repeat_daily_cap": 3}, "raid": {"gold": 0.30, "divine": 1.0},
             "first_egg": {"chapter": 3, "act": 1}},
    "beast_spirit": {"per_level_k": 10, "salvage": {"2": 50, "3": 150, "4": 500}, "salvage_level_div": 20,
                     "infinite_boss_wave": 1, "daily_cap": 50},
    "pet_sell_gold": {"2": 2000, "3": 6000, "4": 20000},
    "offline": {"hours_base": 8, "hours_per_chapter": 1, "hours_max": 12, "waves_per_hour_gold_xp_ore": 150,
                "offerings_waves_per_hour": 15, "dust_per_hour": 1, "requires_chapter_cleared_for_offerings": 1,
                "ad_mult": 2},
    "pass_xp": {"per_waves": 10, "daily_cap": 200, "per_tier": 300, "tiers": 50, "season_days": 42},
    # Summoner level (owner 2026-12-13): account XP from every enemy killed in live battle, plus offline time at a slow rate.
    # Two phases (owner): fast to 50 (a casual player gets there in about a week), then steep to 100 (~6 months at 3 h/day).
    # XP to go from L to L+1: 18 x L for L < 50; 2,000 + 53 x (L - 49)^2 for L >= 50. Total to 50 = 22,050; to 100 = 2,397,075.
    "summoner_level": {"cap": 100,
                       "xp_to_next": [{"levels": [1, 49], "formula": "linear", "k": 18},
                                      {"levels": [50, 99], "formula": "base_plus_square", "base": 2000, "k": 53, "offset": 49}],
                       "xp_per_kill": {"regular": 1, "elite": 5, "boss": 25, "raid_boss": 25},
                       "offline_xp": {"waves_worth_per_hour": 50, "per_wave": "enemy count of the best Infinite wave", "inside_offline_cap": True},
                       "excluded": ["tutorial cold open"], "counts_for_player": ["kills by the helper, pet and summoned minions"],
                       "reward_gold_per_level": 1000, "frame_every": 25},
}

GACHA = {
    "version": 1, "source": "design/economy.md §4, GDD §6",
    "price": {"offerings_per_summon": 100, "buttons": [1, 10, 100]},
    "tier_rates": {"1": 0.75, "2": 0.23899, "3": 0.01, "4": 0.001, "5": 0.00001},
    "shiny_rate": 0.0001,
    "essence": {"1": 1, "2": 2, "3": 20, "4": 200, "5": 2000},
    "pity": {"tier": 4, "at": 1000, "reset_on_tiers": [4], "shared_banners": True},
    "primordial_pool_rule": "beaten_bosses_only_else_to_gods",
    "pools": {   # named unit pools (C5 §4)
        "launch_gods": ["zeus", "athena", "thor", "loki", "anubis", "ra", "ishtar", "marduk"],   # Newcomer's Offer choice
        "hook_slice": {"pantheons": ["greek", "norse", "egyptian"], "note": "web hook slice only (GDD §15 Stage 0): 18 units; Mesopotamian units join at Stage 1"},
        "tutorial_demigods": ["heracles", "valkyrie", "sphinx"],   # FTUE §3.1 guaranteed x10 (Gilgamesh joins outside the hook slice)
    },
    "banners": {
        "standard": {"name_key": "summon.banner.standard", "unlock": "tutorial"},
        "featured": {"name_key": "summon.banner.featured", "unlock": {"level": 42}, "rotation_days": 14,
                     "featured_share_of_god": 0.5, "featured_guarantee": False,
                     "rotation": ["zeus", "thor", "ra", "ishtar", "athena", "loki", "anubis", "marduk"]},   # GAP: order
    },
    "altar": {"god": 5000, "primordial": 150000, "unlock": {"level": 8}, "never_shiny": True,
              "requirement": "seen_in_battle_or_pool"},
    "auto_summon": {"stops": ["tier_3_plus", "tier_4_plus", "tier_5", "shiny", "count"]},
    "auto_release": {"tiers": [1, 2, 3, 4], "default_on": False, "shiny_option": True,
                     "never": ["tier_5", "first_copy", "locked", "paid_origin"]},
    "consolidated_god_rate_shown": 0.00158,
    "ascension_copies": {"1": 1, "2": 1, "3": 1, "4": 1, "5": 1},   # GDD §7.3 (0★ start)
    "cutscenes": {"tiers": [4, 5], "skip_after_s": 1.0, "setting": ["always", "new_units_only"]},
    "summon_skip": {"source": "pass_paid"},
}

BLESSING_COST_NOTE = "Blessings use blessings.json; costs there."

LOGIN = {"loop_days": 7, "miss_pauses": True, "days": [   # economy §11.2
    {"day": 1, "rewards": [{"item": "gold", "n": 50000}]},
    {"day": 2, "rewards": [{"item": "xp_scroll", "n": 20}]},
    {"day": 3, "rewards": [{"item": "offerings", "n": 5000}]},
    {"day": 4, "rewards": [{"item": "ore", "n": 100}]},
    {"day": 5, "rewards": [{"item": "dust", "n": 20}]},
    {"day": 6, "rewards": [{"item": "raid_ticket", "n": 1}]},
    {"day": 7, "rewards": [{"item": "offerings", "n": 30000}]},
], "fate_thread_daily": {"n": 1, "unlock": {"level": 30}}}

# Quest pools. GAP: economy §11.3 gives the rewards and examples; the counts are starting values.
QUESTS = {
    "daily": {"pick": 5, "pass_xp_each": 10, "bonus": [{"item": "offerings", "n": 5000}, {"item": "fate_thread", "n": 2}, {"item": "pass_xp", "n": 50}],
              "pool": [
                  {"id": "d_clear_acts", "key": "quest.clear_acts", "n": 3, "event": "story_act_cleared"},
                  {"id": "d_infinite", "key": "quest.infinite_wave", "n": 20, "event": "infinite_wave_reached", "unlock": {"chapter_cleared": 1}},
                  {"id": "d_summon", "key": "quest.summon", "n": 100, "event": "summon"},
                  {"id": "d_level", "key": "quest.level_unit", "n": 5, "event": "unit_level_up"},
                  {"id": "d_ults", "key": "quest.ultimates", "n": 10, "event": "manual_ult"},
                  {"id": "d_offline", "key": "quest.offline", "n": 1, "event": "offline_claimed"},
                  {"id": "d_fp", "key": "quest.friend_fp", "n": 3, "event": "fp_sent", "unlock": {"level": 6}},
                  {"id": "d_raid", "key": "quest.raid", "n": 1, "event": "raid_done", "unlock": {"chapter_cleared": 2}},
                  {"id": "d_legend", "key": "quest.legend", "n": 1, "event": "legend_cleared", "unlock": {"chapter_cleared": 1}},
              ]},
    "weekly": {"pick": 5, "pass_xp_each": 100,
               "bonus": [{"item": "offerings", "n": 50000}, {"item": "fate_thread", "n": 10}, {"item": "core", "n": 1}, {"item": "pass_xp", "n": 300}],
               "pool": [
                   {"id": "w_clear_acts", "key": "quest.clear_acts", "n": 25, "event": "story_act_cleared"},
                   {"id": "w_summon", "key": "quest.summon", "n": 2000, "event": "summon"},
                   {"id": "w_ults", "key": "quest.ultimates", "n": 100, "event": "manual_ult"},
                   {"id": "w_level", "key": "quest.level_unit", "n": 40, "event": "unit_level_up"},
                   {"id": "w_ascend", "key": "quest.ascend", "n": 1, "event": "unit_ascended", "unlock": {"level": 7}},
                   {"id": "w_raid", "key": "quest.raid", "n": 5, "event": "raid_done", "unlock": {"chapter_cleared": 2}},
                   {"id": "w_legend", "key": "quest.legend", "n": 10, "event": "legend_cleared", "unlock": {"chapter_cleared": 1}},
               ]},
    "rule": "No quest ever needs an ad or a purchase (GDD §9.9).",
}

# GAP: strings §13 item 4 expects achievements from C3. Starting set; Ichor 5–20 each,
# Fate Threads 5–10 per tier (economy §10.1, §11.8).
def _ach(aid, event, tiers, title=None):
    return {"id": aid, "name_key": f"achievement.{aid}.name", "event": event, "tiers": tiers, "title": title}
ACHIEVEMENTS = [
    _ach("first_steps", "story_act_cleared", [{"n": 10, "ichor": 5, "fate": 5}, {"n": 40, "ichor": 10, "fate": 10}], title="title.pilgrim"),
    _ach("summoner", "summon", [{"n": 1000, "ichor": 5, "fate": 5}, {"n": 10000, "ichor": 10, "fate": 5}, {"n": 100000, "ichor": 20, "fate": 10}], title="title.summoner"),
    _ach("god_seeker", "tier4_pulled", [{"n": 1, "ichor": 5, "fate": 5}, {"n": 8, "ichor": 10, "fate": 10}, {"n": 50, "ichor": 20, "fate": 10}]),
    _ach("titan_slayer", "boss_defeated", [{"n": 2, "ichor": 10, "fate": 5}, {"n": 8, "ichor": 20, "fate": 10}], title="title.titan_slayer"),
    _ach("endless", "infinite_best_wave", [{"n": 50, "ichor": 5, "fate": 5}, {"n": 200, "ichor": 10, "fate": 10}, {"n": 500, "ichor": 20, "fate": 10}]),
    _ach("raider", "raid_tier_reached", [{"n": 1, "ichor": 5, "fate": 5, "tier": "silver"}, {"n": 1, "ichor": 10, "fate": 10, "tier": "gold"}, {"n": 1, "ichor": 20, "fate": 10, "tier": "divine"}], title="title.raider"),
    _ach("evolver", "unit_evolved", [{"n": 1, "ichor": 5, "fate": 5}, {"n": 5, "ichor": 10, "fate": 10}, {"n": 13, "ichor": 20, "fate": 10}]),
    _ach("ascendant", "unit_max_ascension", [{"n": 1, "ichor": 5, "fate": 5}, {"n": 10, "ichor": 10, "fate": 10}]),
    _ach("chain_master", "chain_x4", [{"n": 1, "ichor": 10, "fate": 5}, {"n": 50, "ichor": 20, "fate": 10}], title="title.chain_master"),
    _ach("beast_keeper", "pet_hatched", [{"n": 10, "ichor": 5, "fate": 5}, {"n": 100, "ichor": 10, "fate": 10}]),
    _ach("blessed", "blessing_rolled_rarity", [{"n": 1, "ichor": 5, "fate": 5, "rarity": "legendary"}, {"n": 1, "ichor": 20, "fate": 10, "rarity": "mythic"}]),
    _ach("friend_of_gods", "fp_sent", [{"n": 50, "ichor": 5, "fate": 5}, {"n": 500, "ichor": 10, "fate": 10}]),
]

COLLECTION = {"counts": "unique_units_incl_evolved_limited_season_pets", "milestones": [   # economy §11.4
    {"at": 5, "rewards": [{"item": "offerings", "n": 10000}, {"item": "essence", "n": 500}]},
    {"at": 10, "rewards": [{"item": "offerings", "n": 20000}, {"item": "essence", "n": 1000}, {"item": "fate_thread", "n": 10}]},
    {"at": 15, "rewards": [{"item": "offerings", "n": 30000}, {"item": "essence", "n": 1500}, {"item": "frame", "id": "frame_collector"}]},
    {"at": 20, "rewards": [{"item": "offerings", "n": 50000}, {"item": "essence", "n": 2500}, {"item": "fate_thread", "n": 10}]},
    {"at": 25, "rewards": [{"item": "offerings", "n": 75000}, {"item": "essence", "n": 3500}, {"item": "title", "id": "title.curator"}]},
    {"at": 30, "rewards": [{"item": "offerings", "n": 100000}, {"item": "essence", "n": 5000}, {"item": "fate_thread", "n": 20}]},
], "myth_complete": [{"item": "offerings", "n": 50000}, {"item": "fate_thread", "n": 20}, {"item": "title", "id": "title.myth_keeper"}],
   "all_units": [{"item": "offerings", "n": 200000}, {"item": "essence", "n": 10000}, {"item": "frame", "id": "frame_pantheon"}]}

INVITES = {"both_on_chapter_cleared": 1, "reward": [{"item": "offerings", "n": 30000}], "code_window_days": 7, "max_rewarded": 10,
           "inviter_milestones": [{"at": 1, "rewards": [{"item": "offerings", "n": 20000}]}, {"at": 3, "rewards": [{"item": "offerings", "n": 50000}]},
                                  {"at": 5, "rewards": [{"item": "frame", "id": "frame_herald"}]},
                                  {"at": 10, "rewards": [{"item": "offerings", "n": 100000}, {"item": "title", "id": "title.herald"}]}],
           "anti_fraud": ["google_linked_both", "one_code_per_device", "no_self_invite"]}

def pass_tiers():
    """GAP: economy §11.3 gives ranges (5,000–50,000 Offerings per free tier, 600 Ichor across paid
    tiers, Fate Threads at 10/20/30/40). The tier-by-tier table is a starting layout."""
    tiers = []
    mats = ["ore", "xp_scroll", "dust", "gold"]
    for t in range(1, 51):
        free, paid = [], []
        if t == 50:
            free = [{"item": "unit", "id": "{season_unit}"}]
            paid = [{"item": "unit", "id": "{season_unit}", "shiny": True}]
        elif t % 10 == 0:
            free = [{"item": "fate_thread", "n": 10}, {"item": "offerings", "n": 50000}]
        elif t % 5 == 0:
            free = [{"item": "offerings", "n": 20000}]
        else:
            m = mats[t % 4]
            free = [{"item": m, "n": {"ore": 100, "xp_scroll": 20, "dust": 10, "gold": 50000}[m]}] if t % 2 else [{"item": "offerings", "n": 5000}]
        if t == 1:  paid = [{"item": "perk", "id": "speed_3x"}, {"item": "perk", "id": "summon_skip"}, {"item": "perk", "id": "market_perks"}]
        if t == 15: paid = [{"item": "frame", "id": "{season_frame}"}]
        if t == 30: paid = [{"item": "effect", "id": "{season_effect}"}]
        if t == 40: paid = [{"item": "skin", "id": "{season_skin}"}]
        if t in (5, 10, 20, 25, 35, 45): paid = paid + [{"item": "ichor", "n": 100}]
        tiers.append({"tier": t, "free": free, "paid": paid})
    return tiers

SEASONS = {"1": {"unit": "volva", "skin": "skin_loki_rune_bound", "frame": "frame_season1", "effect": "effect_season1",
                 "days": 42, "start": "launch", "music": "othrys_battle_loop"}}   # no separate event track at launch; events use their chapter loop

ITEMS = {   # strings §5; tradable = marketplace v1.2 (GDD §9.11)
    "offerings":   {"kind": "currency", "wall": "earned_or_bought", "tradable": False, "cap_daily": "economy.offerings.daily_cap_by_chapters_cleared"},
    "gold":        {"kind": "currency", "wall": "earned", "tradable": False},
    "ore":         {"kind": "material", "wall": "earned", "tradable": False},
    "xp_scroll":   {"kind": "material", "wall": "earned", "tradable": False},
    "essence":     {"kind": "currency", "wall": "earned", "tradable": False},
    "ichor":       {"kind": "currency", "wall": "premium", "tradable": False},
    "sigil":       {"kind": "material", "wall": "earned", "per_myth": True, "tradable": False},
    "relic":       {"kind": "material", "wall": "earned", "per_myth": True, "tradable": False},
    "crest":       {"kind": "material", "wall": "earned", "per_line": True, "tradable": True},
    "dust":        {"kind": "material", "wall": "earned", "tradable": False},
    "core":        {"kind": "material", "wall": "earned", "tradable": True},
    "event_relic": {"kind": "material", "wall": "earned", "per_event": True, "tradable": False},
    "fate_thread": {"kind": "material", "wall": "earned", "tradable": False},
    "beast_spirit":{"kind": "material", "wall": "earned", "tradable": False},
    "raid_ticket": {"kind": "material", "wall": "earned", "tradable": False, "hold_cap": 10},
    "event_points":{"kind": "currency", "wall": "earned", "per_event": True, "tradable": False},
    "fp":          {"kind": "currency", "wall": "earned", "tradable": False},
    "egg":         {"kind": "egg", "wall": "earned", "per_egg": True, "tradable": False},
    "pass_xp":     {"kind": "progress", "wall": "earned", "tradable": False},
}
MYTHS = {"greek": {"relic_key": "item.relic.greek", "relic_name": "Ambrosia"}, "norse": {"relic_key": "item.relic.norse", "relic_name": "Golden Apples"},
         "egyptian": {"relic_key": "item.relic.egyptian", "relic_name": "Scarab Amulets"}, "mesopotamian": {"relic_key": "item.relic.mesopotamian", "relic_name": "Tablets of Destiny"}}

UNLOCKS = [   # GDD §7.2. Owner 2026-12-13: systems unlock by Summoner level; each chapter's own content (Infinite, Legend Stages, Raid, eggs, Raid Tickets) stays on that chapter
    {"system": "combat", "at": "tutorial"}, {"system": "summon_x10", "at": "tutorial"}, {"system": "squad", "at": "tutorial"},
    {"system": "equip_best", "at": "tutorial"}, {"system": "leveling", "at": "tutorial"},
    {"system": "auto_next", "at": "tutorial"}, {"system": "auto_repeat", "at": "tutorial"},
    {"system": "summon_x100", "at": {"level": 3}}, {"system": "auto_summon", "at": {"level": 3}},
    {"system": "daily_quests", "at": {"level": 4}}, {"system": "rewarded_ads", "at": {"level": 4}},
    {"system": "shop", "at": {"level": 5}}, {"system": "pass", "at": {"level": 5}}, {"system": "newcomer_offer", "at": {"level": 5}},
    {"system": "social", "at": {"level": 6}}, {"system": "helper", "at": {"level": 6}},
    {"system": "chat", "at": {"level": 6}}, {"system": "google_link_prompt", "at": {"level": 6}},
    {"system": "world_chat_post", "at": {"level": 7}},
    {"system": "ascension", "at": {"level": 7}}, {"system": "auto_ult", "at": {"level": 7}},
    {"system": "altar", "at": {"level": 8}}, {"system": "skill_enhance", "at": {"level": 9}},
    {"system": "codex", "at": {"level": 10}}, {"system": "collection", "at": {"level": 10}},
    {"system": "evolution", "at": {"level": 12}},
    {"system": "blessings", "at": {"level": 30}},
    {"system": "events", "at": {"level": 40}}, {"system": "featured_shrine", "at": {"level": 42}},
    {"system": "leaderboards", "at": {"level": 50}, "version": "1.1"},
    {"system": "marketplace", "at": {"level": 50, "account_age_days": 7, "google_linked": True}, "version": "1.2"},
    # chapter content (realm modes and materials) stays on Story progress
    {"system": "infinite", "at": {"chapter_cleared": 1}, "per_chapter": True},
    {"system": "legend", "at": {"chapter_cleared": 1}, "per_chapter": True},
    {"system": "raid_tickets", "at": {"chapter_reached": 2}},
    {"system": "raid_1", "at": {"chapter_cleared": 2}}, {"system": "gear", "at": {"chapter_cleared": 2}},
    {"system": "eggs", "at": {"chapter_reached": 3}}, {"system": "pets", "at": {"chapter": 3, "act": 1}},
    {"system": "raid_2", "at": {"chapter_cleared": 4}},
]

PRODUCTS = [   # GDD §10; store ids for Play (C6 uses these)
    {"id": "pl_ad_free", "type": "non_consumable", "usd": 4.99, "grants": [{"item": "perk", "id": "ad_free"}]},
    {"id": "pl_pass_s1", "type": "non_consumable_seasonal", "usd": 4.99, "grants": [{"item": "pass_paid", "season": 1}]},
    {"id": "pl_newcomer", "type": "non_consumable", "usd": 1.99, "window_h": 72, "once": True,
     "grants": [{"item": "unit_choice", "tier": 4, "pool": "launch_gods", "paid_origin": True},
                {"item": "xp_scroll", "n": 500}, {"item": "gold", "n": 300000}, {"item": "ore", "n": 3000},
                {"item": "perk", "id": "speed_3x", "days": 3}, {"item": "frame", "id": "frame_laurel_summoner"}]},
    {"id": "pl_supporter", "type": "non_consumable", "usd": 2.99, "grants": [{"item": "frame", "id": "frame_founder"}, {"item": "title", "id": "title.founder"}, {"item": "ichor", "n": 200}]},  # GAP: Ichor amount
    {"id": "pl_ichor_60", "type": "consumable", "usd": 0.99, "grants": [{"item": "ichor", "n": 60}]},
    {"id": "pl_ichor_330", "type": "consumable", "usd": 4.99, "grants": [{"item": "ichor", "n": 330}]},
    {"id": "pl_ichor_700", "type": "consumable", "usd": 9.99, "grants": [{"item": "ichor", "n": 700}]},
    {"id": "pl_ichor_1500", "type": "consumable", "usd": 19.99, "grants": [{"item": "ichor", "n": 1500}]},
    # Offerings packs (owner 2026-12-13): direct cash, no purchase limit, outside the daily farming cap; hidden by region switch (C6 ff_offering_packs_<CC>)
    {"id": "pl_offerings_20k", "type": "consumable", "usd": 0.99, "region_switch": "ff_offering_packs", "grants": [{"item": "offerings", "n": 20000, "counts_toward_cap": False}]},
    {"id": "pl_offerings_110k", "type": "consumable", "usd": 4.99, "region_switch": "ff_offering_packs", "grants": [{"item": "offerings", "n": 110000, "counts_toward_cap": False}]},
    {"id": "pl_offerings_240k", "type": "consumable", "usd": 9.99, "region_switch": "ff_offering_packs", "grants": [{"item": "offerings", "n": 240000, "counts_toward_cap": False}]},
    {"id": "pl_offerings_500k", "type": "consumable", "usd": 19.99, "region_switch": "ff_offering_packs", "grants": [{"item": "offerings", "n": 500000, "counts_toward_cap": False}]},
    {"id": "pl_skin_zeus_storm_tyrant", "type": "non_consumable", "usd": 4.99, "ichor": 1000, "grants": [{"item": "skin", "id": "skin_zeus_storm_tyrant"}]},
    {"id": "pl_skin_thor_ragnarok", "type": "non_consumable", "usd": 4.99, "ichor": 1000, "grants": [{"item": "skin", "id": "skin_thor_ragnarok"}]},
    {"id": "pl_skin_ra_sun_forged", "type": "non_consumable", "usd": 2.99, "ichor": 600, "grants": [{"item": "skin", "id": "skin_ra_sun_forged"}]},
    {"id": "pl_skin_ishtar_queen_heaven", "type": "non_consumable", "usd": 2.99, "ichor": 600, "grants": [{"item": "skin", "id": "skin_ishtar_queen_heaven"}]},
]
SKINS = {   # GDD §9.9; GAP: per-skin prices inside the $1.99–4.99 / 400–1,000 Ichor range
    "skin_zeus_storm_tyrant": {"unit": "zeus", "fx_colour": "violet", "vfx_set": "skin_zeus_storm_tyrant"},
    "skin_thor_ragnarok": {"unit": "thor", "fx_colour": "red_orange", "vfx_set": "skin_thor_ragnarok"},
    "skin_ra_sun_forged": {"unit": "ra", "fx_colour": "molten_orange", "vfx_set": "skin_ra_sun_forged"},
    "skin_ishtar_queen_heaven": {"unit": "ishtar", "fx_colour": "lapis_gold", "vfx_set": "skin_ishtar_queen_heaven"},
    "skin_loki_rune_bound": {"unit": "loki", "fx_colour": "violet", "vfx_set": "skin_loki_rune_bound", "source": "pass_s1_paid"},
}

ADS = {   # economy §11.7
    "placements": {
        "offerings_2x": {"per_day": 3, "minutes": 30, "ad_free": "still_needs_ad"},
        "offline_2x": {"per_day": 1, "ad_free": "auto"},
        "extra_chest": {"per_day": 3, "minutes_of_best_wave": 30, "ad_free": "auto"},
        "revive": {"per": "act_or_run", "ad_free": "instant", "no_fill": "free"},
        "legend_attempt": {"per_day_per_line": 1, "ad_free": "auto"},
        "ore_2x": {"per_day": 2, "minutes": 30, "ad_free": "auto"},
    },
    "no_interstitials": True, "no_banners": True, "unlock": {"level": 4},
}

MARKET = {   # GDD §9.11, economy §11.9 (v1.2)
    "version": "1.2", "currency": "offerings",
    "fee": {"base": 0.05, "pass": 0.03}, "tax": {"base": 0.30, "pass": 0.20},
    "listings": {"base": 1, "pass": 10}, "purchases_per_day": 20, "listing_hours": 48, "relist_hold_days": 7,
    # Pricing (owner 2026-12-13): players set prices freely for each item's first 7 days on the market (open pricing),
    # then listings are capped to within band_pct of that item's average sale price (trimmed mean of the last 7 days).
    "pricing": {"open_days": 7, "min_sales_to_cap": 20, "band_pct": 20, "band_pct_range": [10, 20],
                "average": "trimmed_mean_7d", "trim": 0.10, "recalc": "daily",
                "floor": 1000, "ceiling": 1000000000},   # global sanity limits during open pricing (anti gifting / real-money trading)
    "gates": {"google_linked": True, "account_age_days": 7, "chapter_cleared": 2},
    "region_block_paid_items": ["BE", "NL", "BR_under18"],
    "unit_reset": {"level": 1, "ascension": 0, "form": "kept", "skills": 1, "blessing": None, "gear": "returned", "refund": None},
    "tradable": ["shiny_tier4", "shiny_tier5", "shiny_evolved", "shiny_season_unit", "raid_gear", "event_gear", "crest", "core", "pass_paid_cosmetic"],
}
