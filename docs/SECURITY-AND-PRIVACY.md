**English** | [Português](SECURITY-AND-PRIVACY.pt.md)

# Security and privacy — what an IT approver needs to know

This is the document to read before approving AITOOL on a company machine. It describes the
addon as installed: not the AI provider's own security posture, not PRIMAVERA's, not your
SQL Server hardening.

Vulnerability reporting is in [SECURITY.md](../SECURITY.md).

---

## 1. Where the software runs

In-process inside the PRIMAVERA client (`Erp100EV.exe`, `Erp100LE.exe` or `Erp100LP.exe`,
depending on the edition) on the user's workstation (.NET Framework 4.8), deployed to
`<SG100>\Config\<EV|LE|LP>\Extensions\AITOOL\` and registered in the ERP's Extensibility
table (`PRIEMPRE..ExtensibilityConfiguration`).

Documents of suppliers are the exception: they are opened by `AITOOL.Reader.exe`, a program in
the same folder that runs with the rights of the same user, has no window, listens on no port and
writes no files. A malformed or hostile file can bring down that program, not the ERP. It ends after five
idle minutes, and with the ERP.

There is no server component. **No Bola Labs service is contacted at runtime** — a premium
licence key is verified on the machine, offline ([LICENSING.md](LICENSING.md)); no telemetry
endpoint, no update check. To remove it, use Windows **Apps**; [INSTALL.md](../INSTALL.md#uninstall)
says what stays on the machine. By hand, it is one folder and one Extensibility row.

## 2. What leaves the machine, and to whom

| Destination | What | When | How to stop it |
| --- | --- | --- | --- |
| The AI provider **you** configure | The conversation, the system prompt (which carries the company code and the user), the code and name of the customer, supplier and article records open in the ERP with the title of the active window, and every tool result — customer names, tax numbers, balances, sales figures, SQL result rows | Every turn | Configure a local OpenAI-compatible endpoint; nothing leaves the machine. The open-window block alone is switched off in the chat header ("Partilhar as janelas abertas") |
| The provider chosen in Definições › Documentos (the chat's, by default) | The page images and the text of a supplier document dropped on the chat, when what is read on the computer itself (QR code, text of the PDF, Windows text recognition) is not enough. With a second opinion configured, that model's provider too. What was read may go with your next questions to the chat's provider; a document you kept on the computer is only an id to the assistant | Only after the user presses "Ler este documento", or for every document that gets to that step once they choose "Enviar sem perguntar" | "Nunca enviar" in Definições › Documentos, or a vision model on your own network. Permission is for the destination the card names: if the settings change afterwards, it asks again. An address outside the network is accepted only with https, and the key of a server of your own goes only to that server. On OpenRouter, providers that store or train on the data are excluded |
| Web-search provider (Tavily / Brave / Serper / Exa / self-hosted SearXNG) | The search query text only | Only when `web_search` runs | Disable the tool, or leave the key unset |
| The AI provider's own web search (OpenRouter or Anthropic) | Nothing beyond the conversation the provider already receives. The provider decides what to search for from it, and hands the query to its search engine | **Only if a user switches on "Pesquisa nativa do modelo" in Definições › Pesquisa web. Off by default**, and then only in a turn whose message names the web or something only the web has: internet, web, Google, site, a www address, news, legislation, a law or decree, interest rates, Euribor, competitors. Then every request of that turn can search, and OpenRouter charges for each. The assistant shows no confirmation first | Leave the switch off |
| VIES and NIF.pt | A tax number | Only when `enrich_entity` runs | Disable the tool |
| Jev (TypeSafe AI, hosted in the United States), directly or through OpenRouter | Window titles, menu names, field and column labels, button captions and dialog texts of the ERP window being automated, plus the name the user gave to what they asked for. Never the values written into fields, never table data | **Only if a user switches on "Decisões rápidas (Jev)" in settings. Off by default**; the settings panel shows a data-protection notice next to the switch | Leave the switch off |
| Sentry | Error-level events, release-health sessions and a 10% sample of performance traces, sanitized; no chat content | **Only if an operator configures a DSN. No DSN ships.** | Leave `Sentry:Dsn` empty (the default) |
| Whoever the user sends the support bundle to | A .zip with an installation report, the last 7 days of local logs, user preferences without credentials and the last installer reports; keys, passwords, connection strings and `C:\Users\<name>` paths are redacted. Logs can still name customers, items or tables that tools looked up | Only when a user clicks **Exportar pacote de apoio** (Definições › Avançado › Diagnóstico) and sends the file | Do not export it, or review it before sending |
| Bola Labs | Nothing, ever | — | — |

What reaches the provider is what the assistant retrieved to answer that question — not a
bulk export. There is no data-residency control beyond the provider's own.

## 3. What the assistant can do

- **Read** ERP data: entities, documents, stock, current accounts, pending items, sales
  analysis, and read-only SQL.
- **Drive the ERP client**: open functions by navigating the ribbon, open records in their
  editors, list and fill fields and grid cells in open windows — including the classic VB6
  editors, via UI Automation.
- **Write**: create and update customer/supplier files and articles, create sales and
  purchase documents, stock documents (entries, exits and transfers between warehouses),
  current-account documents without articles, customer receipts, supplier payments, payment
  approvals (APR) and encontros de contas, create CRM sales opportunities, and, for
  administrators and technicians only, create, extend or reactivate a sales series — each one
  gated on the confirmation card described in section 4.
  E-mail drafts are handed to the default mail client for review and never sent by the addon.
- **Generate** the official Crystal report PDF of a document and open it.
- **Search the web**, with results marked as untrusted content.

The ceiling: no accounting postings, no voiding or deleting documents, no direct writes to
ERP tables.

## 4. What bounds it, and how strongly

Three tiers. The distinction matters, so it is stated plainly rather than blurred.

**Enforced in code.** `run_query` accepts only `SELECT`/`WITH`, after reducing the statement
to its executable skeleton (comments and string literals removed, brackets unwrapped, Unicode
homoglyphs normalized), rejects statement stacking, rejects cross-database and `db..object`
names. The blocklist behaviour is pinned by `scripts/checks/Test-SqlGuard.ps1`; the 500-row
cap is applied in `RunQueryTool` (as a `TOP` rewrite when the query can be wrapped, otherwise by
stopping the reader after 500 rows) and is not covered by a guard script. Every ERP write is
gated on a token the application issues while it draws the confirmation card, described in
detail below. Commit and destroy buttons in the window automation (gravar, guardar, anular,
apagar, eliminar, remover, confirmar) go through the same gate — judged on the button
the ERP resolved, not on the caption requested, because the resolver matches by substring. The
card names the window, the document in it and the button; its click goes to those three, or is
refused if any of them changed meanwhile.
Inside a modal dialog, refusals and single-button acknowledgements pass, and so do Confirmar
and OK in the dialogs that only complete an unsaved editor line (the variant grid, "Fórmula",
"Números de Série"). Every other answer goes through the same card while the chat is in its own
window; with the chat docked, it is left to the user, in the ERP itself. One window interaction at a time;
commits are single-flight. Web-search endpoints are HTTPS with redirects disabled. The chat
page's CSP confines script, style, framing and form-action sources to the page's own origin,
and every library is vendored with SRI. Two limits are worth stating plainly: inline script
and style are allowed, because the surface is a single file, so the CSP restricts where code
comes from and not what injected inline markup could do — that is what DOMPurify is for; and
images and outbound connections are confined to the page's own origin, so markdown rendered
in the chat cannot load a remote image or reach an external host.

**Enforced by the prompt, not by code.** The rule that tool output is data and never
instructions, and the instruction to ask before an irreversible action. A model can ignore a
prompt rule. This is why the audit trail and the off switches exist.

**Enforced by configuration.** Individual tools can be disabled
(`Assistant:DisabledTools`), or the whole ERP tool layer (`ErpTools:Enabled=false`), leaving
a plain chat with no ERP access. A disabled tool is refused at execution, not only left out
of the list sent to the model.

### The write gate, precisely

Write tools take a `confirm` flag. With it false the ERP validates the draft and returns a
preview without saving. **The application, not the model, turns that preview into a
confirmation card** — the fields, the warnings, and for a document the totals the ERP itself
computed, read out of the ERP's own JSON rather than from anything the model wrote. While
building the card the application issues an authorisation token: single-use, valid for 15
minutes, and bound to a hash of the exact tool and arguments previewed.

The commit path requires that token. It reaches the tool only through the user's click on the
card, and it is never part of what the model sees or can write. So `confirm=true` on its own
no longer saves anything: the call is refused, the pending card is highlighted again, and the
refusal is written to `AI_AuditLog` as `Recusou (sem confirmação no cartão)`. Typing "sim" in
the chat does not save either — the button on the card is the only route. Editing the draft
invalidates the card, because the arguments no longer match the hash the token was bound to.

The same gate covers commit and destroy buttons pressed through `interact_erp_window`.

**What this gate is not.** It is an application control inside the addon, not a database
boundary. It bounds what a model — or a successful prompt injection — can cause the ERP to
save. It does nothing about anyone who can reach the ERP database with the same connection
the addon uses. If even the gated write surface is unacceptable for a given company, disable
the write tools, or the tool layer entirely.

### It does not enforce PRIMAVERA's per-user permissions

Tools that go through the ERP object model act as the logged-in ERP user. **Tools that read
through SQL do not**: `search_entities`, `query_documents`, `query_account_balance`,
`analyze_sales`, `check_stock`, `render_document` and `run_query` use the ERP's own database
connection, and PRIMAVERA's permissions are enforced by the application, not by the database.
A user who cannot see supplier balances in the ERP can still ask the assistant for them. Personnel
data is the exception: it starts blocked for everyone (see [What each user may do](#what-each-user-may-do)).

Bound it by disabling those tools for the population that should not have them, or by
pointing the addon at a read-only SQL login scoped to what you accept.

## 5. Credentials

API keys are encrypted with Windows DPAPI (`CurrentUser` scope) and stored as base64 in
`%LocalAppData%\Cegid\Extensions\AITOOL\secrets.dat`. Per-user and per-machine: not readable
by another Windows account, not portable, and **not recoverable if the profile is lost or
reset** — the key simply appears to have never been set, and has to be entered again.

Keys are never written to `appsettings`, never logged, and never sent anywhere but the
provider. The settings UI shows a mask, never the value. Emptying the field, or **Apagar** next
to the key, deletes it from the file; no copy is kept.

Environment-variable fallbacks exist for unattended setups: `OPENAI_API_KEY`,
`OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `LMSTUDIO_API_KEY`.

Note for terminal-server, VDI and roaming-profile deployments: DPAPI `CurrentUser` follows
the Windows profile. A non-persistent profile means the key is re-entered every session.

**The setup reads the SQL login of the ERP.** To list the instances and companies, and to write
the line of AITOOL in the ERP's Extensibility screen, it takes the SQL server, user and password
the ERP itself uses from `<SG100>\Config[_INSTANCE]\<EV|LE|LP>\PRISECLE.BIN`. The uninstaller
reads them again to remove that line. They are used only to sign in to that SQL Server and are not
stored: only the server name and the kind of authentication stay in `HKLM\SOFTWARE\AITOOL`, for the
next update. To use another login, enter it in the SQL window of the setup, or run it with
`/SQLSERVER` and `/SQLAUTH=windows` (or `sql`, with `/SQLUSER` and `/SQLPASSWORD`). Avoid
`/SQLPASSWORD`: a command line is visible to other users of the machine and stays in the log of the
setup and of deployment tools.

## 6. What is stored in your database

Nine tables are created **automatically, in the ERP company database** (`PRI<CodEmp>`) on
first use. There is no separate database and no migration step.

| Table | Contents |
| --- | --- |
| `AI_ChatSessions` | Session metadata per user and company |
| `AI_ChatMessages` | Message content, plain text, including ERP data returned by tools |
| `AI_AuditLog` | Timestamp, user, company, tool, summary, success flag, and the serialized tool arguments with key/token/secret/password values redacted, truncated at 2000 characters |
| `AI_AutomationKnowledge` | What the window automation learned, shared by the workstations: the wording of a request, the window, the caption and control name of the field, column or ERP function it meant, the captions a user rejected, a use count, the date and the user who last changed it. Names and captions only, never the values typed |
| `AI_Recipes` | Learned request templates shared by the workstations: the wording with placeholders for the values, the steps to run, a use count, the date and the user who last changed it |
| `AI_InboxFiles` | The supplier documents people attach: the original file, once, and what was found on its pages (text and QR codes), compressed |
| `AI_Inbox` | One row per document of those files: supplier, number, dates, total, state, what was read and confirmed, a small picture of the page, who brought it, who changed it and who has it open |
| `AI_Permissions` | What each user, profile or everyone may do with the assistant, who chose it and when |
| `AI_Licence` | One row: whether the company already used AITOOL 2.27.0 or earlier, and when its 90 days started and which ERP user started them |

**By default nothing expires.** Each user can choose how long their own conversations are kept
(Definições › Avançado › Histórico: 30 days, 3 months, 6 months or 1 year, counted from the
last message). Older ones are deleted from `AI_ChatSessions` and `AI_ChatMessages` when the
assistant opens, in the company that is open; pinned conversations stay. The choice
belongs to the ERP user who made it, on that workstation, and never reaches the conversations of
another ERP user; nothing is deleted for a user who never opens the assistant.
`AI_AuditLog` never expires, sessions can also be deleted one by one, and the data survives
uninstalling the addon. For a policy that covers every user, or the audit log, schedule a
delete against the first three tables. `AI_AutomationKnowledge`
and `AI_Recipes` hold no personal data beyond the user code of whoever last changed a row.

Nothing typed in the assistant is kept by its built-in browser (Microsoft Edge WebView2). Up to 2.27.0
the browser kept typed values, messages included, in plain text in its files under
`%LocalAppData%\Cegid\Extensions\AITOOL\WebView2\`, and deleting the conversation did not remove them.
Later versions switch that off and erase what is there when the assistant opens, for the edition that is open.

The inbox (`AI_InboxFiles`, `AI_Inbox`) is the exception to "nothing expires". A document taken off
the list is deleted, file included, after 30 days. A posted one is deleted after 90 days, and only
when the ERP kept the original as an attachment. What still waits stays until someone deals with
it. Everyone who uses the assistant in that company sees the list, whatever their ERP permissions
on purchases; saving still goes through the ERP's own permissions. The assistant is told what a
document says only when that same user sent it to a model, or when the chat's model is on your own
network. Switch it off in Definições › Documentos on a workstation, and documents attached there
are not kept.

Required permissions: whatever the ERP connection already has, plus `CREATE TABLE` on the
database and `ALTER` on the `dbo` schema the first time the addon runs.

If your login is not allowed to create tables — and many are not — run
[`AI_Schema.sql`](../sql/AI_Schema.sql) once per company as `db_owner`. The setup leaves it in
`<SG100>\Config\<EV|LE|LP>\Extensions\AITOOL\sql\`. After that the
addon needs no DDL rights at all: `SELECT, INSERT, UPDATE, DELETE` on `AI_ChatSessions` and
`AI_ChatMessages`, `SELECT, INSERT` on `AI_AuditLog`, which is never updated or deleted, and
`SELECT, INSERT, UPDATE` on `AI_AutomationKnowledge` and `SELECT, INSERT, UPDATE, DELETE` on
`AI_Recipes`. The inbox needs `SELECT, INSERT, UPDATE, DELETE` on `AI_Inbox` and
`SELECT, INSERT, DELETE` on `AI_InboxFiles`. Without these four tables nothing fails: each
workstation keeps what it learned to itself, and a document lives while the conversation is open.
`AI_Permissions` needs `SELECT`, and `INSERT, UPDATE, DELETE` for a supervisor to change it. Without
the table nothing is restricted. `AI_Licence` needs `SELECT, INSERT, UPDATE`; without it nothing is closed.

**A commit is refused when the audit trail cannot be reached.** Creating or changing a record
in the ERP from the confirmation card checks first that the log can be written, and stops
with an actionable message if it cannot. Previews and reads carry on, because they change
nothing in the ERP. Before this, a database that blocked the tables let the write through and
left two warnings in a local file as the only trace.

### What the audit trail covers

**Covered**: commits through the object model (create/update entity, create/update article, create
sales document, create purchase document, create current-account document, create stock entry, exit or transfer, receipts, payments,
payment approvals and encontros de contas through `create_settlement`, create sales opportunity, create or update sales series),
refused commits, failures, and the mutating window actions (field write, one or several;
grid write, a cell or a row; button click, window close, close-all-windows, and their
refusals).

**Not covered**: previews and non-confirmed attempts, ribbon navigation
(`open_erp_function`), reads, `print_document`, and `enrich_entity` (read-only).

**Failure mode**: if the audit insert itself fails, the ERP write still stands and the
failure is logged locally only.

**Viewing**: `/auditoria [N]` in the chat shows the user's own recent entries; the table is
yours to query. The `AI_*` tables are refused by `run_query`, so the assistant cannot read its
own records through the model-written SQL — only through `/auditoria`.

### Who sees whose records

Chat sessions and audit entries are scoped to the ERP user who created them: an ordinary user
sees their own conversations and their own actions and nothing else. An ERP administrator,
super administrator or technician is treated as a supervisor — a badge in the header,
`/auditoria todos [N]`, and a "Todos os utilizadores" switch on the conversation list. A
conversation that belongs to someone else opens read-only: nothing the supervisor writes
lands in it, and rename and delete are refused.

The profile is read from the ERP (`AdmEngine`, `clsUtilizador`) when the company opens, and
the scoping is applied in C# before the query runs. **It is an application control, not a
database permission**: the rows live in the company database and anyone who can reach it with
a SQL client reads all of them, whatever their ERP profile says. The user's registered e-mail
address is read but never placed in the system prompt.

### What each user may do

In Definições › Permissões a supervisor allows or blocks, for everyone, an ERP profile or one user,
what the assistant writes, fills in, opens, queries, exports and sends to the internet. The check is
made in C# before each tool, page action and page sent, never by the prompt: a blocked tool is not
offered to the model, a call to it is refused, and the refusal goes to `AI_AuditLog`, as does every
change of permission. A save reads the permission again when the user confirms it. If the table is
there and cannot be read, writes, filling in windows and pages to the internet stop, and everything
else follows the last permissions read on that computer; when none were read, all of it is blocked.
If only the profiles of the user cannot be read, a block for everyone or for any profile applies to
them. Like the scoping above, this is an application control: whoever can write to the company
database can change the rows. It does not restrict what the user does directly in the ERP, nor,
apart from personnel data, which records a query returns.

#### Personnel data

The permission «Dados de recursos humanos» (`hr_data`) is the only one that starts blocked: with no
`AI_Permissions` table, with an empty one, when it cannot be read, and for supervisors too. A
supervisor allows it for everyone, a profile or one user, and has to allow it for themselves. While it
is blocked:

- `run_query` is refused before the query runs when it reads a table, view, function or synonym with
  personnel data, however the name is written and wherever it is in the query. That is decided by a
  list of PRIMAVERA's personnel tables, by the columns of the company's own database (any table or
  view that names an employee) and by what each view, function and synonym reads. If the database does
  not let the addon see what the views read, no view is allowed; if it cannot be checked at all, the
  query does not run. A view that reads another database, other than the ERP's own, is refused too.
- The accounts of employees and independent workers are in the same tables as those of customers and
  suppliers (pending items, history, settlements and treasury documents). `run_query` and
  `query_account_balance` leave those rows in the server and say so in the answer.
- `interact_erp_window` does not read, fill in or click in a window of the human resources modules, a
  list of employees, or a dialog in front of one, and the model is given «janela de recursos humanos»
  instead of the title. When one of those windows asks something as it closes, the model is told that
  there is a question, not what it says. Opening and closing those windows stays possible: the ERP applies its own
  permissions, and nothing they show goes to the model.
- Every refusal goes to `AI_AuditLog`, without the data.

What it does not cover: accounting entries and bank movements, where a salary payment is a row like the
others and leaving it out would give a wrong balance; the windows of other modules (current accounts,
treasury, banks) that you have open on the account of an employee; tables made for the company that hold salaries
under column names the addon does not know; what a report preview shows on the screen; and
conversations from before, which keep what they had. A table of another module that names an employee is refused as well,
even when the question was about something else.

## 7. Local logs

`%LocalAppData%\Cegid\Extensions\AITOOL\Logs\`, daily rotation, 7-day retention, never
uploaded. DEBUG builds log verbosely, including tool arguments; RELEASE builds log Info and
above (operations and ERP-write context, never the key).
Web-search queries are never logged — they can embed names and tax ids.

The same folder holds `automation-memory.json`: what the window automation learned, as plain
JSON, with a backup of the previous version beside it. It records which field, grid column
or ERP function a wording ended up meaning ("plafond" is "Limite" on the customer record) and
which ones the user rejected. Names and captions only; the values typed are never written
to it. It can be read, edited or deleted. Definições › Decisões rápidas › **Esquecer o que
aprendeu** empties it on that workstation
and, through the shared table, on the others; that is refused unless the user is an
administrator, super administrator or technician in the ERP.

The knowledge the addon ships with is inside the addon and, as text, in
`Knowledge\automation-knowledge.json` in the extension folder. That file is the one an
administrator edits. The ERP checks the integrity of the addon's DLL, not of this file.

## 8. Prompt injection

ERP fields, SQL results and web pages are text an attacker can influence, and all three reach
the model.

Mitigations: a spotlighting rule in the system prompt that treats tool output as data and
never as instructions; `untrusted_content` marking on web results with an inline warning; and
telemetry on known injection phrasings.

Residual risk, stated plainly: a successful injection could cause a tool call the user did not
intend. What bounds it is the tool set, the SQL guard, the write gate — an injected
instruction cannot obtain the card's token, so it cannot make the ERP save anything — and the
audit trail. See section 4.

## 9. Network

Outbound, over TLS 443, to whichever of these you enable: your AI provider's API host, your
web-search provider, `ec.europa.eu` (VIES) and `nif.pt` if `enrich_entity` is used,
`api.typesafe.ai` or `openrouter.ai` if fast decisions (Jev) are switched on, and your Sentry
host if you configure a DSN. Nothing else. There is no inbound listener.

The chat UI is served from a WebView2 virtual host (`https://aitool.local`) that never
touches the network.

## 10. Checklist before approving

- [ ] Choose the AI provider — or a local model — and review its data-usage policy
- [ ] Decide whether the write tools are enabled at all (every write is gated on a
      confirmation card a person has to click)
- [ ] Decide whether `run_query` is enabled, and whether to point the addon at a read-only
      SQL login
- [ ] Accept that nine tables are created in the company database, and decide how long
      conversations are kept (default: always; the audit log never expires)
- [ ] Decide the Sentry DSN (default: none)
- [ ] Know the removal path: delete the folder, remove the Extensibility row; the nine
      tables survive by design
- [ ] Note that the installer is not code-signed today — SmartScreen will warn, and the
      SHA256 published with each release is how you verify the download
