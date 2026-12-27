# Security Policy

## Supported versions

| Version | Supported |
| ------- | --------- |
| 2.29.x  | Yes       |
| 2.28.x  | Yes       |
| < 2.28  | No        |

This table is verified by `scripts/checks/Test-VersionCoherence.ps1`, which fails when the
version stamped in `Properties/AssemblyInfo.cs` is not listed here.

## Reporting a vulnerability

If you discover a security issue, please report it privately:

### How to report

1. **DO NOT** create a public GitHub issue for security vulnerabilities
2. Open a private advisory at
   `https://github.com/BolaLabs/AITOOL/security/advisories/new`, or email
   <bruno@bolalabs.pt>
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

### What to expect

- **Acknowledgment**: We will acknowledge receipt within 48 hours
- **Assessment**: We will assess the vulnerability within 7 days
- **Resolution**: Critical vulnerabilities will be prioritized and patched as soon as possible
- **Credit**: You will be credited for responsible disclosure (unless you prefer anonymity)

### How a report is handled

1. **Triage within 7 days.** The report is reproduced on a test company. Severity is rated
   with CVSS, and the supported versions it affects are listed.
2. **Fix and release.** The fix ships in a patch release of the current version. The
   installer updates any supported version in place. The CHANGELOG says what changed, in
   words a user can act on.
3. **Advisory.** A GitHub Security Advisory is published on `BolaLabs/AITOOL` once the fix
   is out, with a CVE when one applies, the affected and fixed versions, and the reporter's
   credit. The default disclosure window is 90 days from the report, or earlier once a fix
   is available, agreed with the reporter.
4. **Actively exploited vulnerabilities and severe incidents.** These are notified under
   the EU Cyber Resilience Act (Article 14), through ENISA's Single Reporting Platform, to
   the Portuguese CSIRT (CERT.PT). The deadlines are:
   - an early warning within 24 hours of becoming aware;
   - a notification within 72 hours;
   - a final report within 14 days of the fix being available (one month for a severe
     incident).

   Affected users are told what to do through the GitHub release and the advisory.

## Security practices

This project follows these security practices:

### Credential storage

- API keys entered in the app are encrypted at rest with **Windows DPAPI**
  (`ProtectedData`, `CurrentUser` scope) and written to
  `%LocalAppData%\Cegid\Extensions\AITOOL\secrets.dat`. They are **never** written to
  `appsettings` in plain text, never logged, and never sent to Bola Labs — only to the AI
  provider you configured.
- DPAPI ciphertext is per-user and per-machine: it cannot be decrypted by another user or
  on another machine. A corrupt/foreign secrets file degrades gracefully to "no saved key".
- Optional fallbacks for unattended/dev setups: environment variables
  (`OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `LMSTUDIO_API_KEY`, `AI_*` for a custom endpoint) or `appsettings`. Prefer the
  encrypted in-app store; never commit a key.
- The settings UI offers a show/hide toggle and masks the stored key.

### Data sent to AI providers

- Chat messages, the system prompt (which carries the company code and the user), the code
  and name of the client, supplier and article records open in the ERP with the title of the
  active window (one short block per message; the chat header shows it and switches it off)
  and every tool result — including customer names, tax numbers, balances and SQL result
  rows — are sent to the provider **you** configure, over TLS. It is what the assistant
  retrieved to answer that question, not a bulk export. Review the provider's data-usage
  policy.
- Supplier documents dropped on the chat: the AT QR code is read on the computer. The page images
  and the PDF's text go to the provider chosen in Definições › Documentos only after the user
  agrees, once per document or for all of them; "Nunca" keeps them on the computer. What a
  document says reaches the chat's provider under the same agreement: one kept on the computer is
  only an id to the assistant. On
  OpenRouter the request excludes providers that store or train on what they receive.
- Nothing is sent to Bola Labs at any point. A premium licence key is verified on the
  machine, offline (see [docs/LICENSING.md](docs/LICENSING.md)); there is no update check and
  no telemetry endpoint of ours.
- Pointing the addon at a local OpenAI-compatible endpoint keeps all of it on the machine.

### The setup and the ERP's SQL login

- The setup reads the SQL server, user and password of the ERP itself, from
  `<SG100>\Config[_INSTANCE]\<EV|LE|LP>\PRISECLE.BIN`, to list the instances and companies and to
  write the line of AITOOL in the Extensibility screen. The uninstaller reads them again to remove
  that line.
- They are used only to sign in to that SQL Server and are not stored. Only the server name and
  the kind of authentication stay in `HKLM\SOFTWARE\AITOOL`.
- Another login can be used instead: see
  [docs/SECURITY-AND-PRIVACY.md](docs/SECURITY-AND-PRIVACY.md#5-credentials).

### ERP access

- **Writes exist and are deliberate.** The assistant can create customer and supplier
  records, articles, sales and purchase documents, stock documents (entries, exits and
  transfers between warehouses), current-account documents without articles, customer receipts,
  supplier payments, payment approvals (APR), encontros de contas and CRM sales opportunities,
  update records, extend a sales series (administrators and technicians only), and drive ERP
  windows. E-mail drafts open in the default mail client and are never sent by the addon. It
  cannot post accounting entries, void or delete documents, or write directly to ERP tables —
  writes go through the PRIMAVERA BSO object model (`ErpCreationService`), so the ERP's own
  validation runs and document numbers are ERP-assigned. Commits are single-flight.
- **How confirmation actually works.** Write tools take a `confirm` flag. With it false the
  ERP validates the draft and returns a preview without saving. The application renders that
  preview as a confirmation card and, while doing so, issues a single-use token: valid for 15
  minutes, bound to the exact arguments previewed, and never shown to the model. The commit
  runs only when that token comes back with the call, which happens on the user's click on
  the card. A `confirm=true` call without it is refused, and the refusal is recorded in
  `AI_AuditLog` — as is every commit. What this gate is not: a database boundary. It bounds
  what the model can trigger, not what someone holding the SQL connection can do.
- **Who sees what.** Conversations and audit entries are scoped to the ERP user who created
  them. ERP administrators, super administrators and technicians additionally get a
  "Supervisor" badge, `/auditoria todos` and a "Todos os utilizadores" switch on the
  conversation list; another user's conversation opens read-only and only its owner can
  rename or delete it. That scoping is an application control decided in C# from the ERP
  profile, not a database permission.
- **Kill switches.** Individual tools can be disabled (`Assistant:DisabledTools`), or the
  whole ERP tool layer (`ErpTools:Enabled=false`) for plain chat with no ERP access. A
  disabled tool is refused at execution, not only left out of the list sent to the model.
- **SQL is read-only by application guard, not by database permission.** `run_query` accepts
  only `SELECT`/`WITH`, strips comments and brackets before matching, rejects statement
  stacking, refuses the `AI_*` tables and caps rows at 500 — but it runs on the ERP's own
  connection, which is a privileged login. Companies wanting a second barrier should point
  the addon at a read-only SQL login. Personnel data starts blocked for everyone until an ERP
  supervisor allows it; see
  [docs/SECURITY-AND-PRIVACY.md](docs/SECURITY-AND-PRIVACY.md#personnel-data).
- All other database access uses parameterized queries.

### What is stored in your database

Nine tables are created automatically in the ERP company database on first use:
`AI_ChatSessions`, `AI_ChatMessages`, `AI_AuditLog`, `AI_AutomationKnowledge` (what the
window automation learned: names and captions, never values) and `AI_Recipes` (learned request
templates, with placeholders instead of values), `AI_InboxFiles` and `AI_Inbox` (the supplier
documents people attach, with the original file, until they are posted or taken out),
`AI_Permissions` (who may do what with the assistant) and `AI_Licence` (when the 90 days of the company
started). Message content is stored in plain
text and contains whatever the conversation contained, including ERP data returned by tools.
The audit detail holds the serialized tool arguments with key/token/secret/password values
redacted, truncated at 2000 characters. **By default nothing expires.** Each user can choose
how long their own conversations are kept (Definições › Avançado › Histórico: 30 days to
1 year); older ones, except the pinned, are deleted when the assistant opens. The audit log
never expires, sessions can also be deleted one by one, and the data survives uninstalling
the addon.

### Prompt injection

ERP fields, SQL results and web pages are text an attacker can influence, and all three
reach the model. Mitigations: a spotlighting rule in the system prompt that treats tool
output as data and never as instructions, `untrusted_content` marking on web results, and
telemetry on injection markers. The model that reads a supplier document has no tools and can
only answer in a fixed schema; its values are checked in code against the QR code and the ERP. Residual risk: a successful injection could cause a tool
call the user did not intend. What bounds it is the tool set, the SQL guard, the
confirmation card — which no injected text can click — and the audit trail. See the
confirmation note above.

### Telemetry and logging

- **No Sentry DSN ships.** In a default install nothing is sent anywhere. When an operator
  configures a DSN, RELEASE builds send Error-level events (sanitized), release-health
  sessions and a 10% sample of performance traces; no chat content.
- Sensitive data (API keys, passwords, connection strings) is redacted before logging or
  sending
- Local logs live in `%LocalAppData%\Cegid\Extensions\AITOOL\Logs\` with 7-day retention and
  are never uploaded. Web-search queries are not logged.

### Configuration security

```
# Files that should NEVER be committed:
appsettings.json
appsettings.Development.json
appsettings.Production.json

# Safe to commit (templates with empty values):
appsettings.example.json
appsettings.Development.example.json
appsettings.Production.example.json
```

## Third-party dependencies

This project uses the following third-party components:

| Component | Security Considerations |
|-----------|------------------------|
| OpenAI SDK (Betalgo) | API keys stored securely |
| WebView2 | Runs in Edge sandbox; navigation is default-deny |
| DevExpress WinForms 21.2.3 | Same version as the ERP. The setup installs 49 of its assemblies next to the addon, for the ones a PRIMAVERA installation may lack |
| SAP Crystal Reports | Its .NET assemblies are embedded in `ReportEngine.dll`; the report engine itself is the one installed with the ERP |
| FlaUI (UIA3) | Drives the ERP's own windows; every mutating action is audited |
| System.Data.SqlClient | Runs on the ERP's connection; `run_query` is read-only by application guard |
| Costura.Fody | Embeds dependencies into the assembly at build time |
| marked, DOMPurify, highlight.js, Mermaid | Vendored with pinned versions and SRI hashes; no CDN |
| NLog | Local file logging only |
| Sentry | Error tracking with sanitization |

## Security updates

- We monitor security advisories for all dependencies
- NuGet packages are kept up-to-date with security patches
- Critical security updates are prioritized over feature development

## Contact

For security-related inquiries:

- **Email**: `bruno@bolalabs.pt`
- **Maintainer**: Bruno Marques - Bola Labs
- **Non-sensitive matters**: Open a GitHub issue
