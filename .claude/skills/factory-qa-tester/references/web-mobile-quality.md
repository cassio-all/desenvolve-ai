---
name: Web and Mobile Quality
description: Assess and test user-facing web or mobile journeys across components, accessibility, browsers, devices, responsive behavior, permissions, lifecycle, networks, localization, and recoverability.
argument-hint: "[journey, screen, page, application, or change]"
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
effort: high
---

Create focused coverage for `$ARGUMENTS`.

Start with component and API behavior, then use end-to-end tests for critical cross-layer journeys.

Web considerations:

- semantic HTML, keyboard, focus, labels, roles, contrast, zoom, reflow, and screen-reader cues;
- browser engines, responsive breakpoints, touch/pointer, storage, cookies, and navigation history;
- loading, empty, error, offline, expired-session, and recovery states;
- stable role/name/test-id selectors and observable readiness instead of sleeps.

Mobile considerations:

- device/OS matrix, orientation, form factor, safe areas, and accessibility settings;
- install, upgrade, migration, background/foreground, termination, deep links, and notifications;
- permissions denied/revoked, sensors unavailable, storage pressure, battery constraints, and interruptions;
- offline, captive portal, high latency, packet loss, network switching, and retry behavior;
- locale, timezone, text expansion, input methods, and platform conventions.

Return the minimal automated regression set plus exploratory charters and device/browser matrix justified by usage and risk.
