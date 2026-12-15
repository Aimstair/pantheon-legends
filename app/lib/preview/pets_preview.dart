/// Local preview data for Bag › Pets (ui-spec §6.4, mockup 25).
///
/// The save model has no pets yet and egg hatches are server-owned (C4), so
/// the tab shows these sample pets, built on the real pets.json ids. Nothing
/// here is saved; Equip, Level up, Ascend, Lock, Hatch and Sell show the
/// offline toast. Replace with the save's pet list when pets ship.
library;

/// One owned pet: which pet, its level and Ascension stars, and its order
/// of arrival (for "Newest").
typedef PreviewPet = ({int iid, String petId, int level, int stars});

/// Mockup 25's fourteen pets, in its order.
const previewPets = <PreviewPet>[
  (iid: 1, petId: 'bennu', level: 1, stars: 1),
  (iid: 2, petId: 'bennu', level: 1, stars: 1),
  (iid: 3, petId: 'pegasus', level: 12, stars: 2),
  (iid: 4, petId: 'cerberus', level: 8, stars: 1),
  (iid: 5, petId: 'sleipnir', level: 5, stars: 1),
  (iid: 6, petId: 'cerberus', level: 3, stars: 1),
  (iid: 7, petId: 'pegasus', level: 1, stars: 1),
  (iid: 8, petId: 'sleipnir', level: 1, stars: 1),
  (iid: 9, petId: 'scarab', level: 20, stars: 2),
  (iid: 10, petId: 'ravens', level: 15, stars: 3),
  (iid: 11, petId: 'scarab', level: 1, stars: 1),
  (iid: 12, petId: 'ravens', level: 1, stars: 1),
  (iid: 13, petId: 'scarab', level: 1, stars: 1),
  (iid: 14, petId: 'ravens', level: 1, stars: 1),
];

/// The pet selected when the tab opens (mockup 25: the Lv 12 Pegasus Foal).
const previewSelectedPet = 3;

/// Amduat Eggs waiting to hatch (sample).
const previewEggs = 2;
