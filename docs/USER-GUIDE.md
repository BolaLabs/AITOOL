# AITOOL user guide

For the people who use the assistant inside PRIMAVERA v10 every day: accounts, sales,
purchasing, the back office. Installation is in [INSTALL.md](../INSTALL.md); what the product
is and how it is built is in the [README](../README.md).

Every example below was run on DEMOV10, the Cegid demo company, on the version this guide
ships with. Codes such as `SOFRIO`, `F0003` or `A0001` are that company's.

**The requests used most**

| To get | Type, for example | Section |
| --- | --- | --- |
| An invoice or a quote | *Faz uma fatura à SOFRIO com 2 A0002* | [5](#5-create-documents-and-records-without-opening-the-editor) |
| A line in the open editor | *Põe uma linha de 3 A0002 a 250 €* | [4](#4-fill-a-screen-by-writing) |
| An article with variants | *Põe 2 do I0001 com DDR2-1024 e MT2200* | [4](#4-fill-a-screen-by-writing) |
| A formula article | *Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento* | [4](#4-fill-a-screen-by-writing) |
| A receipt, payment or account offsetting | *Faz um recibo ao cliente SOFRIO de 100 euros* | [5](#receipts-payments-and-encontros-de-contas) |
| Invoices approved for payment | *Aprova para pagamento as faturas do fornecedor F0003* | [5](#receipts-payments-and-encontros-de-contas) |
| An amount distributed in the settlement editor | *Põe 500 em valor a liquidar e distribui* | [5](#receipts-payments-and-encontros-de-contas) |
| What is going on | *Quais os pendentes da SOFRIO?* | [2](#2-ask-about-your-data) |
| The official PDF of a document | *Imprime a fatura FA C/4* | [2](#2-ask-about-your-data) |

Anything that saves waits for your click on the card ([section 6](#6-the-confirmation-card)).

---

## 1. Open it

The ribbon has a **BOLA LABS** tab with an **Assistente de IA** button. The chat opens docked at
the right of the ERP; the button at the top of the panel pops it out into its own window.
`Ctrl+N` starts a new conversation, `Ctrl+B` opens the list of conversations, `Ctrl+,` the
settings. Conversations are kept for good unless you choose a period in Definições › Avançado ›
Histórico; pinned ones always stay.

The first time, the settings ask for an AI key (OpenAI, Anthropic, OpenRouter, a compatible
endpoint, or a local server). Nothing else needs configuring.

## 2. Ask about your data

Write the question as you would ask a colleague. The answer comes from the ERP's own data
and, where the ERP has a query of its own (pending items, for instance), from that query.

| You write | You get |
| --- | --- |
| *Que pendentes tem o cliente SOFRIO?* | The pending documents, as cards and a live table |
| *Quanto vendemos do artigo A0001 desde 2019 e a que clientes?* | Net sales of that article, per customer |
| *Vendas por mês de 2016* | A chart and the table behind it |
| *Qual o stock do A0002 por armazém?* | Stock per warehouse |
| *Quais os 10 melhores clientes do ano passado?* | A ranking with the totals |

Each row of a table has a menu: open the record in the ERP, generate the PDF, show the
pending items. **Copiar** copies the table and **Excel** saves it as a file, with real amounts and dates. *Imprime a fatura FA C/4*
makes the PDF from the series' report, with ATCUD and QR, and the card offers Ver, Imprimir
and Guardar como.

### Summary of the day

The start screen shows what is overdue from customers and to suppliers, the
articles below their minimum stock, and the default sales series about to end. Click a line to
ask for the detail. These numbers go from the ERP to the screen and are not sent to the AI
model; only the data read to answer you is sent, when you ask. **Ocultar** turns the summary off
on that workstation.

### Where the data came from

Under each answer built on ERP data, **Origem dos dados** shows what was read, with which
filters, how many rows, and the SQL query if there was one. It also compares the amounts written
in the answer with the data read, and names the ones the assistant worked out or rounded. It
exists only in the current conversation: a reopened one no longer holds the data that was read.

### It knows what you have open

Each message carries the record open in the ERP (a customer, a supplier, an article) and the
window in front. *"Quanto deve este cliente?"* with a customer record open needs no code.
The chat header shows what is being shared and has a switch to stop it. Writing `@` and a
name brings any other record into the message.

## 3. Open any screen by name

*"Abre o explorador de vendas"*, *"abre a ficha do fornecedor F0003"*, *"abre o editor de
liquidações"*. The assistant finds the function in the ERP's own ribbon catalogue, across
every module the company has, and opens it. When the ribbon button is in view the cursor
glides to it, so you see what is being clicked.

The first time a wording is used, the card shows where it went and asks **Era isto** /
**Não era isto**. Your answer is remembered for every workstation of the company.

## 4. Fill a screen by writing

It reduces the motor effort: a person who cannot use the mouse, or prefers not
to, drives the ERP windows by text.

- *"Que campos tem esta janela?"* lists the fields of the window in front, tab by tab, with
  their current values.
- *"Põe o cliente SOFRIO"* puts the customer in the document's entity field, checks that the
  document accepts that kind of entity, and reads back the name the ERP shows.
- *"Data de hoje e condição de pagamento a 45 dias"* fills several fields at once. Words such
  as "Fatura a 45 dias" are turned into the codes the company's tables have for them; when two
  codes fit, it asks which. In documents the warehouse is a column of each line: *"põe a linha
  2 no armazém A2"*; *"armazém 2"* becomes A2 when the company has it, and when several
  warehouses fit it asks which.
- *"Uma linha do artigo A0002, quantidade 3, preço 250"* adds a document line. In the sales,
  purchase and internal-document editors the article goes into the grid and quantity, price,
  discount, description and warehouse go into the document line through the editor's own
  events, so the ERP computes the line as if you had typed it.
- *"Põe 2 do processador Intel"*: an article can be named instead of coded. The assistant
  looks it up by description and puts the code on the line; when more than one article fits,
  it lists them and asks instead of writing.
- *"Põe 2 do I0001 com DDR2-1024 e MT2200 e 1 com DDR2-512 e MT2500"*: for an article with
  dimensions the assistant fills the ERP's variant grid and confirms it; the document gets the
  article's aggregator line and one line per variant, as if you had picked them. Without saying
  which, it asks; *"abre a grelha que eu escolho"* leaves the grid open for you. If you cancel
  the grid, the ERP leaves the article's line with no variants (quantity 0): remove it with a
  right click on that line, "Remove Linha".
- *"Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento"*: for a formula article the
  measures go into the ERP's "Fórmula" dialog and the line carries the quantity the ERP computes.
- *"Lê o diálogo"* reads a message box the ERP opened, and says what each answer does. An
  answer that saves, such as "Sim" to "save changes?", comes as a confirmation card.

When the ERP opens a window that blocks the rest (the variant grid, "Fórmula", "Números de
Série", a warning), the assistant moves to a window of its own in the same place and keeps
answering; it goes back to the panel when that window closes. Turn it off in Settings →
Avançado → Comportamento.

Fields on tabs that are not in view are reached without changing tab by hand.

**What it never does on its own:** press a button that saves, cancels or deletes. Gravar,
Confirmar, Anular, Apagar and the like go through the confirmation card (section 6), and so
does answering "Sim" to an ERP dialog such as "save changes?".

## 5. Create documents and records without opening the editor

For the common writes the assistant goes straight to the ERP's business engine. Nothing is
typed into a window; the ERP validates exactly as it does when you save by hand, and the
numbering is the ERP's.

| You write | It prepares |
| --- | --- |
| *Cria o cliente Exemplo Lda, NIF 999999990* | A customer record |
| *Cria o artigo AIT1018 'Cabo HDMI 2 m', unidade UN, IVA 23* | An article record |
| *Faz uma proposta à SOFRIO com 2 A0001* | A sales document, with the ERP's prices and totals |
| *Lança a fatura do fornecedor F0003, documento FT 2026/123, 5 A0002 a 300 euros* | A purchase document |
| *Faz um recibo ao cliente SOFRIO de 100 euros* | A customer receipt |
| *Paga 200 euros ao fornecedor F0001* | A supplier payment |
| *Faz um encontro de contas do cliente SOFRIO de 150 euros* | Account offsetting (encontro de contas) between the customer and its supplier |
| *Recebe tudo o que o cliente MICROSOFTPOR deve* | A receipt for the whole balance |

### Receipts, payments and encontros de contas

- The pending documents come from the ERP's pending table, limited to what the settlement
  type is configured to settle.
- With an amount, the oldest debts are settled first, the last one in part. Open credit
  notes and advances stay open unless you name them or ask to settle everything; the card
  says how much was left out.
- Without an amount, the whole balance is settled, credit notes included.
- An encontro de contas uses the supplier associated to the customer in its record or, if
  there is none, the supplier with the same tax id. You can also name the supplier.
- A document that is pending but in a state the settlement type does not take (a supplier
  invoice still waiting for payment approval, for example) is explained with the ERP's own
  state name and the document that changes that state. It is not called "not pending".
- *"Aprova para pagamento as faturas do fornecedor X"* saves the approval (the ERP's APR document)
  from the card: the invoices move from "Aguarda Aprovação" to "Aprovada" and nothing is
  paid; the payment is the next step, with its own card.
- In the settlement editor (Contas Correntes), *"põe 500 em valor a liquidar e distribui"*
  fills Valor Entregue on the Distribuição Automática tab and presses
  Distribuir: the ERP spreads the amount over the oldest pending items without saving;
  only Confirmar saves, and that goes through the card.
- When the customer's record has no payment method and the settlement type reports to
  SAF-T, the method that type is usually saved with is used, and the card says so.

## 6. The confirmation card

Every write is shown before it happens, as a card with:

- the document type and series, the entity and its name;
- every line, or every settled document, with the amount that will be settled;
- the ERP's own totals: goods, discounts, VAT, withholding tax, total, or the amount
  compensated in an encontro de contas;
- warnings, in amber: a default the tool chose, a credit left open, a field the ERP filled;
- the lines the ERP adds by itself (an associated article, a fee), listed before you save.

The save runs when you press the card's button and on nothing else. Writing "sim" in the
chat does not save. While the ERP saves, the card says **A gravar**; then **Gravado** with
the number the ERP gave. If the ERP stopped with a dialog, the card says what is missing there.

Every save, refusal and failure goes to `AI_AuditLog` in the company database, with the user,
the tool and the outcome. `/auditoria` shows yours; supervisors (the ERP's administrators,
super administrators and technicians) see everyone's with `/auditoria todos`.

## 7. What it does by itself

- **Several steps in one go.** "Abre o editor de compras para o F0003 com uma linha do A0002"
  is one request: open the editor, set the supplier, add the line. The steps run in one batch
  and stop at the first one that fails or needs your confirmation.
- **Learns requests that repeat.** A request that ran cleanly becomes a recipe. From the
  third time it runs directly, without asking the AI model for the plan: the same kind of
  request with other values (another customer, another article) takes seconds. `/receitas`
  lists what was learned, and a recipe never saves on its own: writes still go through the
  card.
- **Learns the company's wording.** "NIF" for Contribuinte, "plafond" for Limite de
  crédito, "editor de liquidações" for Pagamentos e Recebimentos → Operações. It learns from
  the values the ERP kept, from corrections, and from your answers on the cards, and shares
  that with every workstation through the company database. What you reject is not proposed
  again.
- **Picks sensible defaults and says so.** A purchase invoice type when none is given (the
  one the company uses most), the default series for today, a payment term or method when
  the record has none. Each default is a warning on the card, never a silent choice.
- **Notices when it is slow.** A long step shows what it is waiting for; a model that does
  not answer in 30 seconds is retried once.
- **Keeps the AI model honest.** When a model claims it did something in the ERP without
  calling a tool, the addon asks it again with a tool required, and tells you if it insists.

## 8. Choosing the AI model

Any model with tool calling works; the difference is speed, cost and how often it needs the
safety net of section 7. In our bench on 2026-10-18 (the same nine requests, real ERP):

| Result | Models |
| --- | --- |
| Excellent | gpt-oss-120b, MiniMax M3, Nemotron 3.5 Lightning, Claude Haiku 5.5, Mistral Small, GPT-6 Luna |
| Good | GPT-5.6 Sol (slower and dearer), GLM, DeepSeek, Gemini Flash, Qwen3 14B, Kimi K3 |
| Works with the safety net | Llama 4 Maverick |
| Not recommended | very small models without tool calling |

The model chip in the chat header changes model; the reasoning chip trades speed for
depth. The session panel (the counter in the header) shows tokens and the estimated cost of
each request.

## 9. Commands and shortcuts

| Command | What it does |
| --- | --- |
| `/novo` | New conversation |
| `/limpar` | Clear the current conversation |
| `/exportar` | Export to Markdown, HTML or text |
| `/config` | Settings |
| `/auditoria [N]`, `/auditoria todos [N]` | Your audit trail, or everyone's (supervisors) |
| `/compactar` | Summarise a long conversation to free context |
| `/skills` | The company's skills (processes written in Markdown) |
| `/receitas` | The requests it learned to run directly |
| `/ajuda` | Help |

`Ctrl+N` new chat · `Ctrl+B` conversations · `Ctrl+E` export · `Ctrl+,` settings · `Enter` sends ·
`Shift+Enter` new line · `Esc` stops the answer.

The message box stays open while the assistant answers: a request sent during an answer goes
as soon as that answer ends.

## 10. When something goes wrong

- Error cards carry a reference such as **ref. T-1a2b**. Give it to support: it identifies
  the turn in the log.
- Definições → Avançado → Diagnóstico → **Exportar pacote de apoio** builds a support bundle:
  the report and seven days of logs, with keys and passwords redacted (customer and article
  names may remain).
- A window that does not respond to the assistant usually has an ERP dialog open behind it:
  answer it in the ERP and ask again.
- A wording that went to the wrong place: answer **Não era isto** on the card. It will not
  be proposed again.

## 11. Limits worth knowing

- It does not enforce PRIMAVERA's per-user permissions on what it reads; see
  [Security and privacy](SECURITY-AND-PRIVACY.md).
- It never cancels or deletes documents by itself, and has no tool for that.
- The sales explorer has no article restriction: sales of an article are answered from the
  data, not in that window.
- Bills of exchange and bank remittances are done in the ERP; the assistant explains when
  a document is waiting for one of them.
- Articles with serial numbers (such as A0004): an invoice, delivery note or credit note made by
  the assistant cannot carry them and the ERP refuses to save it, so the assistant does not
  prepare it and offers to write the line in the editor, where the ERP asks for the numbers.
  Quotations and orders, which do not move stock, go through as usual.
