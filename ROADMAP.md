# Roadmap

**English** | [Português](ROADMAP.pt.md)

AITOOL already answers from PRIMAVERA, fills its windows and saves documents, receipts and
payments from a card you click. With AITOOL Pro it also reads the supplier invoices you drop on the chat. Next,
it takes care of the whole pile, checks it against e-Fatura, and turns collections by MB WAY into
receipts. Every item ships only after it works in a real PRIMAVERA ERP, and
nothing here is a promise of a date: the [README](README.md) describes what exists today, and
the [CHANGELOG](CHANGELOG.md) what each version added.

Items marked **Pro** need an AITOOL Pro licence key ([COMMERCIAL.md](COMMERCIAL.md)).
What was released up to 2.27.0 stays free in companies that already used AITOOL 2.27.0 or earlier; in the
others, creating records and documents is free for 90 days from when they start them ([details](docs/LICENSING.md)).

| Status | Meaning |
| --- | --- |
| **Next** | Designed and planned for the coming versions |
| **Exploring** | Being studied before it is planned; tell us which one you need in [Discussions](https://github.com/BolaLabs/AITOOL/discussions) |
| **Direction** | Where the product is heading after that |

## Recently shipped

| Version | What it brought |
| --- | --- |
| 2.29 | Stock entries, exits and transfers, and serial numbers, from the chat; articles changed by asking; four ready-made skills; personnel data blocked until a supervisor allows it; discounts on article variants and supplier orders corrected |
| 2.28 | Supplier invoices read from a PDF, a photo, an e-mail or an electronic invoice, with a shared inbox (Pro); permissions for each user; lessons and the user guide inside the assistant; AITOOL Pro keys and the 90 free days; what was typed in the chat no longer stays on disk |
| 2.27 | A daily summary on the start screen; the origin of the data under each answer, with the amounts that are not in it; tables saved as Excel files; the right overdue amount for suppliers; a period for keeping conversations, chosen by each user |
| 2.26 | Credit notes and returns, by lines or for a whole invoice, with origin and reason; current-account documents without articles (NCF, NCC); new series from a card; another date and a credit-limit warning on the card; one model round less per sales document and quicker opening of ERP functions |
| 2.25 | A new invoice opens in a new editor even with a saved one on screen; a question when an article name fits several; document types named by their description; learned requests kept complete |
| 2.24 | The document type chosen in a new editor (VFA, ECL…); purchase and internal document lines that no longer leave the ERP stuck; requests with several actions run in order; misspelt customers found and used |
| 2.23 | An animated "A abrir no ERP" card while the assistant opens an ERP window, and a Consulta de Pendentes that no longer stays half built; a document that does not exist is reported instead of opened blank; printing to PDF no longer hangs on a waiting ERP window |
| 2.22 | Requests from the user guide reach the right tool on the first message; articles found by name in editor lines and warehouses by the company's codes; keep typing while it answers; a clearer confirmation card; serial-number articles and unknown codes stopped before the ERP's own error dialogs |
| 2.21 | The chat keeps working while an ERP window blocks the rest; variant grids and the "Fórmula" dialog filled from one sentence |
| 2.19 | Approval of supplier invoices for payment (APR); the settlement editor filled and distributed |
| 2.18 | Purchase documents, receipts, payments and account offsetting, each saved only from its card |
| 2.16 | The assistant knows the record and the window you have open, with no selector |

## Next

### A month of supplier invoices at once · Pro

With AITOOL Pro the assistant already reads the invoices you drop on the chat, one card for each, and keeps them in
an inbox the team shares. What comes next is the pile:

- **Documents that arrive on their own**, from a folder or a mailbox you choose. They are read and
  checked before you look; nothing is posted without your click.
- **The order behind the invoice.** The lines compared with the purchase order or the goods
  receipt: what was ordered, what arrived, what was charged.
- **What is missing, asked for you.** A draft e-mail to the supplier when a page, a legible QR code
  or a valid tax number is missing.

The approval for payment and the payment follow from the same list, each with its own card.

### Purchases and sales checked against e-Fatura · Pro

*"Que compras estão no e-Fatura e não estão no ERP?"* The assistant reads e-Fatura through the
AT's own consultation service and compares the invoices your suppliers reported with the
purchase documents in the ERP, by tax id, number and ATCUD: what is missing, what differs in
amount, what is in the ERP twice. The same check runs the other way, *"A AT recebeu todas as
faturas de outubro?"*, for the invoices the ERP issued. Anything missing can then go through
the invoice reader above. It signs in with a sub-user of your company created in the Portal
das Finanças for consultation only.

### Collections by MB WAY and Multibanco, settled as receipts · Pro

*"Cobra os vencidos da SOFRIO por MB WAY."* With your own payment provider account (EasyPay,
ifthenpay, SIBS or Stripe), the assistant creates the MB WAY request or the Multibanco
reference for the pending invoices, checks which were paid, and prepares the receipt for each
one on a confirmation card. Your provider key stays encrypted on your machine.

### Reports and presentations from live ERP data

*"Faz a apresentação do mês para a administração."* PowerPoint, Excel and Word files, or
OpenDocument for LibreOffice, built on your own machine from the figures the assistant read in
the ERP, with the query behind each chart. Nothing is uploaded to make them.

### SAF-T checked before it is sent

*"Verifica o SAF-T de setembro."* The file the ERP exported is checked against the AT schema and
against the ERP itself: gaps in numbering, ATCUD, exemption codes, tax ids, totals. Sending it
stays with the ERP or the AT portal.

### A business memory you can see

Default series, a customer's usual terms, house rules: the assistant remembers what you teach
it, in your company's own SQL Server, with where each fact came from. A panel shows everything
it learned, and anything there can be corrected or deleted.

### Every document by e-mail

E-mails that carry the document's official PDF as an attachment, ready for you to review and
send.

### One retention rule for the whole company

Each user already chooses how long their own conversations are kept. Next: one rule set by the
administrator, for every user and for the audit entries.

### Every answer cheaper and quicker

The assistant's fixed instructions and tool descriptions sent once and reused (prompt caching)
instead of on every step, measured on the same requests in the real ERP. You pay your own AI
provider, so this is money you keep.

## Exploring

- **A fuller daily summary.** Yesterday's sales and documents waiting for approval, next to the
  overdue items, low stock and ending series the start screen already shows.
- **From opportunity to sale.** Move a CRM opportunity to its next stage, log the first contact
  and open it by its code, with the company's own sales cycle.
- **Saved views.** Keep an answer as a view that refreshes with the ERP's data.
- **A second approver above a limit.** Writes above an amount wait for a person with the
  authority to confirm them.
- **A public skills collection.** Skills reviewed publicly, by pull request, and installed from
  Settings.
- **Bank reconciliation.** Bank statements (ISO 20022 camt.053 files first, open banking later,
  under your own contract) matched against pending items, with each receipt on a card.
- **Supplier payment files.** The approved payments as a SEPA file for you to upload to your
  homebanking, with a warning when a supplier's IBAN changed recently.
- **Microsoft 365 and Google Workspace.** Reports saved to OneDrive, SharePoint or Google Drive,
  Outlook drafts with the official PDF attached, a summary posted to a Teams channel.
- **Online shop orders.** Today's WooCommerce, PrestaShop or Shopify orders prepared as ERP
  documents, each one on its card.
- **CTT shipping labels.** The label for a delivery note, from your own CTT account.
- **A browser that works in your session.** Portals such as e-Fatura, Segurança Social Direta
  or a supplier's site opened in a window of the assistant where you sign in yourself; it
  reads and downloads, and any button that submits stays yours.

## Direction

- **Connectors to other systems.** An MCP client so the assistant can use tools other systems
  expose, with the same per-tool switches and audit.
- **Invoicing public entities.** The contract and commitment references an electronic invoice
  to the State needs, checked before the ERP issues it.
- **Signing proposals and contracts** with the Chave Móvel Digital.
- **WhatsApp.** A reminder or a document sent from the chat through WhatsApp, drafted by the
  assistant and sent by you.

## What does not change

- **Nothing is saved without your click.** Every document, record and payment is shown as a
  card first; only the card's button saves.
- **It runs where you decide.** On your ERP, with your AI provider or a model on your own
  network. No Bola Labs server in the path.
- **Every write is audited** in your company's own database.
- **No automatic posting** of accounting movements, and no fiscal document issued outside the
  certified ERP.
- **Nothing fiscal or financial is submitted for you.** SAF-T, declarations and communications
  to the AT stay with the ERP or your portal session, and payments with your bank. The
  assistant checks, reconciles and prepares.
- **Your passwords stay yours.** The assistant never stores your Portal das Finanças,
  Segurança Social or bank passwords; you sign in to those portals yourself. What it does keep,
  the e-Fatura consultation sub-user and a payment provider key, stays encrypted on your
  machine and never reaches Bola Labs.
- **Skills never carry code.** They are reviewed text instructions that combine the assistant's
  own tools, with the same card and the same audit.
