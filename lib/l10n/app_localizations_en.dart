// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Screw Calculator';

  @override
  String get next => 'Next';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get ok => 'OK';

  @override
  String get skip => 'Skip';

  @override
  String get close => 'Close';

  @override
  String get share => 'Share';

  @override
  String get chooseGameMode => 'Choose game mode';

  @override
  String get modeClassic => 'Classic\n ( Solo )';

  @override
  String get modeFriends => 'Teams\n ( Pairs )';

  @override
  String get unfinishedGameTitle => 'Unfinished game';

  @override
  String get unfinishedGameBody => 'You have an unfinished game. Continue it?';

  @override
  String get startNewGame => 'Start a new game';

  @override
  String get resume => 'Resume';

  @override
  String get pressBackAgain => 'Press back again to exit';

  @override
  String get chooseNumberOfPlayers => 'Choose number of players';

  @override
  String get chooseNumberOfTeams => 'Choose number of teams';

  @override
  String enterPlayerNameN(int n) {
    return 'Enter player $n name';
  }

  @override
  String get enterPlayerName => 'Enter player name';

  @override
  String get teamFirst => 'Team 1';

  @override
  String get teamSecond => 'Team 2';

  @override
  String get teamThird => 'Team 3';

  @override
  String get teamFourth => 'Team 4';

  @override
  String get recentPlayers => 'Recent players';

  @override
  String get results => 'Results';

  @override
  String get warning => 'Warning';

  @override
  String get confirmResetRound => 'Do you want to restart the game?';

  @override
  String get gameOver => 'Game over';

  @override
  String winnerLabel(String names) {
    return '👑 Winner: $names';
  }

  @override
  String loserLabel(String names) {
    return '😅 Loser: $names';
  }

  @override
  String get andJoin => ' & ';

  @override
  String get roundsFinished => 'All rounds finished';

  @override
  String roundNumber(int n) {
    return 'Round $n';
  }

  @override
  String get undo => 'Undo';

  @override
  String get saveHint => 'You can save this game and continue it later';

  @override
  String get saveResult => 'Save result';

  @override
  String get resetRound => 'Restart game';

  @override
  String get shareResult => 'Share result';

  @override
  String get shareNeed4 => 'Enter at least 4 rounds to share the results';

  @override
  String get shareText =>
      '📸 Check out my result! From the Screw Calculator app';

  @override
  String get previewTitle => '📸 Image preview';

  @override
  String teamTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get shareCardTitle => 'Game result';

  @override
  String scoreDialogEdit(String name) {
    return 'Edit the last score of $name';
  }

  @override
  String scoreDialogAdd(String name) {
    return 'Add $name\'s score for this round';
  }

  @override
  String get times2 => ' 2 x Calculate ';

  @override
  String get times4 => ' 4 x Calculate ';

  @override
  String get screwZero => ' Screw (0) ';

  @override
  String get cannotEditWarning => 'Careful: this score can no longer be edited';

  @override
  String get roundSaved => 'Game saved';

  @override
  String get roundSaveFailed => 'Could not save the game';

  @override
  String get statsTitle => 'Player statistics';

  @override
  String get statsLoadError => 'Could not load statistics';

  @override
  String get statsEmpty =>
      'No statistics yet.\nFinish a game and save it from the results screen to see it here.';

  @override
  String get bestWinRate => 'Best win rate';

  @override
  String get mostLosses => 'Most losses';

  @override
  String get winRate => 'Win rate';

  @override
  String get played => 'Played';

  @override
  String get wins => 'Wins';

  @override
  String get lossesLabel => 'Losses';

  @override
  String get avgScore => 'Avg. score';

  @override
  String winRateSemantics(String name, int percent) {
    return '$name: win rate $percent percent';
  }

  @override
  String get onb1Title => 'Score your Screw games easily';

  @override
  String get onb1Body =>
      'Pick a mode: classic solo or teams (pairs), enter the players and start.';

  @override
  String get onb2Title => 'Record every round in a tap';

  @override
  String get onb2Body =>
      'Enter each player\'s score, multiply by 2 or 4 when needed, and undo any mistake with the \"Undo\" button. Lowest score wins.';

  @override
  String get onb3Title => 'Your game is saved, your stats are ready';

  @override
  String get onb3Body =>
      'The current game is saved automatically so you can continue later, track win rates and share the result as a neat image.';

  @override
  String get startPlaying => 'Start playing';

  @override
  String get prayerTimes => 'Prayer times';

  @override
  String get notifications => 'Notifications';

  @override
  String get rules => 'Game rules';

  @override
  String get history => 'Previous games';

  @override
  String get statsMenu => 'Player statistics';

  @override
  String get video => 'How-to-play video';

  @override
  String get sharedResults => 'Others\' shared results';

  @override
  String get publicChat => 'Public chat';

  @override
  String get blockedUsers => 'Blocked users';

  @override
  String get rateUs => 'Rate us';

  @override
  String get language => 'العربية';

  @override
  String get enterYourData => 'Enter your details';

  @override
  String get firstNameHint => 'First name';

  @override
  String get nameLabel => 'Name';

  @override
  String get phoneLabel => 'Mobile number';

  @override
  String get cityHint => 'City or governorate';

  @override
  String get cityLabel => 'City';

  @override
  String get chatUnavailableTitle => 'Unavailable';

  @override
  String get chatUnavailableBody => 'Chat is currently unavailable';

  @override
  String get dontLetGameDistract =>
      '🌙 Don\'t let the game distract you from prayer 🌙';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get noSpecialChars => 'Must not contain special characters';

  @override
  String get invalidPhone => 'Enter a valid mobile number';

  @override
  String get nameTooShort => 'Name is too short';

  @override
  String get nameTooLong => 'Text is too long';

  @override
  String get textTooShort => 'Text is too short';

  @override
  String get reportMessage => 'Report message';

  @override
  String blockUserN(String name) {
    return 'Block $name';
  }

  @override
  String get userExistsInvalidCity =>
      'This data is already registered. Please enter the city exactly as registered before.';

  @override
  String get userExistsPhone =>
      'This phone number is already registered. Please enter the name and city as registered before.';

  @override
  String get userExistsName =>
      'This name is already registered. Enter your phone number and city if you registered before, or choose another name.';

  @override
  String get historyTitle => 'Previous games';

  @override
  String get historyEmpty => 'No previous games';

  @override
  String gameN(int n) {
    return 'Game $n';
  }

  @override
  String lowestScoreWinner(String name) {
    return '($name) has the lowest score';
  }

  @override
  String get clearAllWarning => 'All records will be deleted';

  @override
  String deleteGameWarning(int n) {
    return 'Game $n will be deleted';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications right now';

  @override
  String get notificationHidden => ' ✅ Notification hidden ';

  @override
  String get deleteNotificationQuestion => 'Delete this notification?';

  @override
  String get videoTitle => 'Game rules video';

  @override
  String get sharedTitle => 'Shared results';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get deletedSuccessfully => 'Deleted successfully ✓';

  @override
  String get allResultsShown => 'All results shown';

  @override
  String get confirmDelete => 'Confirm delete';

  @override
  String get confirmDeleteShare =>
      'Are you sure you want to delete this share?';

  @override
  String get delete => 'Delete';

  @override
  String get noSharesYet => 'No shares yet';

  @override
  String get forceUpdateTitle => 'Update required';

  @override
  String forceUpdateBody(String version) {
    return 'Please update the app to version $version to keep using all features.';
  }

  @override
  String get updateNow => 'Update now';

  @override
  String newVersionAvailable(String version) {
    return 'A new version ($version) is available 🎉\nTry the latest features now!';
  }

  @override
  String get update => 'Update';

  @override
  String get splashSalawat => 'Send blessings upon the Prophet ﷺ';

  @override
  String get reminderTitle => 'Time for a Screw game! 🃏';

  @override
  String get reminderBody =>
      'Gather your friends for a round and score it in the app.';

  @override
  String get reminderEnabled => 'Weekly reminder enabled (Fridays 8 PM)';

  @override
  String get reminderDisabled => 'Weekly reminder disabled';

  @override
  String get reminderPermission =>
      'Please enable notifications in device settings first';

  @override
  String get tournamentMenu => 'Friends tournament';

  @override
  String get tournamentTitle => 'Friends tournament';

  @override
  String get tournamentNameLabel => 'Tournament name';

  @override
  String get tournamentPlayersLabel => 'Players';

  @override
  String get tournamentPlayersHint =>
      'Type names separated by commas (2 to 8 players)';

  @override
  String get tournamentStart => 'Start tournament';

  @override
  String get tournamentInvalidPlayers =>
      'Enter 2 to 8 players with different names';

  @override
  String get tournamentAddGame => 'Add a game result';

  @override
  String tournamentGameResultTitle(int n) {
    return 'Game $n result';
  }

  @override
  String get tournamentSave => 'Save';

  @override
  String get tournamentRemoveLast => 'Remove last game';

  @override
  String get tournamentEnd => 'End tournament';

  @override
  String get tournamentEndConfirm =>
      'The tournament and its results will be deleted. Sure?';

  @override
  String get tournamentPoints => 'pts';

  @override
  String get tournamentRulesNote =>
      'In each game: lowest score gets 3 points, second 2, third 1.';

  @override
  String tournamentGamesPlayed(int n) {
    return 'Games played: $n';
  }

  @override
  String get tournamentInvalidScore => 'Enter a valid number';

  @override
  String addScoreSemantic(String name) {
    return 'Add score for $name';
  }

  @override
  String editScoreSemantic(String name) {
    return 'Edit last score of $name';
  }

  @override
  String scoreSheetAddTitle(String name, int round) {
    return '$name · Round $round';
  }

  @override
  String scoreSheetEditTitle(String name, int round) {
    return 'Edit $name · Round $round';
  }

  @override
  String get pickYourCards => 'Pick your cards';

  @override
  String get orTypeScore => 'Or type the score directly';

  @override
  String get cardsTotal => 'Total';

  @override
  String get clearCards => 'Clear';

  @override
  String get removeLastCard => 'Remove last card';

  @override
  String get addScore => 'Add';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get multiplyBy2 => '×2 Double';

  @override
  String get multiplyBy4 => '×4 Final round';

  @override
  String get screwZeroShort => 'Screw (0)';

  @override
  String get cardPower => 'Power';

  @override
  String get cardPlus20 => '+20';

  @override
  String get cardScrollGreen => 'Green scroll';

  @override
  String get cardScrollRed => 'Red scroll';

  @override
  String get editsLogTitle => 'Edit log';

  @override
  String editsLogEntry(
    String name,
    int round,
    String oldValue,
    String newValue,
  ) {
    return '$name · Round $round: $oldValue → $newValue';
  }

  @override
  String get editsLogEmpty => 'No edits';

  @override
  String editsCount(int n) {
    return 'Edits ($n)';
  }

  @override
  String get tapScoreToEdit => 'Tap any score to edit it';

  @override
  String get rulesTitle => 'Game rules';

  @override
  String get rulesSearchHint => 'Search rules and cards';

  @override
  String get rulesNoResults => 'No matching results';

  @override
  String get rulesFilterAll => 'All';

  @override
  String get rulesCatBasics => 'Basics';

  @override
  String get rulesCatPower => 'Power cards';

  @override
  String get rulesCatOscar => 'Oscar cards';

  @override
  String get rulesCatRamadan => 'Ramadan cards';

  @override
  String get rulesCatTeams => 'Teams mode';

  @override
  String get rulesCatGoal => 'Goal';

  @override
  String get powerCardsTitle => 'Special cards';

  @override
  String get powerCardsTooltip => 'Cards reference';

  @override
  String get inviteFriend => 'Invite a friend';

  @override
  String inviteText(String link) {
    return 'Try “Screw Calculator” 🃏 — score your Screw games easily and fast!\n$link';
  }

  @override
  String shareTextWithLink(String link) {
    return '📸 Check out my result! From the Screw Calculator app\n$link';
  }

  @override
  String get shareCardDownload => 'Get the app on Google Play';

  @override
  String get drawerSectionPlay => 'Play';

  @override
  String get drawerSectionCommunity => 'Community';

  @override
  String get drawerSectionTools => 'Tools';

  @override
  String get drawerSectionSettings => 'Settings';

  @override
  String get weeklyReminderLabel => 'Weekly game reminder';

  @override
  String get weeklyReminderSub => 'Every Friday 8 PM';

  @override
  String get toggleThemeTooltip => 'Toggle light/dark mode';

  @override
  String get toggleLanguageTooltip => 'Change language';

  @override
  String get version => 'Version';

  @override
  String get heroTagline => 'Score your game easily and fast';

  @override
  String get modeClassicTitle => 'Classic';

  @override
  String get modeClassicDesc => 'Every player for themselves (2–12 players)';

  @override
  String get modeFriendsTitle => 'Teams';

  @override
  String get modeFriendsDesc => 'Teams of two (up to 4 teams)';

  @override
  String roundOfFive(int n) {
    return 'Round $n of 5';
  }

  @override
  String get moreAppsTitle => 'More apps from MegTech';

  @override
  String get moreAppsGet => 'Get';

  @override
  String get moreAppsAll => 'All our apps';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutDeveloperTitle => 'Developer';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutAppTitle => 'What is Screw Calculator?';

  @override
  String get aboutAppBody =>
      'Screw Calculator keeps score while you play, no pen and paper needed: Classic (every player for themselves) or Partners mode. It saves your game history, shows player stats, and lets you run a tournament with your friends.';

  @override
  String aboutDeveloperBody(String brand) {
    return 'Screw Calculator is made by $brand, an independent developer building Arabic games and apps. Everything is calculated on your phone, and your game history stays with you.';
  }

  @override
  String get aboutWhatsApp => 'Message me on WhatsApp';

  @override
  String get aboutWhatsAppHint => 'A problem, a question, or any idea';

  @override
  String aboutWhatsAppMessage(String version) {
    return 'Hi, about the Screw Calculator app (version $version):';
  }

  @override
  String get aboutSuggest => 'Suggest an idea';

  @override
  String get aboutSuggestHint => 'A feature you\'d like to see? Send it over';

  @override
  String get aboutSuggestMessage => 'Hi, I have an idea for Screw Calculator:';

  @override
  String get aboutOpenFailed =>
      'Couldn\'t open WhatsApp. The number was copied.';

  @override
  String get aboutContact => 'Contact us';

  @override
  String get aboutEmailCopied => 'Email copied';

  @override
  String get aboutRate => 'Rate Screw Calculator on the store';

  @override
  String get aboutRateHint =>
      'If you like the app, your rating helps others find it';

  @override
  String get aboutShare => 'Share the app with friends';

  @override
  String get aboutLicenses => 'Open-source licenses';

  @override
  String get aboutFooter =>
      'Your suggestions make the app better. Send them our way.';

  @override
  String get aboutMadeBy => 'by';

  @override
  String get titlesHeader => 'Titles';

  @override
  String get titleKing => 'Screw King';

  @override
  String titleKingDetail(int count) {
    return 'Won $count times';
  }

  @override
  String get titleBiggestScrew => 'Biggest Screw';

  @override
  String get titleCleanestGame => 'Cleanest game';

  @override
  String get titleMostGames => 'Table regular';

  @override
  String titlePointsDetail(int points) {
    return '$points points';
  }

  @override
  String titleGamesDetail(int count) {
    return 'Played $count games';
  }

  @override
  String shareCardWinner(String names) {
    return '🏆 Winner: $names';
  }

  @override
  String shareResultMessage(String link) {
    return '🃏 Our game result on Screw Calculator! Keep score yourselves too:\n$link';
  }

  @override
  String get shareResultNow => 'Send the result to friends';

  @override
  String get rematch => 'Same players again';

  @override
  String get chatDeleteAccount => 'Delete my account';

  @override
  String get chatDeleteAccountTitle => 'Delete your chat account?';

  @override
  String get chatDeleteAccountBody =>
      'We\'ll permanently delete your account and all your chat messages and images. This can\'t be undone. You can register again anytime.';

  @override
  String get chatDeleteAccountConfirm => 'Delete';

  @override
  String get chatAccountDeleted =>
      'Your chat account and messages were deleted';

  @override
  String get chatDeleteAccountFailed =>
      'Couldn\'t delete the account. Check your connection and try again.';

  @override
  String get liveStart => 'Let friends follow live';

  @override
  String liveOnAir(String code) {
    return 'Live · $code';
  }

  @override
  String get liveStartFailed =>
      'Couldn\'t start live. Check your connection and try again.';

  @override
  String get liveHostTitle => 'Game is live';

  @override
  String get liveHostHint =>
      'Friends open “Follow a live game” from the menu and scan or type this code';

  @override
  String get liveCodeCopied => 'Code copied';

  @override
  String get liveShareCode => 'Send the code';

  @override
  String liveShareText(String code, String link) {
    return 'Follow our game live on Screw Calculator 🃏\nOpen “Follow a live game” and enter: $code\nDon\'t have the app? $link';
  }

  @override
  String get liveStop => 'Stop live';

  @override
  String get liveJoinTitle => 'Follow a live game';

  @override
  String get liveJoinHint =>
      'Type the code shown on your friend\'s phone, or scan its QR, and watch the score update.';

  @override
  String get liveJoinButton => 'Follow';

  @override
  String get liveScanButton => 'Scan QR';

  @override
  String get liveCodeInvalid => 'The code is 6 letters and digits, like ABC234';

  @override
  String get liveScanTitle => 'Scan the game code';

  @override
  String get liveScanHint =>
      'Point the camera at the QR on your friend\'s phone';

  @override
  String get liveScanError =>
      'Couldn\'t open the camera. Allow camera access or type the code.';

  @override
  String liveViewerTitle(String code) {
    return 'Live · $code';
  }

  @override
  String liveRound(int n) {
    return 'Round $n of 5';
  }

  @override
  String get liveFinished => 'All rounds played';

  @override
  String get liveEnded => 'The host stopped the live game';

  @override
  String get liveNotFound =>
      'No live game with this code. Check the code, or the game may have ended.';

  @override
  String get liveLoadError =>
      'Couldn\'t reach the game. Check your connection.';

  @override
  String get aboutPrivacy => 'Privacy policy';

  @override
  String get seasonIconTitle => 'Seasonal icon';

  @override
  String get seasonIconSubtitle =>
      'The app icon dresses up for Ramadan and Eid';

  @override
  String seasonCountdown(String greeting, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$greeting · $_temp0';
  }

  @override
  String get promoInstall => 'Install';
}
