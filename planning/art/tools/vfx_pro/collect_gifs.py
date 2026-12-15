"""Collect every finished attack preview into art/wip/vfx_pro2/ingame_gifs/, numbered by tier; ultimates in Ultimates/."""
import shutil, os, json
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '../../..'))
W = ROOT + '/art/wip/vfx_pro2'; OUT = W + '/ingame_gifs'; G = W + '/gif'
TIER = {5: 'Primordial', 4: 'God', 3: 'Demigod', 2: 'Hero', 1: 'Mortal'}
U = {x['id']: x for x in json.load(open(ROOT + '/data/units.json'))['units']}
NAME = {'kronos':'Kronos','apep':'Apep','tiamat':'Tiamat','ymir':'Ymir','zeus':'Zeus','thor':'Thor','ra':'Ra','athena':'Athena','loki':'Loki','anubis':'Anubis',
 'ishtar':'Ishtar','marduk':'Marduk','heracles_ascended':'Heracles Ascended','sphinx_great':'Great Sphinx','gilgamesh_king':'Gilgamesh King','valkyrie_queen':'Valkyrie Queen',
 'perseus_slayer':'Perseus Gorgon-Slayer','heracles':'Heracles','perseus':'Perseus','valkyrie':'Valkyrie','sphinx':'Sphinx','gilgamesh':'Gilgamesh',
 'hoplite_colossus':'Bronze Colossus','shieldmaiden_warlord':'Einherjar Warlord','volva':'Volva','medjay_sunblessed':'Medjay Sun-Blessed','priestess_oracle':'Oracle of the Ziggurat',
 'hoplite_champion':'Spartan Champion','shieldmaiden_jarl':'Shield-Jarl','sigurd':'Sigurd','medjay_captain':'Medjay Captain','setne':'Setne','enkidu':'Enkidu',
 'priestess_high':'High Priestess','odysseus':'Odysseus','hoplite':'Hoplite','shieldmaiden':'Shieldmaiden','medjay':'Medjay','priestess':'Priestess'}
SRC = {'tiamat': 'proj_tiamat_serpent_group.gif', 'thor': '../thor_pro_ingame_noscatter.gif', 'ra': '../ra_pro_ingame_noscatter.gif',
       'heracles_ascended': 'evo_heracles_ascended.gif', 'sphinx_great': 'evo_great_sphinx.gif', 'gilgamesh_king': 'evo_gilgamesh_king.gif',
       'valkyrie_queen': 'evo_valkyrie_queen.gif', 'perseus_slayer': 'evo_gorgon_slayer.gif', 'hoplite_colossus': 'evo_bronze_colossus.gif',
       'shieldmaiden_warlord': 'evo_einherjar_warlord.gif', 'hoplite_champion': 'evo_spartan_champion.gif', 'shieldmaiden_jarl': 'evo_shield_jarl.gif',
       'ymir': 'fx_ymir_roar.gif'}
ULT = {'ult_star_rain': 'Ishtar - Star Rain', 'ult_solar_flare': 'Ra - Solar Flare', 'ult_scythe_ages': 'Kronos - Scythe of Ages',
       'ult_rime_wrath': "Ymir - Rime-Giant's Wrath", 'ult_primordial_flood': 'Tiamat - Primordial Flood', 'ult_gorgoneion': 'Athena - Gorgoneion',
       'ult_medusa_gaze': "Perseus Gorgon-Slayer - Medusa's Gaze", 'ult_loki_mischief': 'Loki - Mischief', 'ult_thunderstrike': 'Thor - Thunderstrike',
       'ult_ride_valkyries_queen': 'Valkyrie Queen - Ride of the Valkyries', 'ult_walls_uruk': 'Gilgamesh King - Walls of Uruk',
       'ult_four_winds': 'Marduk - Four Winds', 'ult_einherjar_charge': 'Einherjar Warlord - Einherjar Charge',
       'ult_ride_valkyries': 'Valkyrie - Ride of the Valkyries', 'ult_book_thoth': 'Setne - Book of Thoth'}
HITS = {'ult_gorgoneion': 'front row', 'ult_einherjar_charge': 'front row', 'ult_ride_valkyries': '3 enemies', 'ult_ride_valkyries_queen': '3 enemies'}
def src(k):
    if k in SRC: return SRC[k]
    v = U[k]['skills']['basic']['vfx']; return v + '.gif'
if os.path.isdir(OUT): shutil.rmtree(OUT)
os.makedirs(OUT + '/Ultimates'); done, missing = 0, []
for k in sorted(U, key=lambda k: (-U[k]['tier'], NAME[k])):
    p = os.path.join(G, src(k))
    if not os.path.exists(p): missing.append(NAME[k]); continue
    done += 1; shutil.copy(p, os.path.join(OUT, '%02d %s - %s.gif' % (done, TIER[U[k]['tier']], NAME[k])))
for u, n in ULT.items():
    p = os.path.join(G, u + '.gif')
    if os.path.exists(p): shutil.copy(p, os.path.join(OUT, 'Ultimates', 'Ultimate - %s (hits %s).gif' % (n, HITS.get(u, 'all enemies'))))
print(done, 'basic attacks; missing:', missing, '| ultimates:', os.listdir(OUT + '/Ultimates'))
