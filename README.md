# HerBrighter

**Every phase of you.** A perimenopause wellness companion built around daily habits, symptom history, education and appointment preparation.

## Run the web beta
Open `docs/index.html` in a browser or run `python -m http.server 8000 --directory docs` and visit http://localhost:8000. For GitHub Pages, choose Settings → Pages → Deploy from a branch → main → /docs. Expected URL: https://ownerboundhq.github.io/HerBrighter/ (once enabled).

The public beta is a **fictional-data sandbox**, not a clinical product. Session data is kept in browser memory and resets on reload. No tracking scripts, network health-data transfers, accounts, or payment collection. Do not enter real health data. Exported reports contain whatever you enter; use only fictional data.

## Included
- Responsive marketing site and interactive app: personal goals, three rings, daily check-in, symptom/cycle/treatment journal, streaks, XP, challenges, descriptive insights, appointment report, educational companion and reset/export.
- iOS and standalone watchOS SwiftUI prototype with shared source, manual logging, rings, and read-only Apple Health authorization and step query.
- XcodeGen project configuration. Native code requires macOS, Xcode, signing and physical device verification.
- Production security and clinical release checklist in architecture/RELEASE.md.

## Native build
Install Xcode and XcodeGen on macOS. Run `cd apple && xcodegen generate && open HerBrighter.xcodeproj`. Select a development team for both targets, use your own bundle IDs, verify HealthKit capability in Signing & Capabilities, then run the iOS and watchOS targets on supported devices. HealthKit reads require permissions and supported data. The watch prototype is standalone; cross-device sync is not implemented.

## Quality gates
Run `node --check docs/app.js`. Use docs/ as the static host root. Native builds, clinical content validation, accessibility audit, backend, payments, and store approval remain release blockers.

This is an early functional prototype, not a diagnostic tool or a live production service.

## Product update: Brighter 90, appointment starter, and longitudinal history
The demo includes a flexible 90-active-day journey, appointment preparation form and report, 28-day descriptive comparisons, public-link sharing and an explicitly fictional example dataset. Data is still session-only. These features are hypotheses for retention and acquisition, not proof of demand, defensibility or clinical effectiveness.

## HerBrighter Care
The care hub now links a self-described life stage and health history, structured daily symptom and functional impact observations (including explicit not assessed vs none), patient-reported treatment observations, agreed follow-up and a printable clinician summary. All are fictional-data session prototypes. No validated clinical score, treatment recommendation, clinician portal, diagnosis, or electronic medical record integration is provided.
