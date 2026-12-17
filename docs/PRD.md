# Visitly — Product Requirements Document

**Version:** 1.0  
**Status:** Approved product direction  
**Date:** 17 December 2026  
**Platform:** Flutter for iOS and Android  
**Target build time:** About one hour  
**Product type:** Offline-first field visit log

## 1. Product summary

Visitly helps a field agent record shop visits quickly, even when mobile service is unavailable. A visit is saved on the device first. Synchronization happens separately, and the app makes the saved and synced states clear.

## 2. Problem and goal

Agents visit multiple shops in places with unreliable connectivity. If recording a visit depends on a server response, agents can lose work, repeat entries, or leave uncertain whether a visit was recorded.

**Goal:** Let one agent record a visit without a network connection, reopen the app and find it still there, and synchronize it later without creating duplicates.

## 3. User and assumptions

**Primary user:** A field sales or operations agent using a phone during a workday.

For this take-home, assume:

- One agent uses the app; sign-in and multi-agent support are out of scope.
- A shop may be visited more than once; each visit is a separate record.
- Location tracking is not required.
- The device's local database is the source of truth for saved visits.
- The app runs in the foreground; background synchronization after force-quit is not guaranteed.

## 4. Product principles

1. Offline use is normal. Recording a visit must not wait for a network request.
2. Persist locally before showing save success.
3. A saved visit and a synced visit are distinct states.
4. Sync failures never remove a saved visit.
5. Keep the primary flow short and understandable.

## 5. Scope

### P0 — Required

- Today's visits screen, newest first.
- Form to log a visit with shop name, outcome, and optional note.
- Local persistence that survives app restart.
- Per-visit sync status.
- Fake in-app sync service, with a failure path and retry.
- Focused tests for validation, persistence, and sync/retry behavior.
- README with run instructions, decisions, limitations, and next steps.

### P1 — If time allows

- Optional photo of the shop front, stored locally with the visit.
- A small in-app or debug-only way to force sync success/failure for demonstrations.
- A short screen recording linked from the README.

### Out of scope

Authentication, a production backend, GPS/maps, management dashboards, multi-agent workflows, editing/deleting visits, guaranteed background sync after termination, and elaborate retry scheduling/observability.

## 6. User stories

- As an agent, I can see today's visits and their outcomes and times so I can review my work.
- As an agent, I can record a visit without signal and receive confirmation once it is safely stored on the device.
- As an agent, I can distinguish visits waiting to sync from visits that synced successfully.
- As an agent, I can retry a failed visit when the fake service is available again.
- As an agent, I can close and reopen the app without losing saved visits.

## 7. Functional requirements

### 7.1 Today's visits

- Show the current local date and a clear page title.
- Show today's visits in reverse chronological order.
- Each row/card shows shop name, outcome, visit time, and sync status.
- Provide a prominent action to log a visit.
- Provide useful empty, loading, and local-storage error states.
- Visits from prior days remain stored and eligible for sync even though the main list focuses on today.

### 7.2 Record a visit

Fields:

| Field | Rule |
|---|---|
| Shop name | Required after trimming; maximum 100 characters |
| Outcome | Required; choose one of: Successful, Follow-up required, Not interested, Shop closed, Other |
| Note | Optional; maximum 1,000 characters |
| Photo | Optional stretch; at most one image |
| Timestamp and ID | Generated automatically at save time; ID is a UUID |

On save, validate the form, prevent repeated submissions while saving, and commit the visit locally before showing success. The visit appears immediately with a pending sync state. Network or stub delays must not block the local save.

### 7.3 Local persistence

- Use Drift backed by SQLite.
- Persist visit data and sync state across app restarts.
- Store timestamps in UTC and display them in local time.
- Determine “today” using local day boundaries.
- Keep unsynced visits regardless of age; the sync queue must not be limited to today's list.
- If a local write fails, show an error and do not claim the visit was saved.

### 7.4 Synchronization

Use a small in-app fake service behind an interface so it can be replaced or controlled in tests. No real endpoint or credentials are needed.

- Trigger sync after a visit is saved and when the app starts or resumes.
- Provide a user-accessible retry for a failed/pending visit or pending queue.
- Reuse the visit UUID as the idempotency key on every attempt.
- Keep the visit locally if sync fails; mark it failed or pending with a clear status and retry affordance.
- On success, persist the synced state and sync timestamp.
- Recover interrupted “syncing” records as retryable on next launch.
- Prevent overlapping attempts for the same visit.
- Use a simple retry path within the timebox; exponential backoff and background scheduling are deferred.

Sync states: **Pending → Syncing → Synced**. A retryable failure returns to **Pending** and records a user-visible failure state until the next attempt. No failure path deletes a visit.

## 8. UX and visual direction

**Direction:** Premium minimal. Use clear type hierarchy, generous spacing, restrained color, legible status labels, and touch-friendly controls. Treat offline status calmly and plainly; do not make it look like data loss.

Initial screens:

1. **Today's visits:** date, visit list, sync indicators, empty state, and primary add action.
2. **Log a visit:** compact validated form with outcome selection, optional note, and optional photo stretch.

A separate details screen is not required for the core submission; include details inline or add a simple detail view only if it supports the core flow without delaying persistence and sync.

## 9. Technical decisions

| Area | Decision |
|---|---|
| App | Flutter / Dart |
| State and dependency injection | Riverpod |
| Local database | Drift / SQLite |
| Sync service | In-app fake service behind a replaceable boundary |
| IDs | UUID generated before local save; reused for idempotency |
| Platforms | iOS and Android; emulator/simulator is acceptable |

Keep code organized around visits and sync responsibilities, but avoid layers that do not improve testability or clarity within this small app.

## 10. Acceptance criteria

The core submission is ready when:

1. The app opens without network access.
2. A valid visit can be saved without waiting for sync and appears in today's list.
3. Blank/whitespace shop names and missing outcomes are rejected with clear feedback.
4. A saved visit remains after closing and reopening the app.
5. The list shows the visit's time, outcome, and accurate sync state.
6. A simulated sync failure leaves the visit intact and retryable.
7. Retrying after the fake service recovers marks the same visit synced; repeated requests do not create a second remote stub record.
8. Older pending visits remain eligible for sync.
9. README instructions explain how to run the app and tests, the sync behavior, assumptions, limitations, and one improvement for more time.

## 11. Focused test plan

Prioritize a small set of meaningful tests:

- Form validation for blank shop name and required outcome.
- Drift repository persistence after database close/reopen.
- Sync failure preserves the local visit and a later retry succeeds with the same ID.
- Today's query uses local day boundaries; pending sync query includes older visits.

Add broader widget/integration coverage only if time remains.

## 12. Risks and trade-offs

- An in-app fake service demonstrates sync flow and idempotency but does not prove behavior against a real server.
- Foreground triggers do not guarantee delivery after the OS terminates the app.
- A one-hour timebox favors the core workflow and focused tests over production-scale retries, photo handling, or elaborate architecture.
- Photo capture is optional and must not block visit recording if permission is denied or capture is cancelled.

## 13. Submission checklist

- Public repository with no secrets, employer code, or real customer data.
- One-command run instructions where practical.
- Tests and analysis instructions, plus actual results reported honestly.
- README describes architecture, offline behavior, sync retry, known limits, and what to improve next.
- Optional screen recording linked from README if completed.
- Brief reflection describes how the coding agent was used, what was reviewed or changed, and what the developer would improve.
