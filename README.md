# CampusBook · T01

[Vietnamese session and code guide](SESSION_MAPPING.md) · Search for literal tags such as `[S07]` in VS Code.
Topic 06 · Campus Services Booking System · Three contributors

Open http://localhost/CampusBook/ after following [installation](INSTALLATION.md). Use separate browser profiles for simultaneous roles. Every demo account uses **Campus!2026**. Keep this installation local.

|Role|Example|Range|Try first|
|---|---|---|---|
|Student|student1@campus.test|1–15|Facilities → Molecular Lab → a future date|
|Supervisor|supervisor1@campus.test|1–3|Approval queue → Review|
|Administrator|admin1@campus.test|1–2|Usage reports → Month → Apply → Export CSV|

Seed provides 16 facilities, 12 daily slots and 56 requests relative to the import week. Choose a future date if the seed week has passed. Peak hours run 10–12 and 15–18 local time. The weekly limit is two active peak reservations across all facilities. Pending requests hold their slots.

Start with [architecture](docs/architecture/system-architecture.md), [evidence](docs/evidence/traceability-matrix.md), [test output](docs/testing/results.txt), [demo](docs/presentation/demo-script.md) and the [Vietnamese study guide](docs/learning/how-project-works-vi.md).

The live occupancy denominator uses current active inventory and dated closures. Save report snapshots before changing inventory. Media management attaches files from the local library. This academic release does not include production hosting, real participant feedback or instructor approval.
