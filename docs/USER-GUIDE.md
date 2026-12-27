# AITOOL user guide

For people who use the assistant inside PRIMAVERA v10 every day: sales, purchasing,
stock, current accounts. Installation is in [INSTALL.md](../INSTALL.md); what the product is and how it is
built, in the [README](../README.md).

The examples come from DEMOV10, Cegid's demo company. Replace codes such as `SOFRIO`, `F0003` or
`A0001` with your own. The assistant and its screens are in Portuguese, so the requests and the
button names appear here as you will see them.

**The requests people use most**

| To | Write, for example | Section |
| --- | --- | --- |
| Know where things stand | *Quais os pendentes da SOFRIO?* | [2](#2-ask-about-your-data) |
| The official PDF of a document | *Imprime a fatura FA C/4* | [2](#documents-and-pdf) |
| Open an ERP screen | *Abre o explorador de vendas* | [3](#3-open-any-screen-by-name) |
| A line in the open editor | *Põe uma linha de 3 A0002 a 250 €* | [4](#4-fill-a-screen-by-writing) |
| An article with variants | *Põe 2 do I0001 com DDR2-1024 e MT2200* | [4](#4-fill-a-screen-by-writing) |
| An article with a formula | *Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento* | [4](#4-fill-a-screen-by-writing) |
| An invoice or a quotation | *Faz uma fatura à SOFRIO com 2 A0002* | [5](#5-create-documents-and-records-without-opening-the-editor) |
| Post a supplier invoice | Drop the PDF or the photo on the chat | [5](#supplier-invoices-as-a-pdf-or-a-photo) |
| A receipt, payment or encontro de contas | *Faz um recibo ao cliente SOFRIO de 100 euros* | [5](#receipts-payments-and-encontros-de-contas) |
| Approve invoices for payment | *Aprova para pagamento as faturas do fornecedor F0003* | [5](#receipts-payments-and-encontros-de-contas) |
| Spread an amount in the settlement editor | *Põe 500 em valor a liquidar e distribui* | [5](#receipts-payments-and-encontros-de-contas) |

Whatever saves always waits for your click on the card ([section 6](#6-the-confirmation-card)).
If you got an error message, start with [section 15](#15-troubleshooting).

---

## 1. Open it

The ERP ribbon has a tab with the name of whoever supplied the copy (**BOLA LABS**, for example) and, in it,
the **Assistente de IA** button. The chat opens docked at
the right of the ERP. The **Destacar janela** button, at the top of the chat, pops it out into its own
window; the same button docks it again (`Ctrl+Shift+O`).

The customer, supplier and article records and the ERP's lists also have a button for the assistant.
Opened from a record, it already sees it: just ask *"qual o saldo deste cliente?"*.

### The first time

The assistant needs an AI model. The start screen shows **Configurar o modelo**, which opens the
settings on the **Modelo** tab:

1. Choose the **Fornecedor de IA** (provider): OpenAI, OpenRouter, Anthropic or LM Studio, for a
   model that runs on your computer or your network.
2. Paste the **Chave de API** (API key). *Obter uma chave* opens the provider's page. The key is kept
   encrypted on this computer and goes only to that provider. *Apagar chave* removes it. A local server
   does not need one.
3. The **Endereço da API** (API address) is already filled in. Change it only for another compatible service or a server
   of your company.
4. Choose the **Modelo** (model). *Atualizar* reads the list from your account.
5. Press **Testar ligação**. The test checks the key, the model and the ERP tools, and says which one
   failed.
6. Press **Guardar** (save).

### The start screen

A new conversation shows the [summary of the day](#summary-of-the-day) and cards with ready-made
requests: *Análise de vendas*, *Conta corrente*, *Stock*, *Documentos e PDF*, *Faturas recebidas*,
*Navegar no ERP*. The ones ending in an ellipsis, such as *Criar com confirmação…*, only write the start of
the sentence: finish it and send. With a record open in the ERP, the card that concerns it comes first.

### Writing a request

- `Enter` sends, `Shift+Enter` starts a new line. With the box empty, `↑` brings back earlier requests.
- `/` opens the list of commands ([section 9](#9-commands-and-shortcuts)).
- `@` and two letters look for a customer, a supplier or an article and put the code in the message.
- You can write while the assistant answers. The request waits in line (*em fila*) and goes when the
  answer ends; **Não enviar** takes it out.
- `Esc` stops the answer. Nothing was saved, but what was already typed in an open ERP window stays
  there.

### Conversations

Conversations are kept in the company's database. `Ctrl+N` starts a new one and `Ctrl+B` opens the
list. In the list you can:

- **search** by title or by the text of the messages;
- **pin** a conversation at the top, with the pin;
- **rename** it, with the pencil;
- **delete** it, with the cross, which asks first.

They are kept for good unless you choose a period in *Definições › Avançado › Histórico*: 1 year,
6 months, 3 months or 30 days. The period counts from the last message. When the assistant opens, the
ones past it are erased for good, in the company that is open. Pinned ones always stay, and the period
is only for your own: your colleagues' conversations do not change.

Supervisors (the ERP's administrators, super administrators and technicians) have the switch **Todos
os utilizadores** (all users) in the list. Someone else's conversation opens read-only: the next
message starts a new conversation.

## 2. Ask about your data

Write the question as you would ask a colleague. The answer comes from the ERP's own data
and, where the ERP has a query of its own (pending items, for instance), from that query.

| You write | You get |
| --- | --- |
| *Que pendentes tem o cliente SOFRIO?* | The pending documents, as cards and a table |
| *Quanto devo ao fornecedor F0003?* | The balance and how long it has been due, by periods |
| *Quanto vendemos do artigo A0001 desde 2019 e a que clientes?* | Net sales of that article, per customer |
| *Vendas por mês de 2016* | A chart and the table behind it |
| *Quais os 10 melhores clientes do ano passado?* | A ranking with the totals |
| *Qual o stock do A0002 por armazém?* | Stock per warehouse |
| *Qual o preço do A0002 para a SOFRIO, 10 unidades?* | The price and discount the ERP suggests. Without a customer, PVP1 |
| *Mostra-me as últimas faturas emitidas* | The documents, by type, customer or date |
| *Procura os clientes de Braga* | The records found by name, code, tax number or town |
| *Mostra os dados deste cliente* | What is on the record open in the ERP |
| *Que tipos de documento de venda existem?* | The company's list, with what each one is |
| *Que séries tem a FA?* | The series, which one is the default, and how long each is valid |

Any other question about the company's data works too. Sales are without VAT and already net of
credit notes.

### Tables, charts and diagrams

- **Row menu.** The right mouse button on a row, or `Enter` with the row selected, opens the actions:
  open the document in the ERP, make the PDF, open the record, show the pending items. Lists of
  customers and suppliers have buttons for the same.
- **Filter.** The results of a query have a *Filtrar…* box and pages of 15 rows. Pending items can be
  filtered by document type, and you can choose the columns.
- **Excel** saves the table as a file, with real amounts and dates. The results of a query also have
  **Copiar** (copy).
- **Charts.** Ask *"mostra num gráfico"*. Every chart has a table with the same numbers. With the chart
  selected, `←` and `→` move from value to value.
- **Diagrams.** Ask, for example, *"desenha o circuito de uma encomenda até ao recibo"*.

### Documents and PDF

*Mostra a fatura FA C/1* shows the header and the lines in the chat, without opening the editor. When
an answer mentions a document, its number is a link: one click shows it and the right button gives the
actions.

*Imprime a fatura FA C/4* makes the PDF from the series' report, with ATCUD and QR. The card has
**Ver** (view), **Imprimir** (print) and **Guardar como** (save as); under **Mais** you can open the
folder, copy the path or open the file in another program. When the series has no report in the ERP,
the card warns that the PDF is a data sheet and not the official document.

### Below each answer

- **Suggestions.** Up to three follow-up questions, sent with one click.
- **Copiar** and **Regenerar** (`Ctrl+Shift+R`), to copy the text or ask for another answer.
- **Editar**, on your last request, corrects it and sends it again.
- **Reasoning.** When the model shows it, it stays on a line that opens and closes.

### Summary of the day

The start screen shows what is overdue from customers and to suppliers, the
articles below their minimum stock, the default sales series about to end and the supplier invoices
waiting. Click a line to ask for the detail. These numbers go from the ERP to the screen and are not
sent to the AI model; only the data read to answer you is sent, when you ask. **Ocultar** turns the
summary off on that workstation and **Mostrar o resumo do dia** brings it back.

### Where the data came from

Below every answer made with ERP data, **Origem dos dados** shows what was read, with
which filters, how many rows, and the SQL query when there was one. It also compares the
values written in the answer with the data read and points out the ones the assistant
calculated or rounded. It exists only for the conversation you are in: an old conversation
opened again no longer carries the data that was read.

### It knows what you have open

Every message carries the record open in the ERP (a customer, a supplier, an article) and
the window in front. *"Quanto deve este cliente?"* with a customer's record open needs no code.
The button with the eye, at the top of the chat, shows what the assistant sees and has the switch
*Partilhar as janelas abertas* (share the open windows) to turn it off.

### Searching the web

*"Procura notícias sobre o preço do cobre"* or *"procura leads de empresas de software em Braga"*:
the assistant searches and shows the sources. It needs a search provider: paste its key in
*Definições › Pesquisa web* and it is switched on ([section 12](#12-settings)).

## 3. Open any screen by name

*"Abre o explorador de vendas"*, *"abre o editor de liquidações"*. The assistant looks the function up
in the ERP's ribbon, across every module the company has, and opens it. When the ribbon button is in
view, the cursor glides to it, so you see what is being pressed.

It also opens what already exists:

| You write | It opens |
| --- | --- |
| *Abre a ficha do fornecedor F0003* | The record |
| *Abre a última fatura da SOFRIO e imprime-a* | The document, and makes the PDF |
| *Abre os pendentes da SOFRIO* | The pending items window |
| *Abre o extrato do fornecedor F0003* | The account statement |

The first time a wording is used, the card shows where it went and asks **Era isto** (that was
it) / **Não era isto** (it was not). The answer is remembered for every workstation of the company.

*"Fecha esta janela"* and *"fecha as janelas todas"* work too. If the ERP asks whether to save, the
answer "Sim" goes through the card.

## 4. Fill a screen by writing

People who cannot use the mouse, or prefer not to, drive the ERP's windows by text. What the assistant
types stays in the window, unsaved.

### Fields

- *"Que campos tem esta janela?"* lists the fields of the window in front, tab by tab, with
  their current values.
- *"Põe o cliente SOFRIO"* puts the customer in the document's entity field, checks that the
  document takes that kind of entity and reads the name the ERP shows.
- *"Data de hoje e condição de pagamento a 45 dias"* fills several fields at once. Wordings
  such as "Fatura a 45 dias" become the codes the company's tables have for them; when two codes
  fit, it asks which.
- *"Abre a lista de clientes no campo cliente"* opens the ERP's own list, like the `F4` key.

Fields on tabs that are not in view are reached without changing tab by hand.

### Documents and lines

- *"Abre uma encomenda de cliente nova para a SOFRIO"* opens the editor with the document type and the
  customer already set. Say the document type from the start: once the customer and the lines are in, it
  can no longer be changed.
- *"Uma linha do artigo A0002, quantidade 3, preço 250"* adds a line to the document, in the sales,
  purchase and internal document editors. The ERP calculates it as if you had typed it.
- *"Põe 2 do processador Intel"*: an article can be given by name instead of code. When several
  match, it lists them and asks instead of writing.
- *"Põe a linha 2 no armazém A2"*: in documents, the warehouse is a column of each line. *"Armazém 2"*
  becomes A2 when the company has it.
- *"Põe 2 do I0001 com DDR2-1024 e MT2200 e 1 com DDR2-512 e MT2500"*: for an article with
  dimensions, the assistant fills the ERP's variant grid and confirms it. The document gets the
  article's parent line and one line per variant. If you do not say which ones, it asks; *"abre a
  grelha que eu escolho"* leaves the grid open for you. If you cancel the grid, the ERP leaves the
  article's line with quantity 0: remove it with the right mouse button, under "Remove Linha".
- *"Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento"*: for an article with a formula, the
  measures go into the ERP's "Fórmula" window and the line gets the quantity the ERP calculates.

### Explorers

*"Abre o Explorador de vendas, filtra pelo cliente SOFRIO, atualiza e mostra-me os resultados"* opens
the window, fills the restrictions, refreshes and brings the rows to the chat.

### Messages and windows that block

*"Lê o diálogo"* reads a message the ERP opened and says what each answer does. An answer that saves,
such as "Sim" to "gravar as alterações?", comes as a confirmation card.

When the ERP opens a window that blocks the rest (the variant grid, "Fórmula", "Números de Série", a
message), the assistant moves to a window of its own in the same place and keeps answering; it goes
back to the panel when that window closes. Switch it off in *Definições › Avançado › Comportamento*.

**What it never does by itself:** press a button that saves, cancels or deletes. Gravar, Confirmar,
Anular, Apagar and the like go through the confirmation card ([section 6](#6-the-confirmation-card)).

## 5. Create documents and records without opening the editor

For the most common writes the assistant goes straight to the ERP's business engine. Nothing is
typed into a window; the ERP validates exactly as when you save by hand, and the numbering is the
ERP's.

In a company that did not use AITOOL 2.27.0 or earlier, this is free for 90 days and then needs AITOOL
Pro. The days count only after someone presses **Começar os 90 dias**: the button appears above the message
box the first time a request needs it, and is also in *Definições › Licença*. They are started once and hold
for the whole company ([Licensing](LICENSING.md)).

| You write | It prepares |
| --- | --- |
| *Faz uma proposta à SOFRIO com 2 A0001* | A sales document, with the ERP's prices and totals |
| *Faz uma devolução de 1 A0001 da fatura FA 2023/2* | A credit note linked to the invoice |
| *Lança a fatura do fornecedor F0003, documento FT 2026/123, 5 A0002 a 300 euros* | A purchase document |
| *Regista na conta corrente do F0003 a nota de crédito 77, de 100 euros mais IVA* | A document of amounts, without articles |
| *Transfere 3 B0001 do armazém A2 para o A1* | A stock transfer, with what is left on each side |
| *Dá saída de 1 A0001 do armazém A1, partiu-se* | A stock exit, with the reason in the observations |
| *Faz um recibo ao cliente SOFRIO de 100 euros* | A customer receipt |
| *Recebe tudo o que o cliente MICROSOFTPOR deve* | A receipt for the whole balance |
| *Paga 200 euros ao fornecedor F0001* | A supplier payment |
| *Faz um encontro de contas do cliente SOFRIO de 150 euros* | Account offsetting (encontro de contas) between the customer and its supplier |
| *Cria o cliente Exemplo Lda, NIF 999999990* | A customer record |
| *Muda o contribuinte do cliente SOFRIO para 999999990* | A change to the record |
| *Cria o artigo AIT1018 'Cabo HDMI 2 m', unidade UN, IVA 23* | An article or service record |
| *Muda o preço do artigo A0001 para 1050 euros e o stock mínimo para 12* | A change to the article record |
| *Cria uma série nova 2027 para as notas de crédito* | A sales series |
| *Cria uma oportunidade de venda para a SOFRIO, implementação do ERP, 5000 euros* | An opportunity in the CRM |
| *Prepara um e-mail ao cliente SOFRIO com os pendentes vencidos* | A draft, which is never sent |

### Sales and purchase documents

- **Sales.** You can give another date, series or currency. If the customer goes over the credit
  limit, the card warns you.
- **Credit note or return.** Name the original invoice and the reason, and credit all of it or only
  some lines.
- **Purchases.** Supplier invoices, orders, goods receipts and credit notes, with the date, the due
  date and the VAT of each line.
- **Serial numbers.** If the article uses them, give one per unit: *"Faz uma fatura à SOFRIO com 1 A0004,
  número de série 9"*. On a sale they must be in stock; on a purchase they are new; on a credit note, the
  ones that left on the invoice. If you do not say them, the assistant shows the ones there are and asks,
  without picking for you. Quotations and orders do not move stock and do not carry them.
- **Current account, without articles.** For a credit or debit note of amounts only. If the VAT code
  is missing, the assistant shows the company's codes and asks.

### Stock entries, exits and transfers

For what is counted, broken or moved. What is bought from a supplier comes in with the purchase
document, and what is delivered to a customer goes out with the sales one.

- **What to say.** The article, the quantity and the warehouse; for a transfer, also where it goes.
  Without a warehouse, the one on the article record is used and the card says so. On an entry you can
  give the cost of each unit: at zero, the average cost of the article may drop.
- **The card** shows, on each line, where it leaves from or goes to, and the stock there before and
  after.
- **Location.** The units leave from the article's usual location when it has enough. If it does not, and
  the article is in others, the assistant shows what each one has and asks.
- **Lot.** If the article works with lots and you do not say which, it shows the ones there are and asks.
  A new lot is created on the article record.
- **Serial numbers.** One per unit: new ones on an entry, ones in stock on an exit or a transfer. Those of
  one line must all be in the same place.
- **Not enough stock.** If the company does not let stock go below zero, the assistant says what there
  is and does not prepare the document. If it does, the card warns.
- **What it does not do.** Articles without stock movement or made of components, and transfers that
  issue a transport document or leave the stock in transit: those are done in the ERP's editor.
- **Type and series.** Unless you name them, it uses ES for entries, SS for exits and the company's
  transfer type, in the default series for the date. If the series does not take the date, it shows
  the ones that are open.

### Records

- **Customers and suppliers.** Without a code, the assistant proposes one. If the tax number is
  already on another record, it warns you.
- **Look up by tax number.** *"Completa a ficha do cliente SOFRIO a partir do NIF dele"* asks VIES and
  NIF.pt, says where each field came from and compares it with the record. It saves nothing: pick what
  you want to change and ask for the change.
- **Change a customer or supplier.** The name, tax number, address, town, postal code, country, phone and e-mail. Only the
  fields you ask for, with the old and the new value on the card.
- **Articles.** The unit and the VAT rate are needed; if they are missing, it asks. You can also give
  the family and the sales price.
- **Change an article.** Description, family, subfamily, brand, model, barcode, VAT, the sales, purchase,
  entry and exit units, weight, notes, inactive, sales prices 1 to 6, and the minimum, maximum and reorder
  stock (of the article or of one warehouse). The card shows the old and the new value. In an article with
  dimensions, the price, the stock and the barcode are changed on each variant. The code and the base unit
  are not changed by the assistant: for the code, the ERP has the function *Alteração de Códigos*.

### Series, opportunities and e-mails

- **Sales series.** Create, extend or reactivate. Only for the ERP's administrators and technicians;
  others are told whom to ask. A new series has to be reported to the tax authority (AT) before its
  first document.
- **Opportunities.** The customer must exist. Without a date, the opportunity ends 90 days later.
- **E-mails.** The card says *Rascunho · por rever* (draft, to review). **Abrir no e-mail** opens it in
  your mail program, where you review and send it; **Copiar** copies the text.

### Supplier invoices as a PDF or a photo

This is an AITOOL Pro feature: it needs a key in **Definições › Licença** ([Licensing](LICENSING.md)).

Drop the file on the chat, paste a picture or use the clip next to the message box, up to 10 at a
time. A PDF with several invoices (a power bill, a month of tolls) becomes one card per invoice, up
to 20 per file, each with its own pages.

| What you received | What happens |
| --- | --- |
| PDF, or a photo in JPG, PNG, TIFF, HEIC (iPhone), WebP and others, up to 15 MB | Read as it is. When the PDF wants a password, the assistant asks for it; when it is the company's tax number, it opens by itself. The same goes for Word and Excel |
| E-mail (`.eml`, `.msg`), ZIP or signed file (`.p7m`), up to 30 MB | Each document inside becomes a card. With more than 10 files, they all go to the inbox. What does not open is named |
| Electronic invoice in XML (CIUS-PT, UBL, Peppol, Factur-X, ZUGFeRD) | The values come from the file itself, lines included. When it comes with the PDF, they are one document |
| Word, Excel, LibreOffice, web page or text | Turned into pages on this computer and read like a PDF |

The assistant does not fetch from the internet the pictures or pages a file points to. HEIC photos
need the image extensions of the
Microsoft Store; when they are missing, the message says which.

1. **The QR code is read at once**, on your computer: supplier, number, date and totals.
2. **The lines are read in three steps**, and each comes in only when the one before is not enough:
   - *On this computer*, from the text of the PDF or, on a scan, from the text recognition of
     Windows. It counts only when it adds up to the QR code to the cent. No cost and nothing sent:
     the card says "Lido neste computador".
   - *An AI model* that sees the page. The assistant asks first and says which AI provider receives
     it. **Ler este documento** allows that one only; **Enviar sem perguntar** allows the next ones
     too, until you change it in *Definições › Documentos*. **Usar só o QR** prepares the document
     with one line per VAT rate and sends nothing, not even to the assistant; you can change your
     mind later.
   - *A second opinion* from another model, when the lines do not add up or the first one does not
     answer.
3. **The checks show on the card.** A point to confirm does not stop you; a problem (already in
   the ERP, another company's, a quote instead of an invoice, an IBAN that is not the one on the
   supplier's record) asks you to say you saw it. The price
   is compared with the last purchase of that article from the same supplier, and the due date with
   the terms on the record.
4. **Articles** are suggested from what you bought from that supplier before. Accept them one by one
   or with *Aceitar as N sugestões*, or search by code or name. When you choose an article, you can
   use it on the other unconfirmed lines too.
5. **Preparar no ERP** shows the purchase document with the ERP's totals next to the invoice's.
   Only *Gravar documento* saves, and the original file is attached to the document.

**Correcting on the card.** Type over a value to change it. On a line, *Editar* shows the description,
quantity, price, discount and VAT, and the *Retirar linha* button (remove). You can also add a line
(*Acrescentar linha*), change the kind of document, and post one line per VAT rate (*Uma linha por taxa
de IVA*) instead of the supplier's lines. Click the page to see it large: `+` and `-`, or `Ctrl` with
the mouse wheel, change the size, `PageUp` and `PageDown` change page, `Esc` closes.

**The supplier.** It is found by the tax number. When that is not readable, or two records share it,
choose under *Fornecedor no ERP*. When there is no record, **Criar fornecedor** prepares one with what
the invoice says and waits for your click.

**In writing** you can also ask: *"O que falta nesta fatura?"*, *"Põe o artigo A0001 na linha 2"*,
*"Acrescenta uma linha de portes de 12 euros"*, *"O fornecedor é o F0003"*. A document kept on this
computer is not shown to the assistant; *Deixar o assistente ver* changes that. The same goes for a
document read by one provider while the chat uses another: leave given to one is not leave for the other.

**Other cases.** An invoice in another currency goes to the ERP in that currency, at the rate the ERP
has for its date; the confirmation card shows it. On a document read on this computer, *Ler também
com…* asks the model for a reading as well. When you changed lines by hand, a new reading asks first.
When the document is cancelled in the ERP after it was posted, *Voltar a lançar* opens it again.

**The team's inbox.** Every document you attach is kept in the company's database, with what you
already confirmed. Close the ERP, come back tomorrow, and it is there. Colleagues who use the
assistant in that company see the same list. If the licence ends, the inbox still opens with what is in
it, posted documents too; what stops is reading new ones.

- Open it with the tray button at the top of the chat, with `Ctrl+I` or with `/entrada`. The number
  on the button says how many documents wait.
- The list has three groups: *Prontas a lançar* (ready), *Falta confirmar* (with the problem or
  what is missing) and *Por ler* (not read yet). In each, what is due first is on top. The search box takes a
  supplier, a number or an amount. With the keyboard, `↑` and `↓` move along the list and `Delete`
  takes the document off.
- Click a document to open it in the chat, as it was left. *Deixar para depois* closes the card and
  loses nothing.
- When a colleague has it open, the list says who. *Assumir* moves it to you: the card closes on
  their workstation and goes on at yours. It cannot be taken while they are saving it in the ERP. If
  their workstation went off, the document is free after 10 minutes.
- Drop files on the inbox itself, up to 30 at a time, to keep them without opening cards. *Ler os N*
  asks the model to read the ones that wait, and says first where the pages go.
- After saving, *Seguinte na caixa* opens the next one.
- *Retirar* takes a document off the list; under *Tratadas* you can put it back (*Repor*) for 30
  days. What was posted stays there for 90 days, with the ERP document one click away.
- The same file does not go in twice: the one already there opens. The same invoice in another file
  is flagged on the card.
- In writing: *"O que há na caixa de entrada?"*, *"Mostra na caixa as faturas da Papelaria"*.

To keep nothing, switch off *Guardar os documentos recebidos* in *Definições › Documentos*.

**Choosing who reads.** In *Definições › Documentos*, *Mudar* shows the providers (the chat's,
OpenRouter, Mistral, Google Gemini, OpenAI, Anthropic, Ollama, LM Studio or another server) and the
list of models that read images, with the price per 100 documents. The ones we tested come first,
with how many of 18 made-up invoices they read without an error. *Testar leitura* tries your choice
on a sample invoice.

| If you want | Choose |
| --- | --- |
| Nothing to leave the company | *Nunca enviar*, or a model on Ollama or LM Studio. Models that fit an ordinary computer make more mistakes on the lines; the sums on the card tell you when |
| The best price and speed | The model marked *Recomendado* |
| More certainty on hard documents | A second model, from another family, under *Segunda opinião* |

**When something is not as expected**

| What you see | What to do |
| --- | --- |
| *As linhas não somam a base do documento* | Compare with the page beside it, correct the line, or ask for a second opinion |
| *A página e o código QR não dizem o mesmo* | The code rules. If the amounts differ, check with the supplier: the page may have been changed |
| *Sem código QR legível* | On a Portuguese invoice, ask for the original PDF. On a foreign one it is normal |
| *O IBAN não é o da ficha do fornecedor* | Phone the supplier, on a number you already had, before paying. The document waits in *Falta confirmar* until you tick *Vi o problema*. If the new account is right, change it on the supplier's record and open the document again from the inbox. In a direct debit the IBAN may be your own company's |
| *Este documento já está no ERP* | It was posted before; the card says under which number. Remove it (*Retirar*) |
| *Falta saber que fornecedor é no ERP* | Choose the record or press *Criar fornecedor* |
| *O ERP não respondeu* | Press *Verificar de novo* |
| *A caixa de entrada não está disponível* | Two tables are missing in the company's database. The message says what to ask whoever manages it. Until then a document lives while the conversation is open |
| *… ficou com este documento* | A colleague goes on with it. If it was a mistake, open it in the inbox and press *Assumir* |
| *Formato não suportado* | The file is not a document that can be read here, whatever its name says. Ask for it as a PDF |
| *Está danificado* | The file arrived cut short. Ask the sender for it again |

### Receipts, payments and encontros de contas

- With an amount, the oldest debts are settled first, the last one in part. Credit notes and
  advances stay open unless you name them; the card says how much was left out.
- Without an amount, the whole balance is settled, credit notes included.
- An encontro de contas uses the supplier associated to the customer in its record or, if
  there is none, the supplier with the same tax id. You can also name the supplier.
- A document can be pending but in a state the ERP does not let you settle, such as a supplier invoice
  waiting for approval. The assistant says which state it is in and which document changes it.
- *"Aprova para pagamento as faturas do fornecedor F0003"* saves the approval (the ERP's APR document)
  from the card: the invoices move from "Aguarda Aprovação" to "Aprovada" and nothing is
  paid; the payment is the next step, with its own card.
- In the settlement editor (Contas Correntes), *"põe 500 em valor a liquidar e distribui"*
  fills Valor Entregue on the Distribuição Automática tab and presses
  Distribuir: the ERP spreads the amount over the oldest pending items without saving;
  only Confirmar saves, and that goes through the card.
- When the record has no payment method and the ERP requires one, the method most used on those
  documents is taken, and the card says so.

## 6. The confirmation card

Every write is shown before it happens, as a card with:

- the document type and series, the entity and its name;
- every line, or every settled document, with the amount that will be settled;
- the ERP's own totals: goods, discounts, VAT, withholding tax, total, or the amount
  compensated in an encontro de contas;
- warnings, in amber: a default the tool chose, a credit left open, a field the ERP filled;
- the lines the ERP adds by itself (an associated article, a fee), listed before you save.

The save runs when you press the card's button and on nothing else. Writing "sim" in the
chat does not save. **Não gravar** cancels.

| The card says | It means |
| --- | --- |
| *Aguarda o seu clique* | Nothing was saved. You have 15 minutes |
| *A gravar* | The ERP is working. Wait |
| *Gravado* | It is in the ERP, with the number the ERP gave |
| *Não gravado* | The ERP refused, and the card says why. Correct it and try again |
| *Botão premido no ERP* | Only on cards that press a button in a window. Check the result there |
| *Não executado* | The button in the window was not pressed, and the card says why. Ask again |
| *Cancelado* | Nothing was saved |
| *Expirou* | The 15 minutes passed. Ask again |
| *À espera do ERP* | The ERP has not finished yet, or opened a question. Answer it there; the card changes when the ERP finishes. If it says the connection dropped, look for the document in the ERP before asking again |
| *Mudou no ERP* | Someone changed something in the ERP meanwhile. Nothing was saved, and a new card shows the values of now |

Starting another conversation, or editing and regenerating the last request, cancels the cards still
waiting.

Every save, refusal and failure is recorded in the company database (table `AI_AuditLog`), with the
user, the tool and the outcome. `/auditoria` shows yours; supervisors see everyone's with
`/auditoria todos`.

## 7. What it does by itself

- **Several steps in one go.** *"Abre o editor de compras para o F0003 com uma linha do A0002"*
  is one request. The steps run one after the other and stop at the first one that fails or needs your
  confirmation.
- **Shows what it is doing.** One line names the current step and, at the end, how many there were and
  how long they took. Click to see each one; the pin keeps them always open.
- **Learns requests that repeat.** From the third clean run, a request goes straight ahead, without
  asking the AI model for the plan: the same kind of request with other values (another customer,
  another article) takes seconds. It learns only what it looks up or opens: a request that ends in a
  confirmation card is never learned. See [Recipes](#recipes).
- **Learns the company's wording.** "NIF" for Contribuinte, "plafond" for Limite de
  crédito, "editor de liquidações" for Pagamentos e Recebimentos → Operações. It learns from
  the values the ERP kept, from corrections, and from your answers on the cards, and shares
  that with every workstation through the company database. What you reject is not proposed
  again. An ERP administrator or technician can erase it all in *Definições › Decisões rápidas ›
  Esquecer o que aprendeu*.
- **Picks sensible defaults and says so.** A purchase invoice type when none is given (the
  one the company uses most), the default series for today, a payment term or method when
  the record has none. Each default is a warning on the card.
- **Notices when it is slow.** A long step shows what it is waiting for; a model that does
  not answer in 30 seconds is retried once.
- **Keeps the AI model honest.** When a model claims it did something in the ERP without
  calling a tool, the assistant asks it again with a tool required, and tells you if it insists.

## 8. Choosing the AI model

Any model with tool calling works; the difference is speed, cost and how often it needs help
([section 7](#7-what-it-does-by-itself)). In our bench on 2026-10-18 (the same nine requests, real
ERP):

| Result | Models |
| --- | --- |
| Excellent | gpt-oss-120b, MiniMax M3, Nemotron 3.5 Lightning, Claude Haiku 5.5, Mistral Small, GPT-6 Luna |
| Good | GPT-5.6 Sol (slower and dearer), GLM, DeepSeek, Gemini Flash, Qwen3 14B, Kimi K3 |
| Works with help | Llama 4 Maverick |
| Not recommended | very small models without tool calling |

**Changing model.** Click the model's name at the top of the chat. In the list, *sem ferramentas* (no
tools) marks the models that talk but cannot read or open anything in the ERP. *Contexto curto* (short
context) marks the ones that may fail in long conversations.

**Reasoning.** Next to the message box, choose between answering fast and thinking longer
(`Ctrl+Shift+E` opens the choice, `←` and `→` change it). It shows only for models that reason.

**Cost and context.** The counter beside it shows the tokens. Click it to see how full the context is,
the requests made and the estimated cost, per model.

**Compacting.** The context is what the model can read at once. When a conversation fills it, the
assistant tells you. **Compactar conversa**, in the same panel, or `/compactar`, summarises the older
messages and frees space; the conversation goes on from that summary.

### A local model with LM Studio

[LM Studio](https://lmstudio.ai) runs AI models on your computer or on a server of the company. The
conversation and what the assistant reads in the ERP do not go to an AI service on the internet. Web
search and quick decisions, if you switch them on, still use their own services.

1. In LM Studio, download a model with the hammer symbol: those work best with the ERP tools.
2. Load the model with a context (*Context Length*) of 48,000 tokens or more. The ERP tools take about
   22,000; with less, long conversations may fail.
3. On the *Developer* tab, switch on *Start server*. If LM Studio is on another computer, also switch on
   *Serve on Local Network*.
4. In the chat, in *Definições › Modelo*, choose **LM Studio**. It needs no key. The *Endereço da API* (API
   address) is `http://localhost:1234`; for another computer, put its name or IP instead of `localhost`.
5. Press *Atualizar* (refresh), choose the model, press *Testar ligação* (test) and then **Guardar** (save).

A model that fits an ordinary computer is slower and makes more mistakes than the ones in the table above.

## 9. Commands and shortcuts

Type `/` to see the list. The arrows choose, `Enter` or `Tab` runs, `Esc` closes.

| Command | What it does |
| --- | --- |
| `/novo` | New conversation |
| `/limpar` | Clears the screen, after confirming. The previous conversation stays in the list |
| `/exportar` | Saves the conversation as Markdown, HTML or text |
| `/config` | Opens the settings |
| `/entrada` | Opens the inbox: supplier invoices waiting, shared by the team |
| `/auditoria [N]` | What the assistant saved for you: the last 20 actions, or up to 200 |
| `/auditoria todos [N]` | Everyone's actions (supervisors) |
| `/compactar` | Summarises a long conversation to free context |
| `/skills` | The company's skills. `/skills recarregar` reads the folders again |
| `/receitas` | The requests it learned to run directly ([section 14](#recipes)) |
| `/tutorial` | Opens the *Aprender* (learn) panel: short lessons and this manual |
| `/ajuda` | Commands, shortcuts and examples |

| Shortcut | What it does |
| --- | --- |
| `Enter` or `Ctrl+Enter` | Sends |
| `Shift+Enter` | New line |
| `↑` `↓` | Brings back requests already sent |
| `Esc` | Stops the answer |
| `Ctrl+N` | New conversation |
| `Ctrl+B` | Earlier conversations |
| `Ctrl+I` | Inbox |
| `Ctrl+E` | Export the conversation |
| `Ctrl+,` | Settings |
| `Ctrl+/` or `Ctrl+L` | Back to the message box |
| `Ctrl+Shift+R` | Asks for another answer |
| `Ctrl+Shift+E` | Reasoning effort |
| `Ctrl+Shift+K` | Clear the conversation |
| `Ctrl+Shift+O` | Undocks or docks the chat |
| `Ctrl+Shift+T` | Light theme, dark theme or the one Windows uses |
| `F1` | Help |

The **…** menu next to the message box also has *Nova conversa* (new), *Exportar conversa* (export),
*Aprender* (the lessons and this manual) and *Limpar conversa* (clear).

## 10. When something goes wrong

- **The error card** says what failed and has **Tentar novamente** (try again) or **Abrir definições**
  (open settings). It carries a reference such as **ref. T-1a2b**: give it to support.
- **The support bundle** is made in *Definições › Avançado › Diagnóstico › Exportar pacote de apoio*. It
  is a ZIP with a report and seven days of logs, without keys or passwords. The logs may hold customer
  and article names: review them before sending.
- **A window that does not respond** usually has an ERP dialog open behind it. Answer it in the ERP and
  ask again.
- **A wording that went to the wrong place:** answer **Não era isto** on the card. It will not
  be proposed again.
- **The connection to the model** is tested in *Definições › Modelo › Testar ligação*.

For whoever gives support, in *Definições › Avançado › Diagnóstico*:

| Option | What it is for |
| --- | --- |
| *Mostrar as instruções do assistente* | See in the conversation the instructions the model receives |
| *Blocos técnicos das ferramentas* | See the arguments and the result of each tool |
| *Registos detalhados (24 h)* (supervisors) | Log everything for a day. Switches itself off |
| *Últimos avisos e erros* (supervisors) | Find the reference of the error card |
| *Recarregar configuração* | Read again the configuration files changed by hand |

The *Programador* section of the *Avançado* tab, with *Modo de depuração*, shows only on development installations.

The most common messages and what to do about them are in [section 15](#15-troubleshooting).

## 11. Limits worth knowing

- It does not enforce PRIMAVERA's per-user permissions on what it reads; see
  [Security and privacy](SECURITY-AND-PRIVACY.md).
- It never cancels or deletes documents by itself, and has no tool for that.
- The sales explorer has no article restriction: sales of an article are answered from the
  data, not in that window.
- Bills of exchange and bank remittances are done in the ERP; the assistant explains when
  a document is waiting for one of them.
- Serial numbers go into the documents asked for in the chat. The card of an invoice read from a file has no
  place for them, and a line the ERP adds by itself (an associated article) cannot ask for them: those
  documents are done in the ERP's editor.
- An AI model can be wrong. Check the values in *Origem dos dados* and on the card before saving.

## 12. Settings

Open them with `Ctrl+,` or with the cogwheel at the top of the chat. In *Modelo*, *Ferramentas*,
*Exportação* and *Avançado*, press **Guardar** (save). On the other tabs each change is kept at once,
and so is the API key, and the button is **Fechar** (close). If you close with changes not saved, the
assistant asks first and says which tab they are on.

On a narrow panel the tabs become a list at the top.

| Tab | What you change there |
| --- | --- |
| **Modelo** | The provider, the key, the model and the reasoning. Under *Estilo das respostas*, choose between *Preciso*, *Equilibrado* and *Criativo*; the temperature and the advanced parameters are for fine tuning |
| **Ferramentas** | What the assistant may use, in plain words. What you switch off is no longer available. For example, switch off the group *Escrita no ERP* and it only reads |
| **Permissões** | What each person may do with the assistant ([section 13](#13-permissions)) |
| **Pesquisa web** | The search providers (Tavily, Brave, Serper, Exa, SearXNG or the model's own search), their keys, and whether they run all at once or in order |
| **Decisões rápidas** | Jev, a small model that helps to find screens, fields and messages when the names do not match. It never authorises a save. When on, it sends to the United States the names of windows, fields and buttons and the text of the ERP's messages, but not the values typed in the fields. This is also where you see and erase what the assistant learned |
| **Documentos** | Who reads supplier invoices, whether pages may leave the computer and whether documents are kept in the inbox ([section 5](#supplier-invoices-as-a-pdf-or-a-photo)) |
| **Skills** | Create, switch on or off and reload skills ([section 14](#14-skills-and-recipes)) |
| **Exportação** | The folder, the format and whether the file opens after exporting |
| **Licença** | How this company stands: free, with the 90 days still to be started, on trial with the days left, or with a key and its date. This is where you ask for a key and paste it ([Licensing](LICENSING.md)) |
| **Avançado** | The rest: see below |

Under **Avançado**:

- **Tamanho máximo da resposta** (longest answer). Leave it empty for the assistant to choose. An answer
  that reaches the limit is cut, and the chat says so.
- **Passos de ferramentas por resposta** (tool steps per answer). Raise it if long requests stop halfway.
- **Resposta em tempo real** (live answer). Switch it off if the company's network cuts the answers.
- **Instruções personalizadas** (your own instructions). A text of yours that goes with every request,
  such as *"Trata-me por você e mostra os valores sem cêntimos"*. *Ver as instruções completas* shows the
  built-in instructions, which still apply.
- **Histórico** (history). How long your conversations stay: always, 1 year, 6 months, 3 months or 30
  days. The record of what was saved in the ERP is not erased.
- **Diagnóstico** (diagnostics). See [section 10](#10-when-something-goes-wrong).

The theme changes with the button at the top of the chat or with `Ctrl+Shift+T`.

## 13. Permissions

An ERP supervisor decides what each person may do with the assistant, in *Definições ›
Permissões*. Until someone sets a permission, everything is allowed except personnel data
(**Dados de recursos humanos**), which starts blocked for everyone, supervisors included.

1. In **Para quem**, choose everyone, an ERP profile or one user.
2. On each line choose **Permitido**, **Bloqueado** or **Segue o geral**. The line says what
   the result is, where it comes from, who chose it and when.

- The choice for the user counts more than the one for the profile, and the one for the profile
  more than the one for everyone. When two profiles of the same user disagree, blocked wins.
- There are thirteen permissions: sales documents; purchases and current account; stock entries, exits
  and transfers; receipts, payments and encontros; records, articles, series and opportunities;
  filling in and clicking in ERP windows; opening records and functions; free database queries; the
  document inbox; printing, exporting and e-mail; personnel data; sending pages to a model on the
  internet; and internet search.
- Stock has its own permission: who looks after the warehouse does not need the one for purchases or
  sales, and who books purchases is not, because of that, able to adjust the stock.
- Each choice is saved at once, for the company that is open, and reaches the other computers in
  less than a minute. A save already on a confirmation card is checked again when you press
  the button on the card.
- What is blocked also stays blocked in the ERP windows: without permission for sales documents,
  the assistant does not fill in the sales editor either.
- Without **Dados de recursos humanos** the assistant does not query employees, salaries, absences or
  holidays, does not say what an employee's account owes or is owed, and does not read or fill in the
  human resources windows, even when you have one open. You go on using those windows yourself. The
  refusal says that a supervisor can give access.
- Some tables of other modules also say which employee did something (a technician, a machine
  operator). A free query that reads them is refused too.
- Only an ERP administrator, super administrator or technician can change permissions, and they can
  always do everything except use personnel data, which they have to allow for themselves in the same
  tab. Everyone else sees their own, without being able to change them.
- These permissions are about the assistant. What the user does directly in the ERP still depends
  only on the ERP's own permissions.
- If the permissions cannot be read, saving, filling in windows and sending pages to the internet
  stop until they can, and so does personnel data. The assistant says why. Everything else follows the last permissions read
  on this computer. If none were ever read, everything on the list is blocked.

## 14. Skills and recipes

### Skills

A skill is a procedure of the company written in a text file: which steps to follow, in what order,
what to confirm. The assistant follows it when the request matches. Five come included:

| Ask | What you get |
| --- | --- |
| *"Prepara as cobranças da semana"* | Who owes what and for how long, whom to start with, and an e-mail draft for each customer you choose |
| *"Que artigos estão em rutura de stock?"* | What is below the minimum, how much to order, and the order to the usual supplier ready to confirm |
| *"Que encomendas por entregar temos?"* | The open customer orders, the days late and whether there is stock |
| *"O que falta para o fecho do mês?"* | Documents to invoice, purchases with no invoice, overdue items, series about to end, missing numbers. A list only |
| *"Procura-me leads de empresas de software em Braga"* | Companies, a customer record, an opportunity and an e-mail draft |

To create one:

1. In *Definições › Skills*, press **Nova skill** and give it a short name, such as `controlo-de-caixa`.
2. In the file that opens, write what it does and the steps, in your own words.
3. Save the file and press **Recarregar** (reload).

*Abrir a minha pasta* shows your skills. Supervisors also have *Abrir pasta partilhada*, with the ones
every workstation uses. A skill runs no code and does not get around the confirmation card. The full
format is in [Skills](SKILLS.md).

### Recipes

A recipe is a request the assistant learned to do without planning, on the third clean run. Only
requests that look things up or open windows are kept; those that ask for confirmation are left out.

| Command | What it does |
| --- | --- |
| `/receitas` | Shows the existing ones, numbered, with how often each was used |
| `/receitas apagar 2` | Forgets number 2 |
| `/receitas skill 2 explorador-por-cliente` | Turns number 2 into a skill, so you can edit and share it |

## 15. Troubleshooting

### The assistant does not answer

| What you see | What to do |
| --- | --- |
| *Falta configurar a chave de API* | Open *Definições › Modelo* and paste the key |
| *Chave de API inválida ou do fornecedor errado* | Check that the key belongs to the chosen provider. A key starting with `sk-or-` is OpenRouter's, not OpenAI's |
| *Sem saldo/quota no fornecedor de IA* or *O saldo da conta … não chega* | Top up the account on the provider's site or choose a cheaper model |
| *Limite de pedidos atingido no fornecedor* | Wait a few seconds and press *Tentar novamente* |
| *Não foi possível ligar ao fornecedor de IA* | Check the internet connection. For a local server, check that it is running and that the *Endereço da API* is right |
| *O fornecedor não respondeu em … s* | Try again. If it keeps happening, switch off *Resposta em tempo real* in *Definições › Avançado* |
| *O modelo devolveu uma resposta vazia* or *O modelo pensou mas não chegou a responder* | Word the request differently or change model |
| *Resposta inválida do fornecedor* | The model may no longer exist. Choose another in *Definições › Modelo* |
| *O fornecedor recusou o pedido (HTTP …)* | Read the reason after it. If it is about the model or the size, change model or start a new conversation |
| *Abra uma empresa no Primavera antes de usar o assistente* | Open the company and ask again |

### The request stopped halfway

| What you see | What to do |
| --- | --- |
| *Sem automação do ERP com este modelo* | The model does not use tools. Choose another at the top of the chat |
| *Limite de passos de ferramentas atingido* | Write *"continua"*, or raise the limit in *Definições › Avançado* |
| *O ERP tem um diálogo aberto* | Answer the dialog in the ERP |
| An answer without numbers, or that opened nothing | That tool may be switched off. See *Definições › Ferramentas* |

### The document was not saved

| What you see | What to do |
| --- | --- |
| *Expirou: peça de novo* | The card lasts 15 minutes. Ask again |
| *Não gravado* | The text below is the ERP's reason. Correct it and press the button again |
| *Ler faturas de fornecedor faz parte do AITOOL Pro* | No active key for this company. Paste it in *Definições › Licença* |
| *Para criar ou alterar fichas e documentos, comece primeiro os 90 dias grátis desta empresa* | Nobody started the 90 days of this company yet. Press **Começar os 90 dias** above the message box and ask again |
| *Só quem pode criar fichas ou documentos com o assistente começa os 90 dias* | Your permissions do not let you create anything with the assistant. Ask an ERP supervisor |
| *Não foi possível guardar o início na base de dados desta empresa* | No day counts. Whoever runs the database has to run `AI_Schema.sql` and give the ERP login the rights it lists. The file is in `SG100\Config\EV\Extensions\AITOOL\sql` (`LE` or `LP` instead of `EV`, depending on the edition) |
| *Criar ou alterar fichas e documentos precisa agora do AITOOL Pro* | The 90 days or the licence of this company ended. Ask for a key in *Definições › Licença*. Meanwhile, ask the assistant to fill in the ERP window and save it yourself |
| *À espera do ERP* | See whether the ERP has a window open and answer it. The card then says whether it was saved; do not repeat the request |
| *Aguarde o fim da resposta para confirmar* | The assistant is still answering. Wait for it to end |
| *não tem série por omissão* | Name the series in the request: *"na série 2026"* |
| *A série … não aceita documentos em …* | The series has ended or has not started. Name another, or ask an administrator to extend it |
| *A série … tem N documento(s) sem assinatura* | The ERP takes no new documents in that series. Talk to the ERP technician |
| *O artigo … usa números de série e a linha não…* | Answer with the numbers, one per unit. To see them, ask for the stock of the article |

### Files and history

| What you see | What to do |
| --- | --- |
| *Este PDF é uma folha de dados* | The series has no report assigned in the ERP, or the report file is missing. Ask whoever manages the ERP to assign it |
| *Não foi possível guardar o ficheiro* | If it is open in Excel, close it and try again |
| *Sem permissão para guardar nessa pasta* | Choose another folder |
| *O histórico desta conversa não vai ser guardado* (DB_002) | The chat still works. Ask the database administrator to run `AI_Schema.sql`, which is in `SG100\Config\EV\Extensions\AITOOL\sql` (`LE` or `LP` instead of `EV`, depending on the edition) |
| *Os componentes de formatação do chat não carregaram* (UI_003) | Reinstall AITOOL |

### The assistant does not open

The window **O AITOOL não pode arrancar neste posto** says what is missing. **Copiar relatório** copies
the detail to send to support.

| Code | What is missing |
| --- | --- |
| `ERP_004`, `ERP_005` | The ERP is old. Update it to version 10.20 or later |
| `ERP_006` | The ERP's extensibility engine is not installed. Repair or reinstall the ERP |
| `SYS_002` | .NET Framework 4.8. Windows Update installs it |

If the message is *O chat precisa do Microsoft Edge WebView2 Runtime* (UI_001), install that component
from Microsoft's site and open the ERP again.

The messages of supplier invoices are at the end of
[section 5](#supplier-invoices-as-a-pdf-or-a-photo).
