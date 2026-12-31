# sdkwork-missory-app-sdk

SDK family for the Missory (念忆) app-api authority `sdkwork-missory-app-api`
(prefix `/app/v3/api`). Generated output is owned by `@sdkwork/sdk-generator`
(`sdkgen`); never hand-edit `*/generated/server-openapi`.

- Authority: `openapi/sdkwork-missory-app-api.openapi.yaml` (synced from
  `apis/app-api/communication/missory-app-api.openapi.yaml`)
- Generator input: `openapi/sdkwork-missory-app-api.sdkgen.yaml`
- Languages: TypeScript (composed consumer `@sdkwork/missory-app-sdk`),
  Dart (`sdkwork_missory_app_sdk`, consumed by the Flutter mobile app)
- Standard profile: `sdkwork-v3`

Regenerate: `pnpm sdk:generate` — Verify: `pnpm sdk:check`.

Related specs: `../../sdkwork-specs/SDK_SPEC.md`,
`../../sdkwork-specs/SDK_WORKSPACE_GENERATION_SPEC.md`.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=ae0f22445f836c5b0a2042c6d080b41f6b8dc6d0e001809b36b4e714f076dc5b template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Missory App SDK |
| SDK family | `sdkwork-missory-app-sdk` |
| SDK owner | `sdkwork-missory` |
| API authority | `sdkwork-missory-app-api` |
| Surface | `app-api` |
| API prefix | `/app/v3/api` |
| Protocol | `http-openapi` |
| Auth | dual-token |
| Primary client | `SdkworkMissoryAppClient` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `missory.myProfile` | `retrieve` | `GET /app/v3/api/missory/my_profile` | dual-token | `missory.myProfile.retrieve` | Retrieve the owner profile of the current user. |
| `missory.myProfile` | `update` | `PUT /app/v3/api/missory/my_profile` | dual-token | `missory.myProfile.update` | Update the owner profile of the current user. |
| `missory.persons` | `list` | `GET /app/v3/api/missory/persons` | dual-token | `missory.persons.list` | List persons with optional keyword and relationship-type filters. |
| `missory.persons` | `create` | `POST /app/v3/api/missory/persons` | dual-token | `missory.persons.create` | Create a person. |
| `missory.persons` | `retrieve` | `GET /app/v3/api/missory/persons/{personId}` | dual-token | `missory.persons.retrieve` | Retrieve a person with relationships, recent memories, and stats. |
| `missory.persons` | `update` | `PUT /app/v3/api/missory/persons/{personId}` | dual-token | `missory.persons.update` | Update a person. |
| `missory.persons` | `delete` | `DELETE /app/v3/api/missory/persons/{personId}` | dual-token | `missory.persons.delete` | Delete a person and its owned relationships and memory links. |
| `missory.persons.timeline` | `list` | `GET /app/v3/api/missory/persons/{personId}/timeline` | dual-token | `missory.persons.timeline.list` | Relationship timeline for one person. |
| `missory.relationships` | `create` | `POST /app/v3/api/missory/persons/{personId}/relationships` | dual-token | `missory.relationships.create` | Add or update the owner-to-person relationship. |
| `missory.relationships` | `delete` | `DELETE /app/v3/api/missory/persons/{personId}/relationships/{relationshipId}` | dual-token | `missory.relationships.delete` | Remove one relationship edge. |
| `missory.memories` | `list` | `GET /app/v3/api/missory/memories` | dual-token | `missory.memories.list` | List memories with person/type/status/origin/keyword filters. |
| `missory.memories` | `create` | `POST /app/v3/api/missory/memories` | dual-token | `missory.memories.create` | Record a memory manually. |
| `missory.memories` | `extract` | `POST /app/v3/api/missory/memories/extract` | dual-token | `missory.memories.extract` | Extract candidate memories from free text (AI assist, candidates only). |
| `missory.memories` | `retrieve` | `GET /app/v3/api/missory/memories/{memoryId}` | dual-token | `missory.memories.retrieve` | Retrieve one memory including source and inference metadata. |
| `missory.memories` | `update` | `PUT /app/v3/api/missory/memories/{memoryId}` | dual-token | `missory.memories.update` | Update one memory. |
| `missory.memories` | `delete` | `DELETE /app/v3/api/missory/memories/{memoryId}` | dual-token | `missory.memories.delete` | Delete one memory. |
| `missory.memories` | `confirm` | `POST /app/v3/api/missory/memories/{memoryId}/confirm` | dual-token | `missory.memories.confirm` | Confirm a candidate or inference memory into a user-confirmed fact. |
| `missory.memories` | `reject` | `POST /app/v3/api/missory/memories/{memoryId}/reject` | dual-token | `missory.memories.reject` | Reject a candidate or inference memory. |
| `missory.stories` | `list` | `GET /app/v3/api/missory/stories` | dual-token | `missory.stories.list` | List stories. |
| `missory.stories` | `create` | `POST /app/v3/api/missory/stories` | dual-token | `missory.stories.create` | Create a story bundling participants, events, and memories. |
| `missory.stories` | `retrieve` | `GET /app/v3/api/missory/stories/{storyId}` | dual-token | `missory.stories.retrieve` | Retrieve one story with its timeline. |
| `missory.stories` | `update` | `PUT /app/v3/api/missory/stories/{storyId}` | dual-token | `missory.stories.update` | Update one story. |
| `missory.stories` | `delete` | `DELETE /app/v3/api/missory/stories/{storyId}` | dual-token | `missory.stories.delete` | Delete one story. |
| `missoryAssistant.stories.summaries` | `create` | `POST /app/v3/api/missory/stories/{storyId}/summaries` | dual-token | `missoryAssistant.stories.summaries.create` | Create (or regenerate) the AI summary of a story. |
| `missory.reminders` | `list` | `GET /app/v3/api/missory/reminders` | dual-token | `missory.reminders.list` | List derived reminders (long-uncontacted, birthday, commitment, events). |
| `missory.reminders` | `dismiss` | `POST /app/v3/api/missory/reminders/{reminderId}/dismiss` | dual-token | `missory.reminders.dismiss` | Dismiss a derived reminder. |
| `missory.reminders` | `snooze` | `POST /app/v3/api/missory/reminders/{reminderId}/snooze` | dual-token | `missory.reminders.snooze` | Snooze a derived reminder for a number of days. |
| `missory.home.today` | `list` | `GET /app/v3/api/missory/home/today` | dual-token | `missory.home.today.list` | Home digest — today relations, recent memories, recent persons. |
| `missoryAssistant.assistant` | `query` | `POST /app/v3/api/missory/assistant/query` | dual-token | `missoryAssistant.assistant.query` | Ask the social agent a person/relationship/memory question. |
| `missoryAssistant.assistant.briefings` | `create` | `POST /app/v3/api/missory/assistant/briefings` | dual-token | `missoryAssistant.assistant.briefings.create` | Build a meeting briefing for one person. |
| `missoryAssistant.assistant.messageDrafts` | `create` | `POST /app/v3/api/missory/assistant/message_drafts` | dual-token | `missoryAssistant.assistant.messageDrafts.create` | Draft a message (birthday, check-in) — draft only, never auto-sent. |
| `missoryAssistant.assistant.chatSummaries` | `create` | `POST /app/v3/api/missory/assistant/chat_summaries` | dual-token | `missoryAssistant.assistant.chatSummaries.create` | Summarize pasted chat text and produce candidate memories. |
| `missory.dataExports` | `create` | `POST /app/v3/api/missory/data_exports` | dual-token | `missory.dataExports.create` | Create a whole-account data export document (privacy: data export). |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/missory-app-sdk` | `npm install @sdkwork/missory-app-sdk` | `sdkwork-missory-app-sdk-typescript` | materialized |
| Dart | `sdkwork_missory_app_sdk` | `dart pub add sdkwork_missory_app_sdk` | `sdkwork-missory-app-sdk-dart` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [missory-app-sdk-integration/SKILL.md](skills/missory-app-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-missory-app-sdk-typescript/generated/server-openapi/README.md`, `sdkwork-missory-app-sdk-dart/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
