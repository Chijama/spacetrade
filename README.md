# TapPay

A Flutter build of three connected TapPay journeys from the Figma designs:
**Login → Wallet dashboard → TapTag transfer**. Every backend call is a mock
with simulated latency. No real money or credentials are involved.

Target: Android (emulator or device). Built on Windows, so iOS is untested.

## Run

```
flutter pub get
flutter run
flutter test
```

Flutter 3.44 / Dart 3.12. Debug builds open inside Device Preview, so layouts
can be checked across screen sizes. Release builds don't include it.

## Demo cheat sheet

| What | Value |
|---|---|
| Login | `jimmy@tappay.app` / `password123` (anything else shows "Incorrect email or password") |
| Transfer PIN | `1234` |
| TapTags that exist | `johndoe`, `eunice`, `rafiu`, `chidera`, `tunde`, `amaka`, `wanjiru`, `kwame`, `fatima`, `ifeoma` (`@` and case are ignored) |
| Always-failing recipient | `frozen` (exists, but every transfer to it is refused) |
| Unknown recipient | any other tag, e.g. `nobody` |
| Fee | 1% of the amount, capped at 10.00 |
| Starting balances | NGN 6,000,000.00, USD 12,500.00 (one "Salary" transaction), GBP, EUR and KES with small balances |
| Add Money | Demo top-up: adds a random 1.00–500.99 to the selected wallet, to show the balance and home widget changing (a funding journey is out of scope) |

Failures are deterministic on purpose (`@frozen`, wrong PIN, not enough
balance) rather than random, so both the success and the failure path can be
shown on demand in a live demo.

## Not built / placeholders

- **Signup:** out of the brief's scope. "Get started" on onboarding opens a
  placeholder screen. Login is fully built.
- **Send to bank**, the **P2P** tab, and **Invite** (for unknown TapTags) show
  "coming soon".
- **Add Money** is the demo top-up described above, not a funding flow.

## Structure

Feature-first. Each feature splits into `domain` (models, rules, repository
interfaces, no Flutter imports), `data` (fake implementations) and
`presentation` (screens, widgets, Riverpod notifiers).

```
lib/
  app/        router, home shell (bottom nav), theme (Figma colour + type tokens)
  core/       shared utils (money formatting, validators), storage, shared widgets
  features/
    auth/          login: fake auth repository, login controller, session
    dashboard/     wallets, currency selector, balance toggle, transactions list
    transfer/      TapTag journey: send sheet, beneficiaries, lookup, amount,
                   confirm, PIN, result
    transactions/  transaction model
    settings/      theme mode
    onboarding/    splash + onboarding (built before the live scope was known)
    widgets_bridge/ Android home widget (outside this assessment's scope)
```

Money is stored as integer minor units (kobo, cents), never as doubles, so
there are no rounding errors in balances or fees.

Shared widgets in `core/widgets`, reused across features: `AppButton`
(primary/light, loading state), `AppTextField` (plus `EmailField`,
`PasswordField`), `AppPageScaffold` (back arrow, title, pinned bottom action),
`ActionTile` (action sheets), `NumericKeypad` (amount and PIN) and
`ResultView` (success/failure screens).

## Navigation

`go_router`, configured in `lib/app/router/app_router.dart`. Paths live in
`AppRoutes`.

- **Auth guard:** `authRedirect()` is a pure function, unit-tested without a
  router. It sends a signed-out user away from `/dashboard` and `/send/**` to
  `/login`.
- **Transfer-step guards:** each step redirects back to the start if its
  prerequisite is missing, so a restart or deep link can't open a half-built
  transfer. `/send/amount` needs a looked-up recipient, `/send/pin` needs a
  confirmed amount, and `/send/result` needs a finished submission.
- **Back behaviour:** the PIN screen replaces itself with the result. The
  result screen blocks Back. So a finished transfer can't be resubmitted by
  going back.
- **Bottom-sheet steps:** as in the design, Amount and PIN open as
  full-height bottom sheets. They are still routes: `SheetPage` is a
  go_router `Page` backed by `ModalBottomSheetRoute`, so the guards and Back
  behave like any other screen. Drag-to-dismiss is off, so an in-flight PIN
  submission can't be swiped away.
- **Home shell:** tabs for Home, P2P and Settings. A bottom navigation bar on
  phones and a navigation rail from 600px. Tabs sit in an `IndexedStack`, so
  each keeps its scroll position.

## State management: Riverpod

Why Riverpod: dependencies are injected through providers, so tests swap in
fakes with a one-line override. Notifiers need no `BuildContext`, so the logic
is testable without widgets. UI states are sealed classes, so the compiler
forces every screen to handle every case.

| Provider | Holds |
|---|---|
| `authSessionProvider` | signed-in user (in memory) |
| `loginControllerProvider` | Idle / Submitting / Success / Failure |
| `dashboardProvider` | Loading / Success(summary) / Failure |
| `selectedCurrencyProvider` | selected wallet currency (persisted) |
| `balanceVisibleProvider` | balance shown or masked |
| `recipientLookupProvider` | Idle / Searching / Found / NotFound / Failed |
| `transferFlowProvider` | the in-progress transfer draft, shared across screens |
| `transferSubmitProvider` | Idle / Submitting / IncorrectPin / Succeeded / Failed |

A successful transfer hands the updated account summary to
`dashboardProvider.applySummary`. The balance, the transaction history and the
Android home widget then update immediately, with no refetch.

## Mock data and transfer logic

The fakes implement the same domain interfaces a real backend would, and are
wired in through providers: `FakeAuthRepository`, `FakeAccountRepository` (the
ledger), `FakeRecipientDirectory` and `FakeTransferRepository`.

Transfer flow:
1. **Recipient:** Send Money opens a sheet: TapPay, or Send to bank ("coming
   soon"). TapPay opens Beneficiaries: a searchable list of saved users,
   fetched once and filtered on the device by name or TapTag, plus "New
   account". Picking a beneficiary pre-fills the TapTag form; New account
   opens it empty. The form looks the TapTag up 500 ms after typing stops
   and shows the account name, or "Couldn't find @x" with an Invite action.
   Each keystroke bumps a counter, so a slow older lookup can never overwrite
   a newer one. Send money stays disabled until a recipient is found. An
   optional description is saved as the transaction's note.
2. **Amount:** numeric keypad in the wallet currency selected on the
   dashboard. Amounts are whole units (the design's keypad has no decimal
   key), so typing 5000 means 5,000.00, up to 9 digits. `validateAmount`
   rejects empty or zero amounts, and amounts that with the fee exceed the
   balance.
3. **Confirm:** recipient name, TapTag, amount, fee and total debit. The fee
   comes from the same `transferFeeFor` function the service charges with, so
   what's shown is what's taken.
4. **PIN:** four digits, submitted on the fourth. A wrong PIN clears the boxes
   and shows an error. Nothing is debited.
5. **Result:** success shows a receipt with a `TP-yyyyMMdd-XXXXXX` reference.
   The same reference is the id of the new entry in the wallet history, so
   the dashboard and the receipt match. Failure explains why, confirms no
   money moved, and offers to try again with the same idempotency key.

**Duplicate prevention: two layers.**
- `TransferSubmitNotifier` ignores submits while one is in flight. The keypad
  and Back are also disabled during submission.
- Each confirmed amount gets an idempotency key (a UUID) in
  `TransferFlowNotifier.setAmount`. `FakeTransferRepository` remembers the
  in-flight request for each key, so a duplicate arriving mid-request waits for
  the first one instead of debiting twice. Only completed transfers are
  remembered, so retrying after a wrong PIN works normally.

The no-overdraw rule is enforced in the ledger (`FakeAccountRepository`), not
only in the UI.

## Tests

115 tests (`flutter test`), covering:
- **Domain:** fees, amount input and validation, TapTag normalisation.
- **Fakes:** auth, ledger, recipient directory, idempotent transfers.
- **Notifiers:** login, dashboard, currency, lookup, transfer flow, submit.
- **Widgets:** login, dashboard, amount, the recipient flow, PIN and result.
- **Routing:** auth redirect, home shell layout.

## What I'd improve with more time

- **Closer Figma reproduction:** exact spacing, line heights and letter
  spacing from Figma Inspect, icons and illustrations exported from the file
  instead of Material stand-ins, and golden tests that compare key screens
  against the frames.
- **Responsiveness:** a width-based type and spacing scale (text grows by a
  step on tablets; reusable `Gap` spacers instead of raw `SizedBox`), applied
  across all screens.
- **A real API layer:** Dio with typed failures (network, server, validation),
  and server-side PIN checks and idempotency.
- **Security:** a PIN attempt limit with lockout, the session in
  `flutter_secure_storage`, and biometric unlock.
- **Persistence:** a persisted ledger. Today balances and history reset on
  restart.
- **Recent transactions across all wallets:** the dashboard list currently
  shows only the selected currency's history.
- **Logout:** with a router `refreshListenable`, so signing out on a protected
  screen redirects immediately.
- **Testing:** an integration test of the full journey, golden tests for key
  screens, and accessibility and localisation passes.
- **iOS:** verify on a Mac.
