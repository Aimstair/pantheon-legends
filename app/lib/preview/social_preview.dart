/// Local preview data for the Social screen (ui-spec §6.12, mockup 18).
///
/// The cloud (M6) is not approved yet, so friends, requests and the
/// recommended list are sample players (the mockup's examples, "player
/// names are examples"). Nothing here is saved or sent anywhere; the screen
/// shows it so the layout can be checked on a phone. Replace with the
/// social service's data in M6.
library;

/// One player row: name, level, Power, lent Support unit and when they were
/// last online (null = online now).
typedef PreviewPlayer = ({
  String name,
  int level,
  int power,
  String avatar,
  String supportUnit,
  int supportLevel,
  int? lastSeenHours,
});

/// What the Social screen shows.
class SocialPreview {
  const SocialPreview({
    required this.friendCode,
    required this.friendCap,
    required this.friendshipPoints,
    required this.lentToday,
    required this.supportUnit,
    required this.supportLevel,
    required this.friends,
    required this.requests,
    required this.recommended,
  });

  /// The player's friend code (sample).
  final String friendCode;

  /// The friend list cap. Sample until the data names it (Q51).
  final int friendCap;
  final int friendshipPoints;
  final int lentToday;
  final String supportUnit;
  final int supportLevel;
  final List<PreviewPlayer> friends;
  final List<PreviewPlayer> requests;
  final List<PreviewPlayer> recommended;

  /// Friends sorted by last online, online first.
  List<PreviewPlayer> get sortedFriends => [...friends]
    ..sort((a, b) => (a.lastSeenHours ?? -1).compareTo(b.lastSeenHours ?? -1));
}

/// The preview set: mockup 18's five friends first, then more sample rows so
/// the list scrolls.
const socialPreview = SocialPreview(
  friendCode: 'PL-7K2Q-9MXA',
  friendCap: 50,
  friendshipPoints: 180,
  lentToday: 7,
  supportUnit: 'zeus',
  supportLevel: 32,
  friends: [
    (
      name: 'Nyx_Wanderer',
      level: 48,
      power: 61400,
      avatar: 'av_zeus_50',
      supportUnit: 'zeus',
      supportLevel: 44,
      lastSeenHours: null,
    ),
    (
      name: 'Thalassa',
      level: 41,
      power: 52000,
      avatar: 'av_hop_50',
      supportUnit: 'hoplite',
      supportLevel: 45,
      lastSeenHours: null,
    ),
    (
      name: 'IronHoplite',
      level: 39,
      power: 47700,
      avatar: 'av_sil1_50',
      supportUnit: 'valkyrie',
      supportLevel: 38,
      lastSeenHours: 3,
    ),
    (
      name: 'Sekhmet88',
      level: 36,
      power: 40900,
      avatar: 'av_sil2_50',
      supportUnit: 'sphinx',
      supportLevel: 35,
      lastSeenHours: 3,
    ),
    (
      name: 'Lugalbanda',
      level: 30,
      power: 33100,
      avatar: 'av_sil3_50',
      supportUnit: 'enkidu',
      supportLevel: 30,
      lastSeenHours: 3,
    ),
    (
      name: 'RuneSinger',
      level: 28,
      power: 29800,
      avatar: 'av_sil1_50',
      supportUnit: 'shieldmaiden',
      supportLevel: 28,
      lastSeenHours: 5,
    ),
    (
      name: 'Ankh_Bearer',
      level: 27,
      power: 27400,
      avatar: 'av_sil2_50',
      supportUnit: 'medjay',
      supportLevel: 26,
      lastSeenHours: 8,
    ),
    (
      name: 'Ziggurat',
      level: 25,
      power: 24100,
      avatar: 'av_sil3_50',
      supportUnit: 'gilgamesh',
      supportLevel: 24,
      lastSeenHours: 12,
    ),
    (
      name: 'OwlEyed',
      level: 22,
      power: 20900,
      avatar: 'av_sil1_50',
      supportUnit: 'priestess',
      supportLevel: 22,
      lastSeenHours: 20,
    ),
    (
      name: 'Bifrost',
      level: 20,
      power: 18200,
      avatar: 'av_sil2_50',
      supportUnit: 'valkyrie',
      supportLevel: 20,
      lastSeenHours: 26,
    ),
    (
      name: 'Papyrus',
      level: 18,
      power: 15600,
      avatar: 'av_sil3_50',
      supportUnit: 'sphinx',
      supportLevel: 18,
      lastSeenHours: 40,
    ),
    (
      name: 'Laurel',
      level: 15,
      power: 12300,
      avatar: 'av_sil1_50',
      supportUnit: 'hoplite',
      supportLevel: 15,
      lastSeenHours: 70,
    ),
  ],
  requests: [
    (
      name: 'StormCaller',
      level: 33,
      power: 36400,
      avatar: 'av_sil2_50',
      supportUnit: 'thor',
      supportLevel: 30,
      lastSeenHours: null,
    ),
    (
      name: 'Nefer',
      level: 24,
      power: 22800,
      avatar: 'av_sil3_50',
      supportUnit: 'medjay',
      supportLevel: 24,
      lastSeenHours: 2,
    ),
  ],
  recommended: [
    (
      name: 'Odyssey_7',
      level: 26,
      power: 26100,
      avatar: 'av_sil1_50',
      supportUnit: 'odysseus',
      supportLevel: 26,
      lastSeenHours: null,
    ),
    (
      name: 'Valhalla',
      level: 24,
      power: 23500,
      avatar: 'av_sil2_50',
      supportUnit: 'valkyrie',
      supportLevel: 23,
      lastSeenHours: null,
    ),
    (
      name: 'Enlil',
      level: 23,
      power: 21900,
      avatar: 'av_sil3_50',
      supportUnit: 'enkidu',
      supportLevel: 22,
      lastSeenHours: 1,
    ),
    (
      name: 'Heron',
      level: 21,
      power: 19700,
      avatar: 'av_hop_50',
      supportUnit: 'hoplite',
      supportLevel: 21,
      lastSeenHours: 4,
    ),
  ],
);
