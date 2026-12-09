# Backend swap checklist

The app runs on mock data for everything except authentication. Each item
below names the mock to replace and what to check. Swapping a feature is one
line in `lib/core/di/injection_container.dart`: register a Dio data source
instead of the mock one.

## Already on the real API (Laravel, https://wecare.manfazy.com/api/v1)
- Login (email or phone), register with email code, refresh, logout,
  forgot and reset password.
- Verify against the real server: the response shapes, the 4-digit code
  length (`AppConfig.otpLength`), the `device_type` values, and that the
  push `token` sent at login is stored.

## Cases and home
- Replace `MockCasesDataSource` (`getCases`, `getCase`, `getImpactSummary`).
- Needs: list with filters (category, search, urgent), case details with
  updates, impact totals. Add case photos (the cards have no images yet).
- Case search currently runs on every change with a 350 ms delay.

## Donations
- Replace `MockDonationsDataSource` (`createDonation`, `getDonations`,
  `getDonation`).
- Replace the simulated gateway page with the real provider (external page
  that returns to the app) and remove the debug "Test outcome" picker.
- Mock donations do not change case totals. The server must.
- Donation ids: the app shows ids like `DN-2048`. Confirm what the server
  uses, because chats and notifications store them.

## Notifications
- Replace `MockNotificationsDataSource`. Needs: list, mark read, mark all
  read, dismiss, and the unread count.
- Push messages already work from the Firebase console. The server must
  send an FCM message with `notification` (title, body) and `data`:
  `type` (donation_confirmed, volunteer_accepted, urgent_case,
  case_update), `donation_id`, `case_id`, `reference`. All values are text.
- Needs an endpoint to update the device token when Firebase rotates it
  (the login `token` field only covers the first one).
- Notification preferences are stored on the phone only. Send them to the
  server or map them to push topics.

## Profile and account
- Replace `MockProfileDataSource` (`updateProfile`, `deleteAccount`).
- The saved session is not rewritten after editing the profile, so edits
  reset on restart. The real call must update the cached user.
- Account deletion is switched off by `AppConfig.allowAccountDeletion`
  (`--dart-define=ALLOW_ACCOUNT_DELETE=true`). Do not enable it on the only
  test account. The backend soft-deletes users and an admin can restore.
- Google Play requires in-app deletion and a web link for it.

## Assistant
- Replace `MockAssistantDataSource` (keyword matching). The real assistant
  should return the same kind of result: an intent plus parameters, or the
  reply text with a list of cards (type and id).
- Chats show cases and donations. Cards are saved as ids and reloaded when
  a chat opens, so they already show live data once the real cases and
  donations are connected. Still to do:
  - Reload cards each time a chat opens (today they use the data loaded
    earlier in the session).
  - Show a friendly "no longer available" card when a case or donation was
    deleted.
  - Check that the ids the assistant returns are the server's ids.
- Chats are stored encrypted on the phone (secure storage), latest 50.

## Before a public release
- Remove or lock the diagnostics screen (`/diagnostics`, shown in debug
  builds and after 7 taps on the version).
- Printing the FCM token is wrapped in `kDebugMode` and is excluded from
  release builds.
- Replace the placeholder Terms, Privacy and Help texts and the help email.
- Replace the test base URL if the live server changes
  (`--dart-define=API_BASE_URL=...`).
- Release signing, store listing, privacy policy link and the account
  deletion web link.