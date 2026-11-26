# Release gates and next implementation

## Working prototype vs production
Web beta is static and in-memory, and must only be used with fictional data. The native app demonstrates rings, manual symptom logging and a read-only HealthKit step query. No real diagnosis, recommendation engine, billing, synchronization or external AI is implemented.

## Production architecture
- A private backend with authenticated accounts, consent versioning, per-user authorization, encryption in transit and at rest, key management and audited access. Separate identity from health records. Enforce least privilege on every endpoint and database row. No health data in logs, advertising, analytics, crash reports or URLs. Threat model, privacy impact assessment, deletion/export, breach response and penetration testing are release gates.
- Data model: profile, consent, daily check-ins, symptom observations, cycle events, treatment observations, goal completions, challenge enrollments, educational completions and derived descriptive aggregates. Store source/time zone and distinguish missing data from absence of symptoms.
- Native sync: offline queue with idempotency keys, encrypted local persistence, authentication, explicit consent before any upload; no HealthKit data in external services without policy and legal review. HealthKit access optional. Verify each supported quantity/category type and device capability. WatchConnectivity for companion messaging if paired design is selected.
- AI: server-side credentials only; clinician-reviewed retrieval corpus, citations, no diagnosis or individualized treatment advice, no invented probabilities, no raw health data sent to third-party models until privacy and Apple policy review. Evaluate safety and uncertainty. Rule-based emergency guidance and professional escalation; not an emergency monitoring service.
- Subscription: StoreKit 2 native purchases, verified transactions and server entitlement reconciliation; web payments only where platform rules permit. Never paywall personal data export, safety information, or deletion.
- Clinical: qualified clinician review of education, symptom questionnaires and safety messages. Validate intended use and medical-device status in target jurisdictions. Do not market diagnostic accuracy or outcomes without evidence.
- Test: two-account authorization isolation; consent withdrawal; deletion and export; malformed input; offline recovery; timezone boundaries; accessibility; physical watch and iPhone; revoked HealthKit authorization; purchase restore; clinician review; app review.

## Delivery milestones
1. Usability beta with fictional scenarios.
2. Private backend and security validation before accepting real patient information.
3. Native compilation, HealthKit and cross-device tests.
4. Clinician-reviewed content and guarded AI evaluation.
5. StoreKit subscriptions, policies, TestFlight and App Store review.

GitHub Pages is suitable only for the public marketing site and fictional-data prototype. Do not store private data in the repository.
