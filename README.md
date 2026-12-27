**English** | [Português](README.pt.md)

<div align="center">

<img src="docs/assets/hero.svg" alt="AITOOL, the AI assistant inside Cegid PRIMAVERA v10" width="920">

# AITOOL for PRIMAVERA

**The AI assistant that works inside PRIMAVERA: on your machines, with your model, and nothing saved without your click**

Ask about your data, open any screen by name, fill windows and create documents in plain language.
No vendor account and no metered credits. The free Community edition has no per-seat licence.

[![Latest release](https://img.shields.io/github/v/release/BolaLabs/AITOOL?label=release&color=1E3A5F)](https://github.com/BolaLabs/AITOOL/releases/latest)
[![Download](https://img.shields.io/badge/Download-installer-D9A441)](https://github.com/BolaLabs/AITOOL/releases/latest)
[![License: Community](https://img.shields.io/badge/License-Community%20(free)-D9A441)](LICENSE)
[![PRIMAVERA v10.20+](https://img.shields.io/badge/PRIMAVERA%20v10.20%2B-Evolution%20%C2%B7%20Executive-1E3A5F)](#install)

**[Download](https://github.com/BolaLabs/AITOOL/releases/latest)** ·
[Install](#install) ·
[Watch the film](https://bolalabs.pt/en/aitool/#filme) ·
[User guide](docs/USER-GUIDE.md) ·
[Security](docs/SECURITY-AND-PRIVACY.md) ·
[Português](README.pt.md)

</div>

---

## Why AITOOL

<table>
<tr>
<td width="33%" valign="top">
<img src="docs/assets/pillar-runs.svg" width="48" alt=""><br>
<b>Runs where you decide</b><br>
Inside the ERP, on your machines. No Bola Labs server in the path. OpenAI, Anthropic,
OpenRouter, any compatible endpoint, or a local model where nothing leaves the building.
</td>
<td width="33%" valign="top">
<img src="docs/assets/pillar-works.svg" width="48" alt=""><br>
<b>Works in the ERP, not beside it</b><br>
Answers from the ERP's live data (pending items through the ERP's own query), opens any screen
by name, fills the sales, purchase and internal editors by text, and creates documents, receipts
and payments.
</td>
<td width="33%" valign="top">
<img src="docs/assets/pillar-confirms.svg" width="48" alt=""><br>
<b>Shows before it saves</b><br>
The ERP validates every write first. The save needs your click on a confirmation card, and
every save, refusal and failure goes to an audit table in your database.
</td>
</tr>
</table>

## What you can ask

One request per area of the ERP. Those marked **saves** wait for your click on the card.

| Area | You type | What happens |
| --- | --- | --- |
| **Documents** | *"Faz uma fatura à SOFRIO com 2 A0002"* · **saves** | A preview with the ERP's totals, then a card with **Gravar documento** |
| **Editor lines** | *"Põe uma linha de 3 A0002 a 250 €"* | The line is written through the editor's own events; the ERP computes it |
| **Variants** | *"Põe 2 do I0001 com DDR2-1024 e MT2200 e 1 com DDR2-512 e MT2500"* | The ERP's variant grid is filled and confirmed: one line per variant under the article |
| **Formulas** | *"Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento"* | The measures go into the ERP's "Fórmula" dialog; the line takes the quantity it computes |
| **Receipts and payments** | *"Faz um recibo ao cliente SOFRIO de 100 euros"* · **saves** | Oldest debts first, the last one in part; every document and amount is on the card |
| **Approvals** | *"Aprova para pagamento as faturas do fornecedor F0003"* · **saves** | The ERP's APR document: the invoices move to Aprovada, nothing is paid |
| **Supplier invoices** · Pro | Drop the PDF or the photo on the chat · **saves** | The QR code and the lines become a card; the purchase document shows the ERP's totals next to the invoice's |
| **Questions and screens** | *"Quais os pendentes da SOFRIO?"* | The ERP's own pending-items query, as KPI cards and a live table |
| **Official PDF** | *"Imprime a fatura FA C/4"* | The series' report with ATCUD and QR; the card offers Ver, Imprimir and Guardar como |

<details>
<summary><b>More examples, by area</b></summary>

**Documents and records** · **saves**
- *"Faz uma proposta à SOFRIO com 2 A0001"*: a sales document with the ERP's prices and totals
- *"Lança a fatura do fornecedor F0003, documento FT 2026/123, 5 A0002 a 300 euros"*: a purchase document
- *"Cria o artigo AIT1018 'Cabo HDMI 2 m', unidade UN, IVA 23"*: an article record; the VAT code is never guessed

**Filling the editor**
- *"Muda a quantidade da linha 2 para 5"*: that line changes, the others stay
- *"Põe o cliente SOFRIO"*: the customer goes into the document and the ERP's name is read back
- *"Põe um I0001, que eu escolho as variantes na grelha"*: the grid opens for you, and the chat keeps answering in its own window

**Receipts, payments and account offsetting** · **saves**
- *"Paga 200 euros ao fornecedor F0001"*: a supplier payment
- *"Faz um encontro de contas do cliente SOFRIO de 150 euros"*: account offsetting (encontro de contas) between the customer and its supplier
- *"Recebe tudo o que o cliente MICROSOFTPOR deve"*: a receipt for the whole balance, credit notes included
- In the settlement editor, *"Põe 500 em valor a liquidar e distribui"*: Distribuição Automática spreads the amount over the oldest pending items; only Confirmar saves, through the card

**Screens and documents**
- *"Abre o explorador de vendas"*: the screen opens from the ribbon, in whatever module it lives
- *"O que tenho aberto no ERP?"*: the open windows and any ERP dialog waiting for an answer

</details>

The exact words for everything else: the [user guide](docs/USER-GUIDE.md).

## See it

<img src="docs/assets/shot-editor.png" alt="The SOFRIO sales editor filled from one sentence: two I0001 variants, each under its aggregator line, with the ERP's totals" width="920">

<sub>An editor filled from one sentence, with prices and totals computed by the ERP.</sub>

<table>
<tr>
<td width="33%" valign="top"><img src="docs/assets/shot-pendentes.png" alt="SOFRIO's pending items: 58,305.53 EUR in 20 documents and a table of the five largest"></td>
<td width="33%" valign="top"><img src="docs/assets/shot-documento.png" alt="An invoice previewed with the ERP's totals and the Gravar documento and Não gravar buttons"></td>
<td width="33%" valign="top"><img src="docs/assets/shot-auditoria.png" alt="The audit log with the latest actions, user and outcome"></td>
</tr>
<tr>
<td><sub>Real data, with the ERP's own query.</sub></td>
<td><sub>Validated by the ERP, saved only on your click.</sub></td>
<td><sub>Every write in <code>AI_AuditLog</code>, in your database.</sub></td>
</tr>
</table>

The [product page](https://bolalabs.pt/en/aitool/#filme) has a one-minute film of the assistant at work.

## Nothing is saved without your click

<img src="docs/assets/write-gate.svg" alt="Ask, the ERP validates, your click, saved and audited. Typing &quot;sim&quot; in the chat saves nothing." width="920">

- Every write goes through the PRIMAVERA business objects: the ERP's validations run and the numbering is the ERP's.
- The save needs a single-use token issued with the card you see. The model never sees it, and typing "sim" is refused and logged.
- A button that saves or destroys data in an ERP window goes through the same card.
- Supervisors (the ERP's administrators, super administrators and technicians) see every user's audit trail and conversations.

**The honest limit.** Reading tools query the database with the ERP's connection, so they do not
apply PRIMAVERA's per-user permissions. Switch tools off per user, or point the addon at a
read-only SQL login. Details: [Security and privacy](docs/SECURITY-AND-PRIVACY.md).

## Runs where you decide

<img src="docs/assets/where-it-runs.svg" alt="Your network: the ERP server with history and audit, the workstations with AITOOL, an optional local model; one connection to the AI provider you choose" width="920">

- Install once on the server that holds `SG100`; every workstation gets the assistant at its next start.
- Each user brings a provider key, stored encrypted (Windows DPAPI) and sent only to that provider.
- You pay your provider directly. The session panel shows tokens and cost per request; a low-cost
  model such as `gpt-6-luna` handles day-to-day ERP work for a fraction of a flagship model.

## New in 2.29

| | |
| --- | --- |
| **Stock from the chat** | Entries, exits and transfers between warehouses, with the stock before and after on the card · **saves** |
| **Serial numbers** | Sales, purchases, credit notes and stock documents take the numbers you give, checked against the ones in stock |
| **Change an article** | Price, description, family, VAT, barcode, units and stock limits, each field before and after on the card · **saves** |
| **Four ready-made skills** | Collections of the week, articles out of stock, orders to deliver, and what is missing to close the month |
| **Personnel data blocked by default** | Employees, salaries and absences answer only to whom an ERP supervisor allows |
| **Corrected** | The discount asked for an article variant is no longer lost, a supplier order is no longer prepared as an invoice, and an invoice with a changed IBAN waits for someone to look at it |

Every release: [CHANGELOG.md](CHANGELOG.md).

## Install

<img src="docs/assets/installer-wizard.png" alt="AITOOL setup wizard" width="200" align="right">

1. **[Download the installer](https://github.com/BolaLabs/AITOOL/releases/latest)** and check its SHA256 against the release notes (the setup is not code-signed yet, so SmartScreen warns once).
2. **Run it on the machine that holds `SG100`.** It finds PRIMAVERA, checks the workstation, registers the addon in the Extensibility screen and verifies the result.
3. **Open PRIMAVERA** and, on the ribbon, open the **BOLA LABS** tab › **Assistente de IA**; choose a provider and paste your key (or point it to a local model).

**Requirements:** PRIMAVERA v10.20 or later (Evolution and Executive validated; Professional
pending a customer confirmation) · .NET Framework 4.8 · Microsoft Edge WebView2 (the setup
installs both when missing) · the ERP's SQL Server · a provider key, or a local
OpenAI-compatible endpoint such as LM Studio.

Silent deployment and manual steps: [INSTALL.md](INSTALL.md).

<details>
<summary><b>The 33 tools</b></summary>

| Tool | What it does |
| --- | --- |
| `search_entities` | Searches customers, suppliers and articles by name, code, tax id (NIF) or city |
| `get_entity_details` | Full details of a customer, supplier or article whose record is open in the ERP |
| `get_pending_items` | Pending documents per entity, or across all entities; accepts date arguments |
| `query_account_balance` | Current-account balance for a customer/supplier, with aging buckets |
| `query_documents` | Searches sales and purchase documents by type, entity or date |
| `analyze_sales` | Sales by customer, article or period; top-N and period comparison, net of credit notes and returns |
| `check_stock` | Current, minimum and maximum stock of an article per warehouse, and its serial numbers in stock |
| `render_document` | Header and lines of a commercial document, shown as an interactive card |
| `run_query` | Model-written read-only SQL: `SELECT`/`WITH` only, writes and DDL blocked by a guard |
| `open_record` | Opens a record (customer, supplier, article, document, account statement) in its native ERP editor |
| `open_erp_function` | Opens any ERP function by name, navigating the ribbon |
| `interact_erp_window` | Lists windows and fields, fills fields and grid lines, clicks buttons, on .NET and VB6 windows |
| `erp_steps` | Runs a sequence of ERP steps in one call, stopping at the first failure or confirmation |
| `print_document` | The official report PDF of a document; the card offers Ver, Imprimir and Guardar como |
| `get_sales_document_types` | The sales document types of this installation, with the nature the ERP gives each |
| `get_sales_series` | The series of a document type, with default and today's validity |
| `get_article_price` | Suggested price and discount from the ERP's price rules |
| `create_entity` | Creates a customer or supplier record, saved from the confirmation card |
| `create_sales_document` | Creates a sales document with the ERP's totals, saved from the confirmation card |
| `create_purchase_document` | Creates a supplier invoice, order, goods receipt or credit note, saved from the confirmation card |
| `received_invoice` · Pro | Reads and corrects a supplier invoice dropped on the chat (PDF, photo, e-mail or XML): QR code, lines, checks, articles |
| `create_settlement` | Receipts, supplier payments, payment approvals and encontros de contas, saved from the card |
| `create_account_document` | Current-account credit and debit notes with values and VAT, no articles (a supplier's credit note), saved from the card |
| `create_stock_document` | Stock entries, exits and transfers between warehouses, with the stock before and after, saved from the card |
| `update_entity` | Updates fields of a customer or supplier record, saved from the confirmation card |
| `create_article` | Creates an article with unit, VAT code and price; the VAT code is never guessed |
| `update_article` | Changes an article: description, family, VAT, barcode, units, sale prices and stock limits, saved from the confirmation card |
| `update_sales_series` | Creates a sales series, or extends and reactivates one that ran out (administrators and technicians) |
| `create_opportunity` | Creates a CRM sales opportunity for an existing customer |
| `draft_email` | Prepares an e-mail draft you open in your own mail client; nothing is sent |
| `use_skill` | Loads a skill: a workflow written in Markdown, see [docs/SKILLS.md](docs/SKILLS.md) |
| `enrich_entity` | Fills a record from public registries by tax id (VIES, NIF.pt), with a field-by-field diff |
| `web_search` | Public web search (Brave, Tavily, Exa, Serper or SearXNG); results flagged as untrusted |

Each tool switches off individually in Definições (Settings) → Ferramentas; `ErpTools:Enabled` turns the whole layer off.

</details>

## Limits

- No accounting postings, no voiding or deleting documents.
- Reading supplier invoices from a file needs an [AITOOL Pro key](docs/LICENSING.md): a PDF, a photo, an e-mail, a ZIP, an Office document or XML. Each one waits for your click. Typing a purchase does not need a key.
- No unattended runs: every turn has a step limit and every write waits for your click.
- Tool calling is required: below roughly 8B parameters at 4-bit, local models stop being reliable.
- The interface is Portuguese (pt-PT); the assistant answers in the language you write in.

## Documentation

| | |
| --- | --- |
| [User guide](docs/USER-GUIDE.md) | Day-to-day use, with the words to type |
| [Install](INSTALL.md) | Installation, silent mode, client-server notes |
| [Security and privacy](docs/SECURITY-AND-PRIVACY.md) | What leaves the machine, what is stored, what bounds the assistant |
| [Skills](docs/SKILLS.md) | Teach it your own workflows in Markdown |
| [Configuration](docs/CONFIGURATION.md) | Every setting and environment variable |
| [Architecture](ARCHITECTURE.md) | How a turn runs, design trade-offs, the repository |
| [Roadmap](ROADMAP.md) | What comes next, and what does not change |
| [Changelog](CHANGELOG.md) | Every release |

Questions and reports: [Issues and Discussions](https://github.com/BolaLabs/AITOOL/issues), see
[CONTRIBUTING.md](CONTRIBUTING.md). Anything private (a deployment, a partnership, a security
report): <bruno@bolalabs.pt>. Partners and source licences: [COMMERCIAL.md](COMMERCIAL.md).

## License

[AITOOL Community License](LICENSE): free for any use, including commercial, and for
redistributing the unmodified installer; not open source. In companies that did not
use AITOOL 2.27.0 or earlier, creating records and documents is free for 90 days, from when they start
them, and then needs AITOOL Pro. Reading supplier invoices always needs it; questions, analysis and filling in
ERP windows stay free ([what each edition includes](docs/LICENSING.md)). Third-party components keep their own
licences ([notices](THIRD-PARTY-NOTICES.md), [distribution](DISTRIBUTION.md)). PRIMAVERA and Cegid
are trademarks of Cegid; AITOOL is not affiliated with or endorsed by Cegid
([trademarks](TRADEMARKS.md), [brand](docs/brand/README.md)).

<div align="center">

<img src="docs/assets/bolalabs-logo.png" alt="Bola Labs" width="160">

**Bola Labs** · AITOOL is developed and made available in strategic partnership, for Cegid PRIMAVERA v10 · Copyright 2025-2026 Bruno Marques

</div>
