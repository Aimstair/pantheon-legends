/// Local preview data for the login-rewards modal (ui-spec §6.17, mockup
/// 13) and the system screens (ui-spec §6.1, mockups 30 and 31).
///
/// Daily-login claims and the version check are server-owned (C4, ui-spec
/// §6.1 "Update check"); until the cloud (M6) is approved the modals show
/// this sample state. Nothing here is saved.
library;

/// Today's day in the 7-day loop (mockup 13: days 1–2 claimed, day 3 today).
const previewLoginDay = 3;

/// Sample versions for the update modals (mockups 30, 31).
const previewInstalledVersion = '1.0.0';
const previewLatestVersion = '1.1.0';
