# AITOOL Configuration

All projects read configuration through `Shared.Config` (`AITOOL.SharedConfig.UnifiedConfig`), which merges JSON files and resolves each value with a strict precedence order:

1. Environment variables (e.g. `OPENROUTER_API_KEY`, `AITOOL_AI_PROVIDER`)
2. `appsettings.User.json` — per-user settings, written by the settings modal
3. `appsettings.{Environment}.json` — placed in the addon folder (overrides the base file)
4. `appsettings.json` — placed in the addon folder (base)
5. Built-in defaults (provider presets and code defaults)


## Settings at a glance

Everything day-to-day is configured in the settings modal and persisted to a per-user file
(`%LocalAppData%\Cegid\Extensions\AITOOL\appsettings.User.json`) — deploys never overwrite it.
Resolution order: environment variable → user file → `appsettings.{Environment}.json` →
`appsettings.json` → built-in defaults. The environment layer covers `Provider:*`,
`ErpTools:*`, `Sql:*` and `Sentry:*`; the `Assistant:*` settings below are read from the
files only, except the web-search and entity-enrichment keys, which do accept environment
overrides. The variables the code reads are listed family by family in
the sections below.

| Setting | What it controls | Default |
| --- | --- | --- |
| `Provider:Active` | Active provider: `openai`, `openrouter`, `anthropic`, `lmstudio`, `custom` | `openrouter` |
| `Provider:<id>:Model` | Model id per provider (searchable picker with capability badges) | `openai/gpt-5.6-sol` on OpenRouter, `gpt-5.6-sol` on OpenAI direct |
| `Provider:<id>:BaseUrl` | Endpoint, editable for OpenAI-compatible providers | preset |
| `Provider:<id>:ReasoningEffort` | `Off` / `Low` / `Medium` / `High` / `Max` — Desligado, Rápido, Equilibrado, Profundo, Máximo in the interface — where the model supports it. What each level sends is read from the provider's catalogue for that model (`none`, `minimal`, `xhigh`, `max` where they exist), and the choice is remembered per model. On OpenAI direct a reasoning model with ERP tools runs on the Responses API, so the effort applies to those requests too. Also changed from the chip beside the message box | `Off` |
| API keys | Set in-app; DPAPI-encrypted per user. Env fallbacks: `OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY` | — |
| `Assistant:MaxTokens` | Max tokens per response, thinking included (256-128000). `4096` means automatic: nothing is sent, except to OpenRouter, which gets 16384 (32768 with high or maximum reasoning) | `4096` |
| `Assistant:Temperature` | 0-2; gated off for reasoning models | `0.7` |
| `Assistant:MaxToolIterations` | Tool-call rounds per turn (1-15) | `15` |
| `Assistant:StreamingEnabled` | Server-sent streaming | on |
| `Assistant:ChatRetention` | How long each ERP user keeps their conversations, as `login=days,login=days` with `30`, `90`, `180` or `365` days after the last message. A login that is not there, or any other value, keeps everything. Pinned conversations and the audit log are not touched | empty |
| Per-tool toggles | Enable/disable each of the 31 tools (`Assistant:DisabledTools`) | all on |
| `ErpTools:Enabled` | Kill switch for the entire tool layer | on |
| Web search | Providers (`tavily`, `brave`, `serper`, `exa`, self-hosted `searxng`) + keys in the encrypted store; fan-out or fallback mode | `tavily` |
| Received documents | `Documents:Send` (`perguntar`, `sempre` or `nunca` send the pages to the model), `Documents:Provider`, `Documents:Model` and `Documents:BaseUrl` (empty: the chat's), and `Documents:SecondProvider`, `SecondModel`, `SecondBaseUrl` for the second opinion (empty: none). Providers: `openrouter`, `mistral`, `google`, `openai`, `anthropic`, `ollama`, `lmstudio`, `proprio`. Keys are in the encrypted store, and the one of a `proprio` server is kept for that server only. `Documents:Inbox` (`sim` or `nao`): keep attached documents in the company's shared inbox | `perguntar`, empty, `sim` |
| Fast decisions (Jev) | `Jev:Enabled`, `Jev:Route` (`openrouter` uses the OpenRouter key, `typesafe` its own key in the encrypted store), `Jev:MinConfidence` (0.50-0.95) | off, `openrouter`, `0.60` |
| Custom system prompt | Extra instructions appended to the built-in prompt | empty |
| `Product:House` | Who supplies this copy: `bolalabs` or `elevating`. Decides the ribbon tab, the site behind "Portal" and the contact in the diagnostics report. Written by the setup of each house, not shown in the settings; any other value counts as `bolalabs` | `bolalabs` |
| Theme | Light / dark / system, toggle in the chat header | system |
| Export | Folder, default format (`md`/`html`/`txt`), auto-open | `md` |

## Where the files live

| File | Location | Written by |
| --- | --- | --- |
| `appsettings.json`, `appsettings.{Environment}.json` | the addon folder, next to `AITOOL.dll` (`<SG100>\Config\<ED>\Extensions\AITOOL\`, where `ED` is `EV`, `LE` or `LP`; one folder per installed edition) | you, from the `*.example.json` templates. Neither is produced by the build or carried by the setup, and both are gitignored; read-only at runtime. The Elevating Solutions setup writes `Product:House` into `appsettings.Production.json` and leaves the rest of the file as it was |
| `appsettings.User.json` | `%LocalAppData%\Cegid\Extensions\AITOOL\` | the settings modal |
| `secrets.dat` | `%LocalAppData%\Cegid\Extensions\AITOOL\` | the settings modal (DPAPI-encrypted) |

The addon folder is resolved from `Shared.Config.dll`'s own location, not from the process directory: the ERP hosts the addon, so `AppDomain.BaseDirectory` and the working directory both point at Primavera's `Apl` folder rather than at the addon.

The app never writes to the shipped files. That folder can sit under `C:\Program Files` (admin-only), and every build overwrites its copies, so user settings would be lost on the next deploy. Everything the app writes goes to the per-user folder — see [SECURITY.md](../SECURITY.md).

The environment is `Development` in DEBUG builds and `Production` in RELEASE builds, overridable via `AITOOL_ENVIRONMENT` (falls back to `DOTNET_ENVIRONMENT`, then `ASPNETCORE_ENVIRONMENT`).

Real appsettings files must be plain JSON without comments: a malformed file is skipped (the reason is traced) and every setting in it reverts to a default. Comments are allowed only in the committed `*.example.json` templates and must be removed when copying.

## Provider section (current schema)

```json
{
  "Provider": {
    "Active": "openrouter",
    "openrouter": {
      "ApiKey": "",
      "BaseUrl": "https://openrouter.ai",
      "Model": "openai/gpt-5.6-sol",
      "ReasoningEffort": "Off"
    }
  }
}
```

- `Provider:Active` (string): active provider id. Four presets exist — `openai`, `openrouter`, `anthropic`, `lmstudio`. Any other id is accepted and treated as an OpenAI-compatible endpoint, reading its key from the `AI_` environment prefix. When absent, the provider is detected from the configured base URL. Env override: `AITOOL_AI_PROVIDER`.
- `Provider:{id}:ApiKey` (string): key for that provider. Prefer the in-app encrypted store or the env variable (`OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `LMSTUDIO_API_KEY`). For the `openai` id, the key is read from the legacy `OpenAI:ApiKey` instead.
- `Provider:{id}:BaseUrl` (string): optional; defaults to the provider preset.
- `Provider:{id}:Model` (string): model id, free text. OpenRouter uses the `vendor/model` format; falls back to `OpenAI:Model` when empty. A fresh install starts on `openai/gpt-5.6-sol` (OpenRouter) or `gpt-5.6-sol` (OpenAI direct) — 1M of context. A model the provider's catalogue does not describe is assumed to hold 128k.
- `Provider:{id}:ReasoningEffort` (string): `Off` | `Low` | `Medium` | `High` | `Max`, shown as Desligado / Rápido / Equilibrado / Profundo / Máximo (where the provider supports it). What each level sends on the wire is read from the provider's catalogue for the selected model: `Off` becomes `none` or `minimal` where the model accepts one of them, because a reasoning model left at its default thinks before it streams anything; `Max` becomes `max`, or `xhigh` on the generation that took that, or `high`. The choice is stored per provider *and model* (`{id}|{model}` at runtime), so changing model and back restores it. The chip beside the message box, the header popover and Settings change the same value.

### Provider presets (built-in defaults)

| Provider | BaseUrl | PathPrefix | AuthMode |
| --- | --- | --- | --- |
| OpenAI | `https://api.openai.com` | *(none)* | `Bearer` |
| OpenRouter | `https://openrouter.ai` | `api` | `Bearer` |
| Anthropic | `https://api.anthropic.com` | *(native adapter)* | `Header` (x-api-key) |
| LM Studio | `http://localhost:1234` | `v1` | `None` |

`PathPrefix` and `AuthMode` are resolved from the preset of the active provider; the `OpenAI:PathPrefix` / `OpenAI:AuthMode` keys exist only to override them for custom endpoints. Do not set them for the known providers.

## Legacy OpenAI section

`OpenAI:ApiKey`, `OpenAI:BaseUrl` and `OpenAI:Model` configure the `openai` provider only (kept for backward compatibility). The remaining keys are global for all OpenAI-compatible providers:

- `OpenAI:TimeoutSeconds` (int, default 100): how long the model may go **without sending
  anything** before the turn is cut. It is an inactivity budget, not a cap on the call: every
  chunk of answer or reasoning pushes the deadline out again, so a model that thinks for
  minutes and then replies is not interrupted, while one that goes silent is. The HTTP clients
  keep a 10-minute ceiling behind it. Env: `OPENAI_TIMEOUT`.
- `OpenAI:StreamingEnabled` (bool): enable server-sent streaming when supported. Env: `OPENAI_STREAMING`.
- `OpenAI:AdditionalHeaders` (object): extra headers sent on every request (e.g. OpenRouter attribution headers `HTTP-Referer` and `X-Title`).

## Sentry section

- `Sentry:Dsn` (string): empty disables Sentry. Env: `SENTRY_DSN`.
- `Sentry:Environment` (string): `Development` | `Staging` | `Production`. Env: `SENTRY_ENVIRONMENT`.
- `Sentry:Debug` (bool): verbose SDK diagnostics (not gated by build configuration). Env: `SENTRY_DEBUG_MODE`.

RELEASE builds send Error/Critical events plus release-health sessions and a 10% trace sample;
event payloads are sanitized by `TelemetryInitializer`.

## Sql section

- `Sql:Encrypt` (bool): `true` in Production. Env: `AITOOL_SQL_ENCRYPT`.
- `Sql:TrustServerCertificate` (bool): `false` in Production (use proper certificates); `true` is typical for local dev. Env: `AITOOL_SQL_TRUST_SERVER_CERT`.
- `Sql:TimeoutSeconds` (int, default 30): command timeout. Env: `AITOOL_SQL_TIMEOUT`.

## Product section

- `Product:House` (string): `bolalabs` (default) | `elevating`. Same build in both cases. When the ERP runs
  a copy of the addon that carries only the DLLs, the value is read from `appsettings.Production.json`
  in the installed folder. Read once per ERP session. Env: `AITOOL_PRODUCT_HOUSE`.

## Sections managed by the app

- `Assistant:*` — chat/runtime settings (max tokens, temperature, streaming, theme, export options, disabled tools). Written by the settings UI; do not pre-create it in templates. Most of it is read from the files only; the web-search and enrichment keys below are the exceptions and accept environment overrides.
- `ErpTools:Enabled` (bool, default `true`): kill switch for ERP tool calling. Set it to `false` to run the assistant as a plain chat with no ERP access. Env: `AITOOL_ERP_TOOLS_ENABLED`.

## Environment variables the code reads

| Family | Variables | Setting overridden | Default |
| --- | --- | --- | --- |
| Provider | `{OPENAI,OPENROUTER,ANTHROPIC,LMSTUDIO,MISTRAL,GEMINI,OLLAMA,JEV}_API_KEY` (`AI_API_KEY` for a custom id), `{PREFIX}_BASE_URL`, `{PREFIX}_MODEL`, `{PREFIX}_REASONING_EFFORT`, `AITOOL_AI_PROVIDER` | `Provider:{id}:ApiKey` / `BaseUrl` / `Model` / `ReasoningEffort`, `Provider:Active` | preset |
| HTTP | `OPENAI_TIMEOUT`, `OPENAI_STREAMING` | `OpenAI:TimeoutSeconds`, `OpenAI:StreamingEnabled` | `100`, `true` |
| Web search | `AITOOL_WEBSEARCH_MODE`, `AITOOL_WEBSEARCH_PROVIDERS` (legacy singular `AITOOL_WEBSEARCH_PROVIDER`), `AITOOL_WEBSEARCH_TIMEOUT` (ms), `AITOOL_WEBSEARCH_NATIVE_MAXUSES` | `Assistant:WebSearch:Mode` / `Providers` / `TimeoutMs` / `Native:MaxUses` | `fanout`, `tavily`, `15000`, `5` |
| Web search endpoints | `AITOOL_WEBSEARCH_{BRAVE,EXA,SERPER,TAVILY}_ENDPOINT` | `Assistant:WebSearch:{Brave,Exa,Serper,Tavily}Endpoint` | the provider's public API URL |
| SearXNG | `AITOOL_WEBSEARCH_SEARXNG_BASEURL`, `AITOOL_WEBSEARCH_SEARXNG_ALLOWINSECURE` | `Assistant:WebSearch:Searxng:BaseUrl` / `AllowInsecure` | unset, `false` |
| Enrichment (`enrich_entity`) | `AITOOL_ENRICHMENT_VIES_ENABLED`, `AITOOL_ENRICHMENT_NIFPT_ENABLED`, `AITOOL_ENRICHMENT_TIMEOUT` (ms), `AITOOL_ENRICHMENT_CACHE_TTL_MINUTES`, `AITOOL_ENRICHMENT_CODE_RULE`, `AITOOL_ENRICHMENT_STRICT_ERP_CHECK` | `Assistant:Enrichment:Vies:Enabled` / `NifPt:Enabled` / `TimeoutMs` / `CacheTtlMinutes` / `CodeRule` / `StrictErpCheck` | `true`, `true`, `4000`, `1440`, `hybrid`, `false` |
| Fast decisions (Jev) | `AITOOL_JEV_ENABLED`, `AITOOL_JEV_ROUTE`, `AITOOL_JEV_MIN_CONFIDENCE`, `AITOOL_JEV_TIMEOUT_MS`, `AITOOL_JEV_MODEL`, `AITOOL_JEV_BASE_URL` | `Jev:Enabled` / `Route` / `MinConfidence` / `TimeoutMs` / `Model` / `BaseUrl` | `false`, `openrouter`, `0.6` (0.5-0.95), `2500` (500-10000), `jev-latest`, `https://api.typesafe.ai/v1/systemone` |
| SQL | `AITOOL_SQL_ENCRYPT`, `AITOOL_SQL_TRUST_SERVER_CERT`, `AITOOL_SQL_TIMEOUT` | `Sql:*` (see above) | as above |
| Sentry | `SENTRY_DSN`, `SENTRY_ENVIRONMENT`, `SENTRY_DEBUG_MODE` | `Sentry:*` (see above) | unset |
| AITOOL Pro keys | `AITOOL_LICENSE_KEYS`, several separated by commas | `Licensing:Keys`. Unlike the other settings, the two add up: the keys of the variable count with those the user pasted, and are not removed in the panel | none |
| Product | `AITOOL_PRODUCT_HOUSE` | `Product:House` | `bolalabs` |
| Tools, environment | `AITOOL_ERP_TOOLS_ENABLED`, `AITOOL_ENVIRONMENT` | `ErpTools:Enabled`, the environment name | `true`, by build |

Web-search API keys themselves are read from the encrypted store or `Assistant:WebSearch:*` in the files, not from the environment.

## Developer setup

1. Copy `appsettings.Development.example.json` to `appsettings.Development.json` and remove all comments.
2. Set the provider key in-app (preferred), via env variable, or in `Provider:{id}:ApiKey` for convenience. Never commit real appsettings files — they are git-ignored.
3. Build and run. In DEBUG, `appsettings.Development.json` is copied to the output on every build, overwriting UI-persisted changes in the extension folder; keep the repo-root file as the source of truth for dev. Encrypted keys are unaffected.

## Production deployment

Ship `appsettings.Production.json` alongside the executable only if you need non-default settings (it is not copied by the build; the Elevating Solutions setup creates it with `Product:House` when it is missing). API keys are entered in-app by each user and stored encrypted; leave `ApiKey` empty in deployed files.
