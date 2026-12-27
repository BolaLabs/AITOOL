# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the project uses [Conventional Commits](https://www.conventionalcommits.org/).
Unreleased work is tracked under **Unreleased** until it is tagged.

## [Unreleased]

## [2.29.2] - 2026-12-27

### Highlights

- **PDFs that failed now come out.** *Gera o PDF do orçamento ORC 2023/2* works again when the series has no map, with a
  data sheet that is easy to read, and internal documents print with the map of the company.
- **The database script comes with the installation.** Where the ERP's login may not create tables, the messages ask
  the database administrator to run `AI_Schema.sql`. The file is now in the AITOOL folder, and the messages say where.
- **The third-party notices are installed too**, as the licence says.
- **The licence says which SAP files AITOOL carries.** The report module embeds the .NET assemblies of SAP Crystal
  Reports; the texts said that no SAP binary was distributed.

### Added

- `sql\AI_Schema.sql` and `THIRD-PARTY-NOTICES.md` are installed next to the extension.

### Changed

- The licence (now version 1.4) says that the report module embeds the .NET assemblies of SAP Crystal Reports, which
  remain the property of SAP and are governed by SAP's terms. Nothing else changes in it, and nothing was added to or
  removed from the reports.
- The library that makes the PDF data sheets, PDFsharp, is back at the version with a permissive licence (MIT). The one
  in versions 2.23.0 to 2.29.1 was under AGPL-3.0.
- The third-party notices list what the setup really carries: the SAP files, the IBM Plex fonts, every .NET library and
  the libraries inside Mermaid. They now have the copyright of each one and the full text of the licences.
- The messages about missing `AI_*` tables, and the user guide, give the folder where the script is.
- In Windows **Apps** and in the setup, the product is now called "AITOOL — Assistente de IA para o PRIMAVERA".

### Fixed

- *Gera o PDF do orçamento ORC 2023/2*, when the series has no map, failed in versions 2.23.0 to 2.29.1 with "Não foi
  possível gerar o PDF". The data sheet is made again, and it is now readable: Portuguese dates and amounts, long
  descriptions in full, totals at the end, and on every page that it is not the official document.
- The PDF of an internal document (a stock entry, a production plan, an internal request) never used the map of its
  series: the assistant said that the series had none, even when it did. It now prints with the company's map.
- Windows showed version 0.0.0.0 in the properties of `AITOOL.Core.dll` and `Shared.Config.dll`. They now show the
  version of the product.
- The installation guide said that workstations need nothing else. Each one needs the .NET Framework 4.8 and the
  WebView2 Runtime, and the setup only checks the machine where it runs.
- The security documents did not say that the setup reads the SQL login of the ERP, that the assistant saves stock
  documents, and that the DevExpress files come with the setup. They do now.

## [2.29.1] - 2026-12-27

### Highlights

- Your copy of AITOOL says who supplied it, and where to ask for help, in every place you look: the ribbon tab,
  "Portal", the key request in Definições › Licença, the guide, the setup and the licence it shows. Update as usual;
  your settings, your key and your conversations stay as they are.
- The time shown for a group of ERP steps is right again: it counted the same seconds twice.

### Changed

- Who supplies the copy comes with the copy itself and is no longer a setting. Configuration files from earlier
  versions keep working and need no change.
- The manual inside Aprender names the ribbon tab you have in your ERP.
- The name, the copyright and the support address in the file properties, in the setup and in Windows Apps are
  the ones of whoever supplied the copy.
- The setup keeps its installation record in `HKLM\SOFTWARE\AITOOL`, and moves the one of an earlier version there
  when you update. Only matters if a script of yours reads it.
- The licence (now version 1.3) says the AITOOL Pro key is issued by the authorised reseller, named in the proposal
  and in the invoice. What you may and may not do, the 90 days and AITOOL Pro are the same.

### Fixed

- In the line that sums up the steps of an answer ("5 passos no ERP · 3,5 s"), the time of a group of ERP steps was
  added to the time of the steps inside it, so it could show almost double.

## [2.29.0] - 2026-12-27

### Highlights

- Stock from the chat: "Transfere 3 B0001 do armazém A2 para o A1" or "Dá saída de 1 A0001, partiu-se" shows the
  stock before and after on a card, and the document is saved only from its button. Articles with serial numbers now
  work in sales, purchases and stock: you give the numbers, or choose from the list.
- Change an article by asking, "Muda o preço do artigo A0001 para 1050 euros", with each field before and after on the
  card.
- Four ready-made skills: "Prepara as cobranças da semana", "Que artigos estão em rutura de stock?", "Que encomendas
  por entregar temos?" and "O que falta para o fecho do mês?".
- Personnel data starts blocked for everyone, ERP supervisors included. If someone in your company asks the assistant
  about employees or salaries, a supervisor has to allow it in Definições › Permissões.
- Corrected: the discount asked for a variant of an article with dimensions was lost without a warning, in sales and in
  purchases; "Faz uma encomenda ao fornecedor" prepared an invoice; and a supplier invoice with a changed IBAN was
  listed as ready to post. Update every ERP that has AITOOL.

### Added

- Change an article by asking: "Muda o preço do artigo A0001 para 1050 euros e o stock mínimo para 12",
  "Passa o A0005 para a família M01", "Inativa o artigo A0007.PRETO". Description, family, subfamily, brand,
  model, barcode, VAT, units, weight, notes, inactive, PVP 1 to 6 and the minimum, maximum and reorder stock,
  of the article or of one warehouse. The card shows each field before and after, and only what you asked for
  is saved, through the ERP's own validation. If somebody changed the record since the card appeared, nothing
  is saved and a new card shows the values of now.
- In an article with dimensions, the price, the stock limits and the barcode belong to each variant: asked for
  on the parent, the assistant names the variants instead of saving something no document would use.
- "Muda o código do artigo A0001" is answered with the function the ERP has for it, «Alteração de Códigos». The
  base unit is not changed either, and the assistant says why.
- The assistant now knows where the ERP keeps stock movements, serial numbers, bank accounts, accounting entries,
  projects (obras) and fixed assets, for questions such as "Que movimentos teve o artigo A0002?", "Que números de série do A0004 estão
  em stock e em que armazém?", "Qual é o saldo de cada conta bancária?", "Que gastos tivemos em 2016?". A question about
  stock movements used to fail on a table that does not exist.
- Four ready-made skills. "Prepara as cobranças da semana" lists what is overdue by customer and age and drafts an
  e-mail for each one you choose, without sending it. "Que artigos estão em rutura de stock?" suggests how much to
  order, less what is already on its way, and prepares the order to the usual supplier for you to confirm. "Que
  encomendas por entregar temos?" shows the open customer orders, the days late and whether there is stock. "O que
  falta para o fecho do mês?" lists documents to invoice, purchases with no invoice, overdue items, series about to
  end and missing numbers, and changes nothing. Any of them can be switched off in Definições › Skills.
- Stock entries, exits and transfers from the chat, without opening the editor: "Transfere 3 B0001 do
  armazém A2 para o A1", "Dá saída de 1 A0001 do armazém A1, partiu-se", "Dá entrada de 5 A0001 no
  armazém A1 a 12 euros". The card shows, on each line, the warehouse, the location and the stock there
  before and after, and the document is saved only from its button. The document type and the series come
  from the ERP. The units leave from the article's usual location when it has enough; otherwise, and always
  for the lot, the assistant shows what there is and asks, instead of choosing. It says why, and prepares nothing, when the warehouse does not
  exist, when the article does not move stock, is made of components or has variants and none was named,
  when there is not enough stock and the company does not let it go below zero, and when the transfer type
  issues a transport document, which only the ERP's editor does well.
- A permission of its own for stock, "Entradas, saídas e transferências de stock", so that who looks after the warehouse
  does not need the one for purchases or sales. **Look at it if your company already blocks things:** like
  any permission nobody has set, it starts allowed. It also covers the ERP's own windows for internal documents and
  transfers, which until now followed only "preencher e clicar em janelas do ERP".
- Articles with serial numbers in the documents the assistant prepares: "Faz uma fatura à SOFRIO com 1
  A0004, número de série 9", "Dá entrada de 2 A0004 no armazém A1, números de série 20 e 21". It works in
  sales, purchases, credit notes and stock documents, which until now were refused. The assistant checks that there is one number per
  unit, that none is repeated, that what comes in is not in stock already and that what goes out is there,
  in the right warehouse; the card shows the numbers. If you do not say them, it lists the ones in stock and
  asks: it never picks one for you. Asking for the stock of such an article also shows its numbers and where
  each one is. An invoice read from a file still sends these articles to the chat, or to the purchases editor.
- Permission «Dados de recursos humanos», in Definições › Permissões: who may ask the assistant about
  employees, salaries, absences and holidays. It starts blocked for everyone, ERP supervisors
  included, also in a company that never opened that tab. A supervisor allows it for everyone, for a
  profile or for one person, themselves included. While it is blocked, "Que faltas teve o funcionário
  001 este mês?" gets a refusal that says who can give access, the account of an employee is left out
  of the balances and of the queries about pending items, and the assistant does not read or fill in the human resources windows you have
  open. You go on using them. Free queries that read a table of another module with the employee in it
  are refused too.

### Changed

- When the answer has a number that is not in what was read, the line *Origem dos dados* under it now names the
  number in amber, "Por confirmar: 18 899,26", instead of counting how many were found. A good table with one
  wrong digit in the sentence below it used to pass unnoticed. A sum by group counts as read, so the two yearly
  totals of "Compara as vendas de 2025 e 2026 por mês num gráfico" are confirmed.
- The note under a table cut at its first lines now speaks to you. It used to show the instruction meant for the
  model, "faz outra query com SUM ou COUNT".

### Fixed

- A supplier invoice whose IBAN is not the one on the supplier's record was listed in the inbox under
  *Prontas a lançar*, as if nothing was wrong. It now waits in *Falta confirmar*, with "O IBAN não é o da
  ficha do fornecedor" on the line, until someone opens it and ticks that they saw the problem. The same
  goes for a document where none of its accounts is on the record. The list also names any other problem
  that holds a document, instead of "Há um problema por esclarecer".
- *Pedir uma chave* and *Renovar no site*, in Definições › Licença, opened the home page of the site. They
  now open the contact form of who supplied this copy of AITOOL, with the subject already chosen.
- Dropping on the inbox a document that somebody had withdrawn said "já está na caixa de entrada", over an empty
  inbox. It now says that it was withdrawn, with *Repor* right there.
- "Faz uma encomenda ao fornecedor F0001 com 15 CMP-PR001" prepared an invoice, and asked for the serial numbers
  of goods nobody had received yet. It now prepares the supplier order type the company uses most, and the card
  says which one.
- "Faz uma FR série C à SOFRIO com 2 A0001", with the document said by its type code and followed by the series, was
  taken for a request about the series: the assistant went to the sales editor, slower and without the card. It now
  prepares the document like "uma fatura-recibo", and "número de série" is never read as the series of a document.
- "Qual o preço do A0004 para o cliente SOFRIO?" answered that the article has no price, when the invoice of the same
  request charged it. The price is now the one of the price line on the customer's record, and the assistant also
  says the discount the record gives.
- A sales or purchase line for which the ERP has no price said nothing on the card and went in at zero. The card
  now warns, so that you can cancel and give the price.
- The discount asked for a variant of an article with dimensions ("7 CMP-HDD001.SATA2-250 com 10% de desconto") was
  lost, in sales and in purchases, unless the price was given too. The description, and the VAT rate read from a supplier
  invoice, went to the wrong line in the same way. The card also announced the variant itself as a line added by the ERP.

## [2.28.0] - 2026-12-26

### Highlights

- Supplier invoices (AITOOL Pro) from a PDF, a photo, an e-mail or an electronic invoice: drop them on the chat,
  and the assistant reads the AT QR code and the lines, checks the sums against the ERP and prepares
  the purchase document. Most digital invoices are read on the computer itself: no AI, no cost, nothing sent.
- A shared inbox for supplier documents, with more than twenty checks before anything reaches the ERP:
  wrong sums, an invoice already posted, another company's invoice, a changed IBAN. Any colleague can go on
  from where it was left.
- Permissions for each user, about sixty short lessons in "Aprender", and the user guide inside the
  assistant.
- AITOOL Pro keys, in Definições › Licença. A company that already used AITOOL 2.27.0 or earlier keeps
  creating records and documents free, with no key and no time limit. In any other company it is free for 90 days, from
  the moment somebody starts them.
- Privacy: earlier versions left what was typed in the chat in plain text in the user's Windows profile.
  This version erases it and no longer keeps it. Update every ERP that has AITOOL.

### Added

- Definições › Licença: paste an AITOOL Pro key and see the plan, the company it belongs to and
  until when it is valid. The key is checked on this computer, with no network connection,
  against the NIF of the company that is open. A renewal replaces the key before it, a key
  pasted with the line breaks of the e-mail is accepted, and after the paid period there are 7
  days with a warning. A company that already used AITOOL needs no key for what it had. Reading
  supplier invoices is the first AITOOL Pro feature: without a key, "Faturas recebidas" and the clip
  say so before a file is chosen and open the tab, and the documents already in the inbox, posted ones too,
  can still be opened. The panel shows the state in words and colour, the
  plan, the days left and the NIF to give when asking for a key. A line above the message box says when
  a licence has to be renewed or has ended; closed, it does not come back. A key added in one ERP window
  counts in the others, and `AITOOL_LICENSE_KEYS` installs one for every user of a computer. Tried in the
  ERP with valid, renewed, expired, altered and another company's keys.
- Permissions for each user of the assistant, in Definições › Permissões. An ERP supervisor allows or
  blocks eleven things, for everyone, for an ERP profile or for one user: creating sales documents,
  purchases, receipts and payments, or records; filling in ERP windows; opening them; free queries;
  the document inbox; printing, exporting and e-mail; pages sent to a model on the internet; and
  internet search. Each line says what applies, where it comes from, who chose it and when. A change
  reaches the other computers in less than a minute, and stops a save that was already waiting on a
  card. Everyone else sees their own permissions. Nothing is restricted until a supervisor chooses.
- **AITOOL Pro.** Supplier invoices (Portuguese or foreign), credit notes, till receipts and scans, as PDF, JPG,
  PNG or TIFF: drop them on the chat, paste a picture or use the clip next to the message box.
  Each one becomes a card with the page beside the values. The QR code of the AT gives the
  supplier, number, date and totals in under a second, on the computer itself, with no AI.
- E-mails and packages open by themselves: drop the supplier's e-mail (`.eml`, `.msg`), a ZIP or a
  signed file (`.p7m`), and each document inside becomes a card. Logos and signatures of the e-mail
  stay out, and what could not be opened is named.
- Documents from Word, Excel and LibreOffice, web pages and plain text, and photos in HEIC (iPhone),
  WebP or AVIF, are read like a PDF. Nothing they point to on the internet is fetched.
- Electronic invoices (UBL and CII, as in CIUS-PT, Peppol, Factur-X and ZUGFeRD) give their values
  straight from the file, lines included, with no AI. They count only when the page says the same
  number, total and tax number, and a PDF with its XML goes in as one document.
- A PDF, Word or Excel file with a password asks for it. When it is the company's own tax number, as
  many suppliers do, it opens without asking. The password is not kept.
- The assistant no longer changes what comes from the QR code, nor what stopped a document: that is for
  the user, on the card. Anything else it changes is marked as changed by the assistant.
- An e-mail or ZIP with more than 10 files goes to the shared inbox instead of filling the
  conversation, and says how many documents it brought.
- Bad copies read better: photographs taken at an angle, pale prints, shadows and noise are cleaned
  and levelled on the computer before the text is recognised, and what each attempt saw is joined.
- Every document opens in a small program of its own, `AITOOL.Reader.exe`, outside the ERP. A damaged
  file, or one made to do harm, closes that program and never the ERP, and "Parar" works at once.
- A damaged file says what is wrong with it ("O PDF está danificado na página 2"), and a blank page is
  not sent to any model.
- The lines, the due date and the IBAN are read on the computer first, from the text of the PDF or
  with the text recognition of Windows on a scan, and count only when they add up to the QR code to
  the cent, for each VAT rate. The card then says "Lido neste computador · sem custo, sem enviar
  nada".
- When that is not enough, an AI model that sees the page reads it. The assistant asks first and
  says which provider receives it; "Enviar sem perguntar" stops the question, and with a model on
  your own network nothing leaves it. A document you keep on the computer ("Usar só o QR") is not
  told to the assistant either. When several documents wait, "Ler os N documentos" answers for all
  of them.
- A second opinion: when the lines do not add up, or the first model fails, another model of your
  choice reads the page, and its answer stays only if the sums close. On a document read on the
  computer, "Ler também com ..." asks the model for a reading as well.
- A PDF with several invoices, as a power bill or a month of tolls, becomes one card per invoice,
  in the order of the file ("2.º de 3 no mesmo ficheiro"), up to 20 per file. A document in the file
  without a readable QR code gets a card of its own too, and each card shows only its own pages.
- A supplier created from the card is born in the currency of the document, and when a similar record
  exists the card offers it first, so the same supplier does not end up with two records.
- The supplier on the card can be chosen or changed ("Fornecedor no ERP"): when the tax number is not
  readable, or when two records share it, the card shows both and waits for your choice.
- "+ Acrescentar linha" adds a line the reading missed, and the kind of document (invoice, credit
  note, invoice-receipt) can be corrected on the card.
- An invoice in another currency goes to the ERP in that currency, at the rate the ERP has for its
  date. The confirmation card shows the currency and the rate.
- When you changed lines by hand, reading the document again asks first. The articles you had
  confirmed stay on the lines that come back the same.
- When the document in the ERP was cancelled after it was posted, "Voltar a lançar" on the card opens
  it again for work.
- "Deixar o assistente ver" gives the assistant a document you had kept on the computer. Until then
  it only knows the document is there. The same goes when one provider reads the document and the chat
  uses another: leave given to one is not leave for the other.
- Insurance premium receipts go in like an invoice, with the stamp duty as part of the price.
- What is not an invoice (receipt, pro-forma, quote, statement, proof of payment) stops, and the
  card says what it is and which document to ask for.
- Every value is checked before the ERP sees it: quantity, price and discount of each line, the
  lines against the net amount, each VAT rate, tax numbers, IBAN, dates, the text inside the PDF,
  and in the ERP the supplier, the IBAN on its record and whether the invoice is already there.
  When the invoice withholds tax and the ERP would not, the card says it before you save.
- Articles are suggested from what was bought from that supplier before, by the supplier's own
  reference or by name. A suggestion waits for "Aceitar". An invoice can also go in with one line
  per VAT rate.
- "Preparar no ERP" shows the purchase document with the ERP's own totals next to the total of
  the invoice, and says the difference when there is one. Only "Gravar documento" saves it, and
  the original file is then attached to the document in the ERP.
- "Caixa de entrada": every document you attach is kept in the company's database and is still there
  after closing the ERP. The tray button at the top of the chat (`Ctrl+I`, `/entrada`) shows how many
  wait, grouped by "Prontas a lançar", "Falta confirmar" and "Por ler", what is due first on top.
- The team works on the same list. A document says who has it open, "Assumir" moves it to you, and
  the card on the other workstation closes with a note. While a colleague is saving it in the ERP
  nobody else can take it, so the same invoice is not posted twice. A workstation that closed without
  warning frees its documents after 10 minutes.
- Files dropped on the inbox itself, up to 30 at a time, are kept without opening a card. "Ler os N"
  reads the ones that wait, naming first who receives the pages.
- "Deixar para depois" closes a card and keeps the work; "Seguinte na caixa" opens the next one after
  saving; "Retirar" can be undone for 30 days.
- The same file does not go in twice, and the same invoice in another file is flagged even when a
  colleague brought the first one.
- The day's summary counts the supplier invoices that wait and the ones about to fall due. Ask "O que
  há na caixa de entrada?": the assistant opens the list and says how many there are.
- Definições › Documentos lets a workstation keep nothing. The two new tables are created on first
  use, or by `sql/AI_Schema.sql` where the ERP login may not create tables.
- Ask about what you dropped: "O que falta nesta fatura?", "Põe o artigo A0001 na linha 2",
  "Acrescenta uma linha de portes de 12 euros", "O fornecedor é o F0003".
- Questions about purchase documents: "Faturas de compra do F0003 este mês" lists them with the
  supplier's own number, and the list opens in Excel like the sales one. A list with more than one
  currency has a total for each.
- The price of each article is compared with the last purchase from the same supplier ("Preço
  43,8 % acima da última compra"), and the due date with the terms on the supplier's record.
- Definições › Documentos shows the three steps of the reading and lets you choose who does each:
  the chat's model, OpenRouter, Mistral, Google Gemini, OpenAI, Anthropic, Ollama, LM Studio or
  another server that speaks like OpenAI. The models that see images are listed live, with the
  price, and the ones we tested with how many of 18 made-up invoices they read without an error,
  the time and the cost. "Testar leitura" tries your choice on a sample invoice.
- An address outside your network has to start with https://, so an invoice never travels in the
  clear. The key of a server of your own goes only to that server.
- Your permission is for the place the card names. When the settings change after that, the card
  asks again, and with "Nunca enviar" no button on any card sends a page out.
- When the invoice prints several bank accounts, a foreign one or a direct debit, all of them are
  compared with the supplier's record, and the card warns when none is the one you have
  and names the ones you do not have.
- Long invoices show the first 12 lines, with how many of the others wait for you.
- `create_purchase_document` takes the date and due date of the supplier's document and the VAT
  rate of each line: "Lança a fatura FT 2026/123 do F0003 com data de 4 de dezembro".
- "Aprender", in the menu next to the message box, on the start screen and with `/tutorial`: about sixty short
  lessons on everything the assistant does, each with its steps. "Experimentar" puts the example in the
  message box, with the name to change already selected, and never sends it. "Mostrar-me onde" shows the
  button on the screen, opening the settings when it is there. The search finds words with or without
  accents, and what you have done stays ticked on that computer.
- The user guide is inside the assistant, in the tab "Manual" of the same panel, with contents and
  search. It needs no internet, and most lessons open their section.
- A guided visit of five stops the first time someone with no conversations opens the assistant. One
  click or Esc leaves it, and "Repetir a visita guiada" in the panel brings it back.
- Two new lessons in Aprender: using a local model with LM Studio, and choosing how long your conversations
  are kept. The guide explains both step by step.

### Changed

- In a new, blank record, the assistant also writes the code when the company does not have it yet ("Preenche a ficha
  do artigo AIT9991, 'Cabo de teste 2 m', unidade UN, IVA 23"), and the saving stays with you. A code that
  already exists is not written, because the ERP would open that record over what is filled in: the
  assistant says so. Before, it left the code out and blamed a record that was not open.
- The user guide covers everything the assistant does today, in Portuguese and English: the first
  steps, the start screen, conversations, charts and PDF, each kind of document and record, every
  setting, skills and recipes. A new last section, "Problemas frequentes", lists the messages the
  assistant shows and what to do about each one.
- `/ajuda` (or `F1`) is shorter and in groups: what to ask, commands and shortcuts. Its examples work
  in any company, where the old ones used a customer code that did not exist ("CLI001"), and it points
  to `/tutorial` and to the manual.
- The ribbon tab carries the name of whoever supplied your copy, and "Portal" opens their site.
- The foot of Definições says who supplies your copy, next to the version, and how the company stands:
  "AITOOL Community." or "Licença ativa.".
- The diagnostics report and the support package name who supplies the copy and where to ask for help.
- The licence is now the AITOOL Community License 1.2. Premium features, marked as such, need a key
  issued for the company. In a company that already used AITOOL 2.27.0 or earlier nothing
  changes: creating records and documents stays free, with no key and no time limit. In any other company
  it is free for 90 days and then needs AITOOL Pro; questions, analysis, opening ERP windows and filling
  them in stay free. The 90 days count only from "Começar os 90 dias", in Definições › Licença or above the
  message box when a request needs them. They are started once and hold for the whole company. The same tab
  says how many days are left, the chat gives notice in the last 14, and nothing already saved is touched.
  Whoever runs `sql/AI_Schema.sql` by hand has to run it again: there is a new table, `AI_Licence`.
- Definições › Ferramentas is written for people: each line says what the assistant can do ("Ver
  pendentes", "Criar documentos de venda") instead of the technical text sent to the AI model, and the
  search finds words with or without accents. The internal name and that text appear with
  "Mostrar o detalhe técnico". "Procurar uma empresa pelo NIF" left the group of what saves in the ERP: it only looks up.
- The first start is easier to follow. The dot beside the model's name is green only when there is an AI
  provider to answer. Sending a message without one says what is missing and keeps what you wrote, instead
  of opening the settings under a notice. With LM Studio chosen, the settings say that it needs no key. The
  texts about the key, the model and the temperature lost the technical terms.
- The settings fit a narrow panel better: the reasoning levels stay on one line, buttons such as "Remover"
  and "Abrir pasta de registos" keep their own size, licence keys are set apart from each other, and each
  explanation sits next to its field.
- Plainer words across the chat: "conversa" instead of "sessão", the hint under the message box says what
  `@` finds, an empty list of conversations says what goes there, a skill is explained without file formats,
  and Decisões rápidas says where the missing OpenRouter key is pasted.
- The buttons under a supplier invoice stay on one line in a wide window.
- The lessons also cover the suggestions below an answer, diagrams, a supervisor reading a colleague's
  conversations, and "Segue o geral" in the permissions. The guide lists the settings tabs in the order of
  the screen and points to the right section for recipes.
- In Definições, the tabs that save each change at once (Permissões, Pesquisa web, Decisões rápidas,
  Documentos, Skills and Licença) show only "Fechar". "Guardar" and "Cancelar" stay where they do
  something. Closing with changes not saved says on which tab they are, and takes you there.
- In Definições › Pesquisa web, the first key you paste for a provider switches it on, and the chat says so.
  Before, the key was saved but nothing was searched until you also ticked the box beside the name.
- With the chat docked in a narrow panel, the ten tabs of Definições are one list at the top instead of
  three rows of buttons. It works with the keyboard, and links such as "Ver licença" still open the right section.
- The licence, permission and web search messages write the way to a setting as the guide and the lessons do:
  "Definições › Licença".

### Fixed

- A request to create something is no longer learned when it stopped halfway. Asked for a receipt without a licence
  or permission, the assistant could keep "open these windows" as the way to do it, for every computer of the company,
  and repeat it even after the licence was installed.
- A learned price question uses the customer of the new request. "Quanto custa o A0005 ao ALCAD?" could get the price of
  the customer it was learned with.
- What is typed in the assistant no longer stays in the files of its built-in browser. Up to 2.27.0 the
  browser (Microsoft Edge WebView2) kept messages and other typed values in plain text in the user's own Windows
  profile, also after the conversation was deleted. Opening the assistant erases what earlier
  versions left there. Nothing was sent anywhere, and keys of AI providers were not among them.
- Links in the chat open in the browser of the PC: the sources of an internet search and "Obter uma
  chave" in the settings did nothing when clicked.
- "Anula este documento" in an open editor could press the "Anular" of the attachments tab instead of the
  one of the document. The ERP asked first ("Confirma a anulação do anexo selecionado?"), so nothing was
  lost without an answer. The assistant now presses the button of the document; the other one is called
  "Anular (Anexos)" and only counts with that tab open. Verified by annulling a purchase invoice.
- The confirmation card of a click in an ERP editor names the document with its number ("VFA A/28,
  entidade PCC"); the number was missing. The ERP's question about the reason for annulling, which names
  no document, shows it on the card too.
- "Abre a VFA A/28 no editor de compras" no longer opens an empty editor on the way.
- A supplier invoice opened in the chat ("mostra a VFA A/21") read "-5 x -300,00" with a total below
  zero, because the ERP keeps purchases with the sign turned round. It now reads "5 x 300,00", as in
  the editor of the ERP. A customer's credit note does the same, and a list of purchases has invoices
  above zero and suppliers' credit notes below.
- Documents brought over from an older version of the ERP showed a total of 0,00, in the card, in lists
  and in sums, because the ERP leaves that column empty for them. The total is now worked out from its
  parts, as the ERP does ("quanto faturei com IVA em 2015?").
- The card of a document shows its date again; it was always "-".
- When a credit note or a refund is prepared, the answer always says which invoice it comes from. It was
  on the card, and sometimes missing from the sentence.
- The people to choose from in Definições › Permissões are the active users of the ERP; the ones that
  were turned off no longer fill the list.
- **The ERP no longer gets slow with the assistant in its panel.** From the first time its main window was drawn
  again (a menu, a message, another program on top), the ERP kept redrawing itself for hours, took up to a whole
  processor core and answered late. It now stays at rest when nothing is happening.
- Putting a customer or supplier in an ERP window by name now leaves a line in `/auditoria`, like the
  other fields the assistant fills in, and is never repeated by itself when the ERP is slow to answer.
- The notice of a document whose series has no report in the ERP was missing accents ("A serie",
  "atribuido").
- The confirmation card wrote EUR next to every amount, even when the sales document, the receipt or
  the payment was in another currency. It now writes the currency of the document, and the rate.
- In a table of results, a column of amounts shows two decimals on every row ("1 800,00" and "−120,60"),
  and no longer "1800" next to "−120,60".
- An amount that came from the card waiting for your click is no longer counted as missing in "Origem dos
  dados" ("0 de 1 valores nos dados"), and "Dá-me de alta o cliente…" is understood as creating a record.
- Asking for two kinds of document at once ("os orçamentos e as proformas do SOFRIO") answered at the
  first try that there were none. The list of documents now takes several types together.
- A line with quantity 0 was turned into 1 without a word, in sales and purchase documents. The
  assistant now asks for the quantity.
- Numbers are read the same way everywhere, whatever the regional settings of the computer: "10.5",
  "10,5", "1.250,50", "1,250.50" and "12,50 €" give the same amount in a document, a receipt, an
  article or a window of the ERP. "10,5" could become 105 on the confirmation card.
- A quantity, price or amount the assistant cannot read ("2 un", "dez euros") stops the line and is
  quoted in the answer. It used to become 1, 0 or nothing, without a word.
- A line with no quantity still goes in with 1, and the confirmation card now says so. An amount that
  can be read in two ways ("1.250") appears on the card with the way it was read.
- The lines on the confirmation card are now the very ones that are saved in the ERP. The card used
  to read the request by itself and could show other quantities or prices.
- A receipt or payment of 0 is refused. It used to settle everything that was selected.
- An amount written in a window of the ERP now goes in with the decimal mark of that field, and is
  compared as a number: a field that kept 15 no longer counts as filled with 5, and text in a field
  that only takes numbers is refused before it is written.
- "Escolhe Fatura" in a list with "Fatura-Recibo" first now picks "Fatura". Lists, fields and buttons
  take the exact name, then the only one that begins with it or contains it. When several fit,
  nothing is chosen or clicked and the assistant says which ones there are.
- "Parar" now also stops a click, a value or a function that was still waiting for the ERP to be free.
  Before, it could still happen seconds later, or end in the ERP's "Ocorreu um erro inesperado".
- When a window of the ERP does not answer a click in time, the assistant says that it does not know
  whether it was done and asks you to check, instead of saying it failed. A click given up on is no
  longer made by itself when the ERP comes back.
- The card of a click in the ERP ("Gravar", "Anular") now names the window, the document in it and its
  entity ("Editor de Vendas · FA 2026/13, entidade C001"), and the click goes to that window or to none:
  if it was closed, or shows another document meanwhile, nothing is clicked and the card says why.
- "Abre uma fatura nova" no longer goes to an editor that already has an entity or lines. The
  assistant opens another editor, or, when the ERP is set to "Usar a mesma janela", leaves that
  document as it is and asks what to do with it: save it, close it, or go on with it. The same holds
  for purchases, internal documents and settlements, and an entity is no longer put over another one
  in a document with lines unless you ask for that change.
- "Filtra pelo cliente Exemplo & Filhos, Lda" no longer looks for two customers. In the filters of the
  explorers several entities are separated by `;`, and a comma is part of the name.
- With two windows of the same name open, the assistant works in the one in front. When neither is in
  front it says which ones there are, with their documents, instead of taking the first.
- "Tentar novamente" and "Regenerar" on an older answer asked the last question again instead of its
  own, and threw away what was being written in the message box. The answer that was replaced, and its
  steps, no longer come back when the conversation is opened again.
- A sales document asked for in another currency ("um orçamento em USD") came out in the customer's own
  currency without a word. It now goes in the currency asked for, at the rate the ERP has.
- When the last exchange rate in the ERP is more than a week older than the document, the
  confirmation card says from when it is. The ERP uses it and says nothing.
- A purchase document with an earlier date takes the exchange rate and the due date of that date, not
  of today.
- An invoice in dollars with a QR code was going to be recorded with the euros of the code as if they
  were dollars: the code always has its amounts in euros. The amounts now come from the page, and the
  card shows the rate the supplier used.
- When a supplier's document does not say its currency, the one on the supplier's record is used and
  the card asks to confirm it. It used to be taken for euros.
- A purchase document of a supplier whose record is in a regime without VAT came out with no VAT
  even when the rate was given. The invoice now decides, and the card says to review the record.
- With a supplier's invoice in hand, the discount on the supplier's record is no longer applied on
  top of the prices already discounted on it. The card says so when it happens.
- In the Executive edition the PDF viewer stopped opening ("Erro ao abrir o visualizador de PDF")
  once a sales or purchase editor had been closed in that session. It now keeps working.
- "Quanto stock tem o artigo A0002 no total?" could answer with the figure kept on the article's
  record, which falls behind the real stock. The answer, the day's summary and "o artigo com mais
  stock" now add up the stock of the warehouses.
- "Qual o stock do I0001?" answered 0 for an article with dimensions. It now adds up its variants and
  shows how much there is of each, by warehouse.
- "Abre a última fatura da SOFRIO" could open a later return instead of the invoice.
- "Qual o artigo com mais stock e quanto custa?" goes straight to the answer instead of looking for
  where the stock is kept first.
- A save the ERP takes long to finish, usually because it is asking something in a window of its
  own, no longer ends in a guess. The card says "À espera do ERP", with the question and its
  buttons and no button to save again, and changes to "Gravado" or "Não gravado" when the ERP
  really answers. The audit trail and the assistant get that same answer, and a conversation opened
  again shows how each save ended.
- A card saves exactly what it showed. "Recebe tudo da SOFRIO" was worked out again when the button
  was pressed, so an invoice settled or issued meanwhile changed the receipt without a word. Now
  the documents, the amounts, the total, the dates and the exchange rate are compared at the click:
  if the ERP says something else nothing is saved, the card says what changed and a new one takes
  its place.
- Part of a document with several instalments goes to the oldest ones, up to the amount asked for.
  "Recebe 100 da FA A/5" on three instalments of 200 settled 100 of each, 300 in all. Part of a
  credit note is that part too, and the card shows each instalment with its number.
- When the pending documents cannot be read, the assistant says so instead of saying there are
  none.
- A batch of steps in an ERP window is never repeated from the start. When a reading at the end of
  it timed out the whole batch ran again, and a line could go into the document twice; only the
  reading that failed is tried again now. Choosing an entity in a window leaves its line in
  /auditoria like the other actions.
- The due date follows the payment terms asked for. "Faz uma fatura à SOFRIO a 60 dias" for a
  customer with 30 days on file kept the due date of the 30 days. The confirmation card of a sale
  now shows the due date, as the one of a purchase already did.
- A PDF without the certification text, the QR code or the company data never comes out as the
  official document: none is made, and the assistant says what the ERP did not give and what to do.
  The branch comes from the document itself, so those of other branches print with their own data.
  When the PDF is only a data sheet, the print button says so too.
- The notes the assistant keeps for itself after a save no longer show up as messages: not in the
  exported conversation, in the list of conversations and its search, nor in the number of
  messages. If editing or repeating an answer fails, the assistant still knows what was saved.
- An answer, a card or a `/compactar` summary stays in the conversation where it was asked for,
  even when you open another one before it ends. After Stop no card appears. The summary now opens
  in its place, not at the end.
- When the page of the assistant crashes, it comes back with the conversation, the cards still to
  confirm and the received invoices, instead of empty. When the whole web component closes, the
  assistant restarts by itself; before, it never came back and a box could hold the ERP.
- History on databases prepared with `sql/AI_Schema.sql`: the script created the table of messages
  without the columns the addon writes, so nothing was kept. Run the script again as `db_owner` to
  add them.
- The assistant reads a grid or a window again after changing it, as often as it needs in one
  request. The third identical read used to be refused as a loop.
- The credit limit warning adds everything up in the company's currency, as the ERP does. An
  invoice in dollars, or one still pending, used to be added as if it were in euros.
- An annulled credit note no longer counts as credit already given: the invoice can be credited
  again.
- The card of a new customer or supplier shows every field that is going to be saved: the address,
  the postal code and the telephone were saved without being on it.
- The card of a sales opportunity shows its code, origin and notes, and the value in the customer's
  currency. The code on the card is the one that is saved; it used to be another.
- Changing the name of a customer or supplier leaves the fiscal name, the one on the documents, as
  it was. The card now says so, and you can ask to change that one too ("muda também o nome
  fiscal").
- When a draft is too long for the e-mail program, the assistant says that only the beginning went
  and to copy the rest from the card. It used to be cut in silence.
- The PDFs of documents no longer pile up in the temporary folder: those of earlier days are
  deleted when the assistant opens.
- A query written by the assistant could change data, or read another company, when a name in it was
  between quotation marks. It now runs only when it is one single read of the current company.
- The assistant's queries no longer lock a table for the people working in it.
- A query that prepares a list first and reads from it afterwards (`WITH ...`) failed unless it asked
  for an order. It now runs.
- **The log and the support package no longer carry what you type or a key.** Messages from the chat page used to
  be written whole, so the text of a question, or the key of the web search or of Jev, could end up in the file. Only
  the name of the action and its length are written now, and keys and passwords are taken out of every log line,
  whatever the provider. Your personal instructions are left out of the support package too.
- **Two ERP windows no longer undo each other's settings.** With two companies open, saving anything in one put back
  what the other had when it started: a tool you had switched off came back on, and a key saved in the other window
  was lost. Each window now writes only what you changed in it, and the file is swapped in whole, so a power cut
  cannot leave it half written. A damaged file is kept aside and the last good version is used.
- **A saved key can be removed.** Empty the field of the provider's key, or press "Apagar" next to the keys of
  TypeSafe, of the documents and of the web search.
- "Recarregar configuração" now reads every setting again, and shows them; before, most were kept as they were.
- When the settings file cannot be opened or written (held by an antivirus or a backup), **Recarregar** keeps
  the settings in force instead of falling back to the defaults, a choice about documents or quick decisions
  that could not be saved is not shown as saved, and deleting a key says so when the key could not be deleted
  from this computer.
- An answer that the network or the AI provider cut half way is no longer shown as if it were complete. The
  assistant asks again once on its own; if it is cut again, the chat says the text may be incomplete.
- Two tools asked for at the same time by a compatible server (LM Studio, vLLM and others) no longer get their
  arguments mixed, and a tool that needs no arguments no longer fails with "Invalid JSON".
- Claude with reasoning: a question that needs several steps in a row no longer loses part of the reasoning
  between steps, which the newer models refuse. What came from the cache now counts in the context and cost panel.
- When the AI provider refuses a request, the chat says why ("prompt is too long", "Key limit exceeded"). Before,
  a refusal for lack of permission always said the key was invalid, and Anthropic's refusals said nothing.
- "Qual o saldo do 0001?" when 0001 is a customer and also a supplier gave one figure that belonged to
  neither. The assistant now gives the two balances apart, what the customer owes and what is owed to the
  supplier, and "do fornecedor 0001" is respected in the balance and in the pending items. The same goes
  for a customer record and a supplier record open with the same code.
- Amounts in different currencies are never added together: balances, pending items and sales analyses
  give one total, one ranking and one overdue amount for each currency, in the answer and on the cards.
- A code that does not exist is no longer answered as zero: "quanto vendi do artigo A001?" says that
  there is no A001 and looks for the article with a similar code. It covers articles, customers,
  suppliers, warehouses and document types, also when only one of several codes is wrong.
- A company whose base currency is not the euro gets its own currency in article prices, new articles,
  new records and opportunities, where the euro was assumed.
- A date the assistant wrote in the wrong form was ignored in the pending items, which then listed all of
  them. It now corrects the date and asks again. Codes with accents, `&`, `+` or `,` work there too.
- Pressing the down arrow while writing a message of several lines erased the whole text. The arrows
  now go through the messages already sent only when the box is empty, and further back than one.
- A suggestion under an answer ("Compara com 2024") threw away what was being written in the message
  box. It is now sent and the text stays.
- A reply or a record with HTML in it next to a document number is shown as text and never runs in the
  chat.
- Closing Definições with the X or Escape threw away what had been changed, without a word. It now asks
  first, and Escape with the list of models open closes only the list.
- Choosing another provider in Definições erased what had been changed in the other tabs.
- Questions such as "Limpar conversa" and "Substituir o ficheiro?" now close with Escape, start on the
  safe answer and give the keyboard back to where it was.
- Enter on a row of a document table opens the menu of the row again. It used to press the first option at once and jump to "Abrir documento no ERP".
- After "Cancelar" in "Abrir no ERP" the row of the table can be used again. It used to stay grey and ignore the mouse.
- The whole page can be used from the keyboard with the focus in sight: the ring is now visible on every button, also in the Windows contrast mode; "Definições avançadas…" in the model list can be reached; renaming, pinning and opening a conversation keep your place in the list; the column menu closes with Escape or with a click outside; Escape closes only what is on top and gives the focus back.
- Code in the answers can be read in the light theme again: it was dark text on a dark ground.
- The document card shows "Anulado" and "Transformado" and nothing on the other documents, instead of
  the internal letter of the ERP; the total and the lines fit in the narrow panel.
- In the narrow panel the name of the model no longer runs under the icons of the header, the title of
  the confirmation card keeps its width, and notices and the list of models stay inside the window.
- Answers read better: headings in proportion, links underlined, quotes marked, less empty space in the
  bubbles.
- "Copiar" in a chart or in the result of a query gives numbers with a decimal comma and the column names
  you see on screen, so they paste into Excel as numbers. When the copy fails, the assistant says so.
- Messages of other days show the day as well as the hour, and conversations of other years show the year.
- Columns of numbers in the answers are aligned by the whole column, not by its first row.
- Clearer texts in Definições: "Endereço da API", "Pasta onde ficam os ficheiros exportados", "Por ordem,
  até um responder".
- Long answers keep their formatting while they are being written. Past two pages the tables, titles and
  code used to show as raw text until the end.
- A name copied from the assistant that starts like a formula ("=", "+", "@") is pasted into Excel as text.
- With a local model (LM Studio) the chat asked for an API key and refused to send, although LM Studio needs none. It now sends, and it keeps working without internet when the model runs on this computer or on the company network.
- "Editar e reenviar" no longer replaces what you were writing: it asks you to send or delete it first. Without internet, "Regenerar" keeps the old answer instead of removing it.
- In the narrow panel (about 400 px) the send button left the message box, and could not be clicked, as soon as the token counter showed the cost; the session panel was cut on the right and the "IA: confirme antes de decidir" note disappeared. All three now fit, from 320 px up.
- The chip that shows the record open in the ERP is no longer cut in the middle of its code, and the name of the model keeps room next to it.
- The menu of a row (right click or Enter) no longer opens behind the message box on the last rows of a list.
- With the high contrast of Windows on, the switches in Definições and the "Guardar" and send buttons are visible again.
- In the narrow panel the header shows the name of the model ("gpt-5.6-sol") instead of the start of its identifier ("openai/gpt-…"); hovering shows it all.
- Esc in the search of conversations clears the search first, instead of closing the panel with the filter still on.
- **Everyday sentences reach the right tool.** "Regista uma compra de 5 A0001 ao F0001", "O SOFRIO pagou a FA
  2026/3", "Quero uma factura para o SOFRIO", "Muda-me o telefone do SOFRIO" or "Mostra-me a FA 2026/3" left the
  assistant without the tool to do it, and "Põe o SOFRIO com condição de pagamento 30 dias" got the one for
  receipts. What counts now is what you ask to do and to what, in any form of the verb, with or without accents. A
  question never brings a tool that writes.
- After `/compactar` the assistant keeps the tools the conversation was already using.
- The AI provider's own web search, where it is switched on, no longer starts for ordinary ERP questions: "Que
  faturas têm retenção na fonte?", "o valor da mercadoria", "uma cotação ao fornecedor" or "procura na lista de
  artigos" were sent to the web, and paid for. The privacy page now says when that search runs.
- Failures that still appeared in English, or with the raw text of an exception, are now in Portuguese and say what to
  do: a query that fails, a database that does not answer, a PDF or an export that is not created, the list of
  models in the settings.
- When the connection to the database drops while the ERP is saving, the card no longer says "Não gravado",
  which nobody could know. It says the outcome is unknown and to look for the document before asking again.
- A record that a colleague changed after the card was shown is not saved over: a new card shows what is there
  now. A field asked to be changed and cleared in the same request is refused instead of guessed.
- Several steps in one request stop at the first one that needs your click, and its card always appears.
- A unit price with more than two decimals (0,0345) shows whole on the confirmation card, instead of 0,03.
- `run_query` no longer reads properties of the server and of its logins.
- In Definições, clearing the API key field or closing with half a key in it deleted or replaced the saved
  key. The key is now saved when a whole one is pasted or when you leave the field, and "Apagar chave" is
  a button of its own. Saving a key takes effect in the chat at once.
- "Recarregar configuração" shows in Definições what the file has now.
- Claude straight from Anthropic: the current models (Opus, Sonnet and Fable 5.x, Haiku 5.5) refused
  requests with the reasoning off, and Haiku 4.5 with it on. Each one now gets only what it accepts, the
  costs and the size of the conversation are the ones of each model, and a request the model declines says so
  instead of ending in an empty answer. Checked with simulated answers, not yet with an Anthropic key.
- Definições › Pesquisa web: a search key you paste is saved when you leave the field. Before, it was
  saved only with `Enter`, and pressing "Guardar" lost it without a word. The notice that no provider
  is on now goes away as soon as you switch one on.
- The small letters that say what is open in the ERP ("CLI", "FOR", "ART") are easier to read with the
  light theme.

## [2.27.0] - 2026-12-23

### Highlights

- "Resumo do dia" on the start screen: what customers owe past its due date, what is overdue to
  suppliers, articles below their minimum stock and sales series about to end. One click asks
  for the detail.
- "Origem dos dados" under each answer: what was read in the ERP, with which filters, and which
  amounts of the answer are not in that data.
- "Excel" on tables, pending items and document lists, with real numbers and dates.
- What is overdue to suppliers is now right: the earlier versions added up their credit notes
  and left out the invoices to pay.
- Each user can choose how long their conversations are kept (Definições › Avançado).

### Added

- "Resumo do dia" on the start screen: what customers owe past its due date, what is overdue to
  suppliers, articles below their minimum stock, and default sales series about to end. Each
  line asks the assistant for the detail with one click. The numbers go from the ERP to the
  screen and are not sent to the AI model. "Ocultar" turns it off on that workstation, and a tool
  switched off in Definições › Ferramentas takes its line away.
- "Origem dos dados" under each answer built on ERP data: what was read, with which filters, how
  many rows, and the SQL when there was one. It also compares the amounts written in the answer
  with the data that was read, and lists the ones the assistant worked out or rounded by itself.
- "Excel" on result tables, pending items, document lists and tables inside an answer. Amounts
  and dates arrive in Excel as numbers and dates, and customer codes keep their zeros. When the
  assistant read only part of the rows, it says so before saving.
- "Guardar as minhas conversas" (Definições › Avançado): always, 1 year, 6 months, 3 months or
  30 days after the last message. Older conversations of that user, in the open company, are
  deleted for good when the assistant opens. Pinned ones stay, and so does the record of what
  was written in the ERP. It starts at "Sempre": nothing is deleted without that choice, and
  the choice of one ERP user never touches the conversations of another.

### Changed

- The chat reads better: stronger contrast in light and dark, larger small print, amounts always
  grouped the same way ("6 172,84"), and a fade on the edge of a table that continues to the
  right. A page of 15 results fits without a second scrollbar.
- Keyboard and screen readers: links to records and documents open with Enter, the technical
  block of each tool opens and closes with Enter or Space, focus returns to where it was when
  Definições closes, and the page has headings and named regions.

- An exported conversation says that the assistant's answers were produced by an AI model, for
  the reader and for programs. The reader sees the notice at the top and "Assistente (IA)" on
  each answer. Programs find it in the file's metadata: the HTML `generator`, `keywords` and
  `description` tags and the Markdown front matter (`ai_generated: true`). This is the
  machine-readable marking that article 50 of the AI Act asks for.

- The assistant no longer works on the Primavera window's own thread while it answers, so the
  ERP stays responsive while text streams in and between steps. Text still arrives in order and
  the stop button still ends a turn at once, both docked and in the chat's own window. While an
  answer is being written, deleting a conversation now waits for the answer to end, as opening
  another conversation already did.

### Fixed

- The overdue amount of suppliers was wrong in "Quais são os documentos vencidos?": it added up
  their credit notes and left out the invoices to pay (in DEMOV10, 369,50 EUR instead of
  79.585,69 EUR). Customers were always right. A credit note past its date now reads "Crédito"
  in the list, not "Vencido". With customers and suppliers in one list, the figures on top show
  what is to receive and what is to pay apart, instead of one sum of both,
  and the list opens on the columns that matter, with the pending amount in view. A question about
  suppliers lists suppliers only.
- Columns hidden in a list of pending items also disappeared from every other table of the
  conversation, without a sign.
- Document lists: the documents of one customer show the name once, above the list, so the total
  fits in the docked panel. Cancelled documents are marked "Anulado" and left out of the total. When only
  the most recent ones were read, the list says that there are more, and so does a query that
  stopped at its row limit (it used to state one row more than it had read as the total).
- "Abre os parâmetros de vendas" could open the user's Preferências instead of saying that the
  parameters are set in the Primavera Administrador.
- Saving a file from the chat (Excel, PDF, conversation) no longer makes the assistant jump to a
  window of its own while the save dialog is open.
- The text under a table is folded only when it is long; a short answer shows whole.
- Security: with the technical tool blocks on, an AI endpoint that sent a crafted tool-call
  identifier could run script in the chat page when the header of the block was clicked. The
  identifier is no longer part of any script.
- With long lists the assistant now always sees the totals. They came after the rows and were cut
  off, so it worked them out again, sometimes with another result.
- A period in a question about pending documents ("Que faturas vencem em janeiro?") is now applied,
  on the due date. The ERP ignored it and returned everything.
- Bold text and headings in the chat looked regular on computers with the IBM Plex Sans font
  installed.
- "Tamanho máximo da resposta" (Definições › Avançado) now does what it says. The value was saved
  and never sent to the model. Left empty it is automatic. With OpenRouter each request now asks
  for a smaller ceiling, so the account's credit is no longer held for 65,536 tokens per request.
- An answer that reaches the maximum size says so at its end, instead of looking finished.
- Executive (LE): "Abre uma fatura nova para o cliente SOFRIO" no longer sends today's date to
  the "Data" check box of the sales editor. The date now goes to "Data Doc.", the field that
  can hold it.

## [2.26.0] - 2026-12-14

### Highlights

- Credit notes and returns reach the card: "Prepara uma nota de crédito ao cliente SOFRIO de 1
  do artigo GAR027 da fatura FA C/1, porque veio partida", or a whole invoice with "Credita a
  fatura FA 2023/2 do SOFRIO2 por inteiro", with the original invoice and the reason the ERP requires.
- Current-account documents without articles: "Regista na conta corrente do fornecedor F0001 a
  nota de crédito número 77 que ele nos enviou, de 100 euros mais IVA" gets a card for a NCF.
- "Cria uma série nova 2026 para as notas de crédito" creates the series from a card.
- A document can carry another date, and an invoice over the customer's credit limit gets a
  warning on the card.
- Quicker: a sales document needs one model round less, and opening an ERP function takes 2,6 s
  on average instead of 3,6 s.

### Added

- Current-account documents with values and no articles: "Regista na conta corrente do
  fornecedor F0001 a nota de crédito número 77 que ele nos enviou, de 100 euros mais IVA com o
  código 23" gets a card for a V/Nota Crédito (NCF) with the supplier's number, the due date,
  the line and the VAT. Credit notes and returns to customers stay certified sales documents,
  and a supplier's credit note with articles goes to purchases (VNC). The VAT is taken by code;
  a rate shared by several codes (23 % has five in DEMOV10) is asked. Saved this way in DEMOV10:
  NCF A/1 (F0001, 123,00) and NCC A/2 (SOFRIO2, -12,30), each stored with the sign of its type.
- A credit note for a whole invoice: "Credita a fatura FA 2023/2 do SOFRIO2 por inteiro, o
  cliente devolveu tudo" gets a card with the invoice's own lines, built by the ERP's reversal,
  in the credit-note series valid today. An invoice that already has credit notes is not
  credited again; the assistant names them and offers to credit only what is left. NC 2026/2
  (FA 2023/3, 10,80) saved this way in DEMOV10.
- A sales document can carry a date other than today: "Prepara uma fatura para o cliente
  SOFRIO com 1 do artigo A0002 a 10 euros, com data de 1 de dezembro de 2026" gets a card with
  "Data 01/12/2026", and the due date follows from that date and the customer's payment terms.
  The series is checked against that date, not against today. Verified in the preview and on
  the card in DEMOV10; the document was not saved.
- Credit notes: "Prepara uma nota de crédito ao cliente SOFRIO de 1 do artigo GAR027 a 67
  euros, da fatura FA C/1, porque veio partida" picks the credit-note type and puts the
  original invoice and the reason on the document, which the ERP requires; the card shows
  "Documento de origem" and "Motivo". The invoice has to exist and belong to the same customer.
  Saved from the card in DEMOV10: NC 2026/1 for SOFRIO (1 bottle of GAR027 returned from
  FA C/1), with the origin, the reason and a negative pending amount, as the ERP itself does;
  a cash refund (DV 2026/1) was saved the same way and the ERP generated its payment.
- An invoice that takes the customer over the credit limit gets a warning on the card with the
  limit, what is already pending and what it comes to with the new document (SOFRIO2 in
  DEMOV10: limit 1,00 EUR, 1.101,60 EUR pending). The assistant warns; it does not refuse.
- New series: "Cria uma série nova 2026 para as notas de crédito" gets a card "Criar série
  NC/2026" with the dates (the whole year unless told otherwise), whether it becomes the default
  and the series it was copied from. The copy comes from a series the program itself numbers,
  never from a series for copies of hand-written documents. The card warns that a series with
  AT communication has to be communicated before the first document. Created this way in DEMOV10:
  NC/2026 and DV/2026.
- The reason of a credit note comes from the ERP's own list (001 Devolução dos Artigos, 002 Erro
  nas quantidades/preços, ...); the user's words ("veio partida") stay as its description.

### Changed

- Opening an ERP function is quicker: the list of the ERP's menu commands is read once per
  company instead of every minute, and the pointer's move to the menu is shorter. Measured on
  the golden set in DEMOV10: 2,6 s on average per opening, from 3,6 s; most of what is left is
  the ERP building the editor.
- Sales documents need one model round less. The company's active sales document types go with
  the first message of a conversation, so "Faz uma fatura ao SOFRIO de 2 do A0001" goes from
  the customer search straight to the card, without a lookup of the types first, and the
  series lookup only happens when you name a series. Measured on the 82 scenarios of the
  golden set in DEMOV10: 2,22 model requests per turn, down from 2,68; the types lookup went
  from 24 calls to none.
- The list of sales document types tells credit notes and returns apart from invoices and
  delivery notes, using the ERP's own marking, and says whether a type stays in the current
  account or is settled on the spot (a cash refund against a credit note). It used to call a
  credit note an invoice, and only the description told them apart.
- When the ERP refuses a document type, the alternatives offered are of the same kind, the
  same direction and settled the same way: a cash refund is not offered in place of a credit
  note, nor a debit note in place of an invoice.
- A document asked for in a series that has run out: the assistant says which series ended and
  when, and offers both ways out by name before touching anything. Example in DEMOV10: "Cria
  uma fatura na série 2023 para o cliente SOFRIO com 1 do artigo A0002" now gets "a série 2023
  terminou em 31/12/2023 … posso preparar a fatura na série C, válida hoje, ou prolongar a série
  2023". It used to offer only the extension, and once asked the ERP for it before the user
  chose.

### Fixed

- A write request ("Faz uma fatura ao SOFRIO de 2 do artigo A0001") shows the confirmation card
  right under the question. The customer, article and document lists the assistant looked up on
  the way (the customer's invoices, for a credit note) no longer appear above it and push the
  card out of view.
- The text after a table or card is folded to its first lines instead of hidden whole, so the
  main fact ("0031 lidera com 560 805,24 EUR") reads without opening it. Short text has no
  "Mostrar menos" button; after a save or a cancel the preview's text folds away completely.
- "Quantos documentos e qual o total faturado no ano passado?" could run the same query four
  times before answering. The same query asked again in one request is now refused with a note
  to use the rows already read, so the answer comes after one look.
- Answers no longer end with an empty box: some models add invisible citation marks, which are
  now removed before the answer is shown or saved.
- "Quem me deve mais dinheiro?" names the customer who really owes the most. It sometimes
  inverted the sign of customer balances, as is right only for suppliers, and named the one with
  the largest credit instead (in DEMOV10, a customer owing 8.586,89 EUR instead of the one owing
  636.984,11 EUR).
- Asking which ERP functions have a word ("Que funcionalidades do ERP têm a palavra
  processamento?") reached only the first 300 of about 1200 menu paths, so later areas such as
  Salários were never found. The list is now searched by word and returns every match.
- "Abre os parâmetros de vendas" opened the user's Preferências instead. The assistant now says
  that the company and module parameters are in the Primavera Administrador, a separate
  application, and opens nothing.
- A credit or return no longer stops to ask about the series. When the assistant
  took the invoice's own series ("C" from FA C/1, "2023" from FA 2023/2) and that series has
  closed, the card uses the credit-note series valid that day and says so in a warning. A series you name
  for a new invoice still gets the explanation and the choice.
- "Regista a nota de crédito do fornecedor F0001 número 78 …" was previewed as a supplier
  invoice (VFA). A supplier credit now takes the company's credit type (VNC).
- A credit or return request no longer opens the invoice in the ERP on the side: the assistant
  reads it itself and goes straight to the card.
- "Faz uma devolução de 1 A0001 da fatura FA 2023/2" and "Credita a fatura …" did not reach the
  document tools: the assistant opened the invoice and said it could not issue the credit note.
  They now get a card.
- A credit note by lines for an article with no price in the tables came out at 0,00. It now
  takes the price and discount of that article on the invoice it corrects, and refuses an
  article the invoice does not have or more than is left to credit.
- Cash sales, invoice-receipts and cash refunds (VD, FR, DV) were refused in the preview with
  "Os Tipos de Lançamento definidos nas séries não correspondem". They now reach the card.
- A return of an article whose record does not allow returns (GAR009 in DEMOV10) failed only when
  saving ("239001 - O Artigo GAR009 não permite devoluções"). The assistant now says so before
  the card.
- A credit note whose reason was free text failed when saving. The reason is now matched to the
  ERP's list, and an unknown one is answered with that list.
- A price the user already gave in the request is no longer asked again when the article has no
  price in the ERP.
- Pending items: an overdue credit note or advance was counted as overdue debt and lowered the
  overdue total. Credits are now left out of "vencido".
- With the chat detached, asking for a new invoice while a saved one was open in the sales
  editor ("Abre uma fatura nova para o cliente SOFRIO" after "Abre a fatura FA C/1") made the
  ERP show "Ocorreu um erro inesperado" when the assistant closed the old editor, and the
  request stopped there. The editor now closes cleanly and the new invoice opens.

## [2.25.0] - 2026-12-12

### Highlights

- "Abre uma fatura nova para o cliente SOFRIO" opens a new editor and fills it, even with a saved
  invoice still in the sales editor.
- "Põe agora 1 monitor" with two monitors in the company (B0001 and B0003) gets the question of
  which one, instead of the first one in the line.
- A document type named by its description ("uma Fatura", "V/ Fatura") is understood like its
  code.
- A request the assistant once did only halfway is no longer repeated halfway: it keeps the
  complete way instead.

### Fixed

- A request the assistant once did only halfway is no longer repeated halfway. It had kept
  "Abre uma fatura de compra nova (VFA)" as "open the editor and look at it", and the next time
  it opened the editor and stopped. Learned steps that end by only looking at a window are no
  longer kept, and when the assistant does more than the steps it had learned, it keeps the
  complete way instead.
- "Põe agora 1 monitor" in a document, with two monitors in the company (B0001 and B0003), now
  gets the question of which one. Before, the assistant could put the first one in the line
  without asking.
- A document type named by its description ("uma Fatura", "V/ Fatura") is now understood like
  its code. Before, the assistant could answer that the type could not be chosen, even with the
  editor already on that type.
- "Abre uma fatura nova para o cliente SOFRIO" with a saved invoice still in the sales editor now
  opens a new editor and fills it. Before, the assistant could stop and answer that a new editor
  was needed.

## [2.24.0] - 2026-12-12

### Highlights

- The assistant now chooses the document type in a new editor: "Abre uma fatura de compra nova
  (VFA) do fornecedor F0002" or "Abre uma encomenda de cliente nova (ECL) para a SOFRIO" starts
  the document with that type, its series and number, then fills the entity and the lines.
- Putting an article in a purchase or internal document ("Põe 3 do artigo A0002" in a VFA) no
  longer leaves the ERP stuck with the line half done.
- A request with several actions ("Abre a última fatura da SOFRIO e imprime-a") runs every one
  of them, in order.
- A misspelt customer ("Quanto vendi ao cliente SOFRO em 2024?") is found and used instead of
  an answer of "0 sales", and a data question gets its answer from the data even with an ERP
  window open.
- An article the document does not accept ("Põe 1 do CB-S300" in an invoice) is refused before
  anything is written, with the reason in plain words.

### Added

- The assistant now chooses the document type in a new editor: "Abre uma fatura de compra nova
  (VFA) do fornecedor F0002" or "Abre uma encomenda de cliente nova para a SOFRIO" starts the
  document with that type, its series and number, before the entity and the lines. Once the
  editor has an entity or lines it does not change the type, because the ERP would clear them;
  it says so instead.

### Changed

- A data question asked while an ERP window is open ("Quanto vendi à SOFRIO em 2024?" with an
  explorer in front) is now answered from the data, without filling or reading that window.
  The open window still counts when the request refers to it ("filtra isto", "atualiza").

- When the answer comes with a table ("Quais as compras de 2024 por fornecedor?"), the text
  now starts with the main fact, such as who leads and by how much, instead of only pointing at
  the table.
- When a misspelt name or code has one clearly closest match ("SOFRO" for SOFRIO, not SOFRIO2),
  the assistant uses it and says which one it used, instead of asking. With two equally close
  matches it still asks.
- The first print of a session is faster: the report engine starts in the background with the
  first message of a conversation, so the first PDF no longer pays for it.
- A request with several actions ("Abre a última fatura da SOFRIO e imprime-a") now runs every
  one of them, in order; before, the assistant could print the invoice without opening it.
- "Quais as compras de 2024 por fornecedor?" now gives the purchases as positive amounts, net
  of supplier credit notes, instead of the ERP's negative totals. "A que fornecedor devo mais?"
  counts every open item, opening balances included.
- Asked about a year with no documents ("Quanto vendi em 2017?"), the assistant now says
  straight away that there are no sales that year and names the latest year with data, instead
  of querying the database year by year. At the start of each conversation it reads which years
  have sales and purchase documents.
- When a database query names a column that does not exist, the assistant now gets that
  table's real columns with the error and fixes the query on the next try, instead of
  spending another query to find them.
- "Abre a última fatura da SOFRIO" now opens it in one step: the assistant finds the customer's
  latest document that is not cancelled and opens it, without listing the documents first.
- Putting an article in a document line that the ERP does not accept for that document type
  ("Põe 1 do CB-S300" in an invoice, where Produto Intermédio is not allowed) is now refused
  before anything is written, with the reason in plain words. Before, the ERP showed its own
  notice and the line stopped there.

### Fixed

- Putting an article in a purchase document or internal document ("Poe 3 do artigo A0002" in
  a VFA) no longer leaves the ERP stuck for seconds or minutes with the line half done. The
  editor's own refresh waited on the chat's surface; when a line is slow, the chat is now
  covered for that moment, as when a window opens, and the line finishes.

- "Abre uma entrada de stock nova" now opens the Documentos Internos editor. Before, the
  assistant opened the Monitor de Receções and could not write the line.

- "Abre uma fatura nova para a SOFRIO" with an editor still showing a saved invoice now opens a
  new editor. Before, the assistant could write the date and the customer over the saved
  invoice on screen (nothing was saved). Saved proposals, quotes and orders can still be changed;
  saved transport guides, invoices and credit notes are not changed by the assistant, the user
  does that in the ERP.
- A notice that only warns ("O preço de venda do artigo A0002 é inferior ao seu custo") no
  longer stops the line: the assistant closes it, keeps the article and the quantity, and tells
  the user what the ERP said. Only a notice that really refuses the value stops the line.

- "Abre a última fatura da SOFRIO e imprime-a" no longer ends with "abri a fatura" when only the
  PDF was made: an answer that says something was opened, when nothing was, goes back to the
  assistant once, and it does the opening.
- With an ERP window open, a question that window cannot answer ("Quais os 3 melhores clientes
  de 2024?" with the Explorador on one customer) is now worked out from the data, instead of
  the assistant asking whether it may do the calculation.
- A record still locked by an earlier ERP session of the same user on the same computer (an ERP
  closed by force with the record open) is now explained as such, instead of only naming who holds
  the lock.
- When the ERP refuses a value in a line or a field ("O artigo CB-S300 do tipo Produto Intermédio
  não é permitido no documento Fatura"), the assistant closes the ERP's notice and the card shows
  that sentence. Before, the notice stayed open and the card showed instructions meant for the
  assistant.
- An ERP session left open past midnight no longer loses its logs: at the turn of the day the
  log kept only 7 files and deleted the rest, including the day that had just ended. Logs now
  stay for 7 days, as the support bundle expects.
- Asked for the stock of an article code that does not exist ("Qual o stock do artigo A001?"),
  the assistant no longer answers "stock 0": it says the article does not exist, looks for
  similar codes or names, and checks the stock of the one it finds.
- Asked for an article's sale price without naming a customer ("Qual o preço de venda do A0002?"),
  the assistant now gives the article's list price (PVP1) instead of saying it has no price.
- Asked about sales to a customer with a misspelt code ("Quanto vendi ao cliente SOFRO em 2024?"),
  the assistant no longer answers "0 sales": the search tolerates a wrong last letter or two,
  finds the customer (SOFRIO) and answers for it, or shows the options when more than one fits.
- Opening a record, a document or an account statement in the ERP starts up to half a second
  sooner: the assistant no longer waits for the ERP's screen to answer before it starts.
- "Quais os 3 melhores clientes de 2024?" no longer lists the same customer twice when its
  documents were issued under different names; the top articles likewise count each article
  once, whatever description its lines carry.

## [2.23.0] - 2026-12-10

### Highlights

- While the assistant opens a window in the ERP (a Consulta de Pendentes, an extrato, a ficha,
  a document), the chat shows an animated card, "A abrir no ERP", and comes back when the
  window is ready. The Consulta de Pendentes no longer stays half built.
- "Abre a fatura FA A/99999" for a document that does not exist now gets "a fatura FA A/99999
  não existe nas vendas" instead of a blank invoice and a row of ERP errors.
- "Imprime a fatura FA A/1 em PDF" no longer hangs when the ERP has a window waiting for an
  answer: after 15 seconds without the ERP starting, the assistant says so and prints nothing.
- "Abre a ficha do cliente 0031 e muda o telefone…" opens client 0031, not a client named
  after the whole sentence.

### Added

- An animated card over the chat while the assistant opens an ERP window ("A abrir no ERP",
  with what it is opening, then "Janela aberta no ERP"). It appears only when the open takes
  more than a moment, keeps one card for two opens in a row ("Abre a ficha da SOFRIO e depois
  o extrato dela"), and after 6 s a click on it brings the conversation back.

### Fixed

- A second Consulta de Pendentes or extrato in the same session could stay half built until
  the chat was closed. In the ERP, four fresh pendentes explorations in one session opened in
  1 to 4 s, with the chat docked and in its own window.
- A ficha followed by its extrato in one request no longer fails with "Já está uma janela do
  ERP a abrir": the second open waits for the first.
- Opening a document makes the document panel of another extension take the panel tab; the
  assistant's panel now comes back to the front by itself when the document is open.
- "Abre a fatura ..." for a number that does not exist says so and opens nothing.
- The follow-up suggestions no longer flash as raw text (`["Mostra os pendentes…"]`) while an
  answer is still arriving; they appear only as buttons.
- Printing a document to PDF while the ERP has a window waiting for an answer no longer leaves
  the turn hanging: if the ERP does not start the reads within 15 seconds, the assistant says
  the ERP did not answer and prints nothing, rather than a PDF without the document's
  certification and QR code. Once the ERP starts them, a slow read is waited for, not cut off. "Parar resposta" (Esc) stops it at once.
  Two documents printed at the same time no longer wait for each other while the company
  details are read.
- "Abre a ficha do cliente 0031 e muda o telefone para 912345678" no longer opens a client
  called "0031 e muda o telefone…". A request learned as "Abre a ficha do cliente …" matched
  the longer one and was replayed with the rest of the sentence as the code, so the second
  half was dropped. A learned request is now replayed only when each value is one word; the
  rest goes to the model.
- A slow SQL Server no longer turns off sharing what the assistant learned about ERP windows
  for the rest of the session, and no longer writes "Operação cancelada pelo utilizador" to the
  log as an error. The next exchange tries again.
- With the ERP open twice on the same PC (two companies, or Evolution and Executive), each one
  now writes its own log file (`AITOOL_<date>_<process>.log`). Before, both wrote to the same file
  and lines could be lost. Log files older than 7 days are removed when the
  ERP starts.
- The confirm button on a write card now authorises exactly the values the card shows,
  even when a value contains quotes or line breaks. Before, a value written in a particular way
  could match a different set of values.

## [2.22.2] - 2026-10-21

### Highlights

- A request typed while the assistant answers waits above the message box, "Em fila: segue
  quando a resposta acabar", and goes by itself when the answer ends; "Não enviar" drops it.
- After "Não gravar", the text written for the preview folds away under the cancelled card.
- The roadmap now covers what comes next for the back office: purchases checked against
  e-Fatura, MB WAY and Multibanco collections settled as receipts, Word, Excel and PowerPoint
  reports from live ERP data, and a SAF-T check before it is sent.

### Changed

- A request sent while the assistant is still answering now shows above the message box as
  "Em fila: segue quando a resposta acabar", with "Não enviar" to drop it; clearing the box
  drops it too. Before, only a short notice said it was waiting.
- After "Não gravar", the answer's text written for the preview ("só será criada quando
  carregar no botão…") folds away under the cancelled card, as it already did after a save.
- The roadmap adds what comes after reading supplier invoices: purchases checked against
  e-Fatura, MB WAY and Multibanco collections that come back as receipts, Word, Excel and
  PowerPoint reports from live ERP data, a SAF-T check before it is sent, and, under study,
  bank reconciliation, Microsoft 365 and Google Workspace, online shops, CTT labels and a
  browser that works in your own session. It also says what will not change: nothing fiscal
  or financial is submitted for you, and AT, Segurança Social and bank passwords are never
  stored.

## [2.22.1] - 2026-10-21

### Highlights

- Every request published in the README and the user guide was run against a real PRIMAVERA
  ERP, and what did not work on the first message now does: the settlement editor's
  "distribui", dictated variant grids, date ranges, clearing a field; and closing all windows
  while a report is still opening no longer breaks it.
- "Põe 2 do processador Intel", "armazém 2": articles are found by name and warehouses by the
  company's own codes; when more than one fits, the assistant asks instead of writing.
- You can keep typing while the assistant answers, and saving from a card shows its progress
  on the card itself.
- The confirmation card lists the lines the ERP adds by itself (associated articles), and
  stopping an answer or an empty result no longer looks like an error.
- A public roadmap: what comes next, in English and Portuguese.

### Changed

- "Põe 2 do processador Intel" in an editor line: a name in the Artigo column is looked up; one
  article by that name goes on the line and the assistant says which, several come back as a
  list to choose from, and none is refused as before.
- The message box stays writable while the assistant answers, so the next request can be
  drafted; pressing Enter queues it and it is sent once the answer ends (Esc stops the answer).
- The ribbon button and the record toolbars say "Assistente de IA" instead of "Assistente AI".
- The confirmation card says what its button does: "o ERP grava" on a save, "o assistente
  carrega nesse botão no ERP" on a click card. Click cards that did not run say "Não
  executado", and a cancelled one "Cancelado. Nada foi feito no ERP.".
- The welcome cards that start a request ("Faz um recibo ao cliente…", "Cria um orçamento…") leave the
  request in the message box for you to complete, and say so.
- Error notices stay on screen for at least 10 seconds; the notice that the chat moved to its
  own window explains why and that it comes back; "no provider" offers "Abrir definições".
- Empty results read "Nenhum registo encontrado."; a step the assistant corrected shows as
  "corrigido", and a step it asked twice as "Passo duplicado, não executado".
- Saving from a card no longer covers the whole panel with a "Gravado no ERP" overlay: the
  card shows the progress and the outcome. Once saved, the text written for the preview
  ("ainda não foi gravada…") folds away as "texto de antes da gravação".
- While a step runs, the status line says "A trabalhar no ERP" instead of repeating the step
  already named in the steps bar; the session cost in the tooltip uses the same format as the
  counter; notices appear below the header instead of over the model and dock buttons; the
  detached window is titled like the panel, "AITOOL - Assistente de IA", with the company and
  the user.

### Fixed

- "Fecha as janelas todas" while the ERP was still building a report window failed the whole
  request and made the ERP show its "Ocorreu um erro inesperado" dialog; closing the Consulta
  that asked for the report also broke the report ("Erro ao abrir o mapa"). Now nothing is
  closed while a window is still being built, and the assistant says to ask again.
- Document and sales queries up to a date left out that day's documents when they carried a
  time (today's FP A/5 was missing from "os orçamentos dos últimos 3 meses"); the end day is now
  whole. The document list also showed an empty Data column.
- "Completa a ficha do cliente 0031 a partir do NIF dele" passed the code as the NIF and came
  back "tem de ter 9 dígitos"; the tool now says it is a record code and where its NIF is.
- An empty sales period ("o total faturado no ano passado") came back as "não consigo apurar";
  it is now 0 documents and 0, with the dates the invoicing covers.
- "Deixa o nome do cliente em branco", "limpa o telefone": requests to clear a field reached the
  record window, and the record update tool dropped an empty value before the ERP saw it. The
  tool now takes the fields to clear by name, and its preview shows what the ERP says.
- A window opened from a request the assistant had learned lost its "aprendido" card when the
  window was already opened ahead of the model's own call.
- After "Não era isto", the rejected window could still be opened when the model sent its full
  path on the next call; the tool now refuses it for a few minutes and asks for another.
- An empty query beside one with rows (FP found, CBA and ORC empty) left "Sem documentos para
  apresentar" next to the table that answered.
- "Faz uma fatura à SOFRIO com 1 G0001": the card listed only G0001 while its totals counted
  the H0001 line the ERP adds; the card now names every line the ERP added.
- Stopping an answer showed a red error card; it is now a neutral note.
- After "Não era isto" the assistant could still offer the rejected window again ("Queres que
  o abra?").
- /receitas showed "0001-01-01" as the last use of a recipe learned in the same session.
- "Põe 500 em valor a liquidar e distribui": clicking the Distribuição Automática tab of the
  settlement editor asked for a confirmation card, as if it saved.
- "Põe 2 do I0001 com DDR2-1024 e MT2200 e 1 com DDR2-512 e MT2500" into a variant grid that
  was already open filled it and stopped; the grid is now confirmed in the same step.
- "Armazém 2" sent to a document header came back "campo não encontrado"; the assistant now
  says the warehouse is a column of each line and how to set it. The user guide's example
  changed with it. Written into a line as the code 2, it raised the ERP's "O armazém 2 não
  existe" and left the cell blank: a value that is not a warehouse code is now resolved
  against the company's warehouses first (2 → A2, said in the answer) or asked about.
- Changing an existing line by its number when the ERP re-checked the price and raised "O
  preço de venda … é inferior ao seu custo" was reported as failed, and the model repeated
  it; the line is now read again after the notice closes.
- The cards for a new customer and a new article showed bare codes ("Condição de pagamento 1",
  "Tipo de artigo 3"); they now carry the description. Previews in the audit trail read
  "Pré-visualizou: documento …" instead of "Pré-visualizou: Criou documento …".
- A recipe learned while an editor was already open (it only filled the window) was offered the
  next time with no editor open and failed; recipes that work on a window now have to open it
  themselves, and stored ones that do not are no longer offered.
- With that ERP error dialog up, the chat could not move to its own window ("não arrancou em 5
  s") and stayed in the blocked panel; the window is now prepared when the panel loads.
- In the settlement editor, "põe 500 em valor a liquidar e distribui" stopped after Atualizar:
  the empty "Form1" the ERP shows while it loads the pending items was taken for a dialog. The
  tool now waits for it to close and never treats a window with nothing to click as a dialog.
- "Procura o cliente Google" turned on web search because of the word Google; only searching
  on Google ("no Google", "pelo Google") does now.

## [2.22.0] - 2026-10-21

### Highlights

- "Faz uma proposta ao SOFRIO…", "Prepara um orçamento…", "Quais os pendentes da SOFRIO?": the
  requests in the user guide reach the document and pending-items tools instead of SQL.
- "Põe 1 A0007 branco", "põe o cliente jmf": the variant named by its value and a customer typed
  without its dots are found without asking back.
- A clearer save card: a larger Gravar that stands apart from "Não gravar", and the card is the
  only confirmation the assistant asks for.
- The steps say what happened in plain words: a refusal, or a step the assistant corrected in
  the next call, no longer shows as a failure.
- An article code the company does not have, and an article with serial numbers in an invoice,
  are stopped before the ERP's error dialogs, with what to do instead.

### Changed

- The first request of a conversation is up to about 1,000 tokens lighter: the rules for receipts, purchases, documents,
  records, articles, series and printing now travel with their own tools instead of in every
  request, and the window tool's description lost its list of actions.
- "Põe 1 A0007 branco", "o I0001 com DDR2-1024 e MT2200": when the dimension values in the
  request name exactly one variant, the line is written through the variant grid without
  asking which one.
- "jmf" finds the customer J.M.F.: customer, supplier and other-party codes and names are also
  compared without dots, spaces and hyphens, in the entity search and in set_entity.
- After the user saves from a card, the one-sentence summary reuses the conversation's tools
  instead of pulling new ones from the words of the saved document (a cache miss each time).
- The welcome screen of the chat offers "Recibos e aprovações" (it starts the request in the
  box, ready for the customer's name and the amount, without sending it), and "Preencher
  janelas" names what it covers: lines, variants and formulas.
- The save card: the Gravar button is larger, and gold in the dark theme so it no longer looks
  like "Não gravar"; while the ERP saves, the card says "A gravar" instead of "Aguarda o seu
  clique"; once saved it shows the number the ERP gave the document ("Documento FA C/12 criado
  no ERP") and drops the "Ao carregar em Gravar…" notice.
- The steps line names what happened in words a user reads: a step the assistant corrected in
  the next call counts as "1 repetido" and a deliberate refusal that wrote nothing as "1
  recusado", both grey; "falhou" in red is left for real failures. An opened step shows the
  first sentence of what the tool reported; tool names, arguments, raw results and the
  instructions meant for the model stay in the technical mode.
- The text after a card is open when it is short or follows a save card, so a caveat such as
  "o campo vendedor não existe" is not hidden behind "Mostrar texto da resposta".
- Narrow panel: table names and descriptions wrap so the amounts stay in view; the error card's
  buttons wrap instead of being cut, and a key or model error offers "Abrir definições" first;
  the welcome screen opens at the greeting, not at the last cards; the reasoning chip says "Sem
  raciocínio" instead of a lone "Desligado".
- Keyboard and focus: the closed conversation list is out of the Tab order, a finished answer
  is read once (it was read by the message log and again by the announcement), and after an
  answer that left a save card the focus goes to the card; typing moves on to the message box.
- Asking to dock the chat while an ERP dialog is open keeps it in its own window, with a note,
  and it docks by itself when the dialog closes; before, it went back into the blocked panel.
- Settings in plain words: "Decisões rápidas" (was "Jev"), "Tamanho máximo da resposta",
  "Resposta em tempo real", "Mostrar as instruções do assistente", and each tool listed by what
  it does, with its internal name beside it.
- Adding an article that has an associated article (G0001 brings H0001) to an editor line: the
  assistant is told the ERP adds that line by itself, so it reports it instead of correcting it.
- Recipes learned by another version of the assistant are no longer replayed without the
  model: a 2.21 recipe kept answering "Quais os pendentes da SOFRIO?" with account totals after
  the pending-items list became available. Relearned with the same steps, a recipe keeps its uses.

### Fixed

- Asked for the document type the editor already shows ("FA" in an FA editor), the window tool
  refused and the turn stopped before the customer; it now reports there is nothing to change.
- A dimension parent sent to a line that already held it (left by a cancelled grid) waited 8 s
  for a grid the ERP never opens; it now goes to a new line.
- Learned requests replayed article and customer codes in lowercase and without their dots
  ("a0002"); they keep what the user typed.
- "Muda o tipo de documento para FA" opened the list of the Documento field, which is the
  document types maintenance and chooses nothing, and the window was left open; the assistant
  now says which type the editor is in and leaves the choice to the user.
- A line code the company does not have ("A0002 a 250" in the Artigo cell) raised the ERP's
  "O Artigo não existe!" notice; the line tool now checks the code first, as the field tool
  already did.
- "Põe o cliente jmf" wrote J.M.F. but reported it could not confirm it: the customer name
  beside the code had not refreshed yet. The name is read again before deciding.
- "Faz uma proposta ao SOFRIO…", "Prepara um orçamento…", "Faz uma nota de crédito…" and "Faz
  uma guia…" did not reach the document tool, and "Quais os pendentes da SOFRIO?" never got the
  pending-items tool: the model answered from SQL or drove the Consulta de Pendentes screen. The
  user guide's own requests now get the right tool, and pending items are always available.
- After opening a screen by name the assistant often said "a janela já estava aberta": it had
  opened it a moment before. It now says it opened it.
- A failed line or field write was recorded as "A ferramenta devolveu success=false" in the
  log, the audit and the step list; the ERP's reason or the failing column is shown instead.
- The instructions the model reads still said the chat takes no clicks while an ERP dialog is
  open, and asked the user to answer it in the ERP; they now follow the 2.21 rules (the answer
  goes through the card when the chat is in its own window). The receipt tool described credit
  notes as settled first, the opposite of what it does; the pending-items tool said empty dates
  meant no date filter (it is the last 24 months).
- The model could ask "confirmas?" in text before showing the save card; the card is now the
  only confirmation it asks for.
- In the narrow panel the field card squeezed a field name to one letter per line when the
  "sugestão rápida" chip and its buttons were beside it.
- With the chat docked, the window automation's accessibility walk also walked the chat page
  itself and spent its time budget there.
- The pending-items table was titled "Pendentes de C: SOFRIO" (the internal kind letter) and
  showed the series 2019 as "2019,00"; it now reads "Pendentes de cliente SOFRIO" and "2019".
- After the user cancels a variant grid, the ERP leaves the parent's line at quantity 0; the
  window tool now marks a parent line with no variants under it, and the assistant tells the
  user to remove it with a right click on that line, "Remove Linha".
- "Faz uma fatura à SOFRIO com 1 A0004": an article with serial numbers in a document that
  moves stock passed the preview and failed on Gravar behind the ERP's own error dialog ("A
  quantidade de números de série preenchidos [0] … é diferente da quantidade movimentada [1]").
  It is now refused before the card, with the way to do it in the editor, where the ERP asks
  for the numbers; quotations and orders, which move no stock, still go through.
- A save the ERP refused showed only "A gravação falhou" on the card; the ERP's reason follows.
- "Abre uma fatura" could open an existing invoice instead of a new one in the editor.

## [2.21.0] - 2026-10-20

### Highlights

- The chat keeps working while an ERP window blocks the rest: it moves to a window of its own
  and comes back when that window closes.
- "Põe 2 do I0001 com DDR2-1024 e MT2200": the assistant fills the ERP's variant grid and the
  ERP adds the lines, as if you had picked them.
- "Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento": the measures go into the ERP's
  "Fórmula" dialog and the line carries the quantity the ERP computes.
- A line written by the assistant opens the ERP's dialogs at once instead of after 5 seconds.

### Added

- The chat moves to a window of its own when an ERP modal opens (the variant grid of an article
  with dimensions, "Fórmula", "Números de Série", an error) and goes back to the panel when it
  closes. The modal disabled the docked panel with the rest of the ERP, so nobody could answer
  in the chat or read it. The window takes the panel's place on screen, stays behind the
  dialog and does not take the keyboard from it. Settings → Avançado → Comportamento →
  "Destacar o chat nas janelas modais do ERP" turns it off. The manual pop-out uses the same
  window and keeps working during modals.
- Quantities per variant in `set_grid_row` (`{"coluna":"I0001.DDR2-1024.MT2200","valor":"2"}`
  next to the parent article): the tool writes the parent, fills the ERP's variant grid and
  confirms it, so the document gets one aggregator line and one line per variant, the ERP's
  own structure. With the grid already open (typed by hand), the same call fills it and leaves
  Confirmar to the assistant or the user. `{"coluna":"Grelha","valor":"abrir"}` opens it for the
  user to fill by hand.
- A formula article (m², `A*B`) with its measures in the same `set_grid_row` (Largura,
  Comprimento, and Qtd. for several pieces) is written into the line, the ERP's "Fórmula"
  dialog is filled and confirmed, and the line carries the quantity the ERP computes (2 pieces
  of 1,5 × 2 gave 6,00). Without the measures it is still refused with the ones it needs.
- While an ERP dialog is open, the context sent with each message names it, so the assistant
  reads the dialog before answering instead of describing the editor behind it.
- Inside the ERP's line dialogs (variant grid, "Fórmula", "Números de Série") Confirmar and OK
  are clicked; with the chat in its own window, any other affirmative answer to a dialog goes
  through the confirmation card instead of being left to the user in the ERP.

### Fixed

- A variant code written into an editor line with a quantity (`I0001.DDR2-1024.MT2200`, 2) put
  the quantity on the aggregator line the ERP inserts above it, and the variant kept 1. With
  only a quantity it now goes through the ERP's variant grid; with other columns (price,
  discount) they are written on the variant's own line.
- Asked to fill the variant grid, the model wrote into its unnamed columns by letter and picked
  the wrong one (MT3000 for MT2800). `set_grid_cell` refuses that grid and points to the variant
  codes, and `list_grid` on it says how the grid is laid out.
- A one-button notice in the middle of a line ("preço abaixo do custo") made the line read as not
  filled while the ERP had written it; the line is read again after the notice and the answer
  says what it holds.
- A dimension parent written over a line that already held it (left by a cancelled grid) opened
  nothing and failed after 8 s; it now starts a new line.
- The chat no longer leaves the panel and comes back for the sub-second dialogs the assistant
  raises and answers itself.
- With the chat docked and focused, an ERP dialog raised by the assistant's write took 4.6 to
  5 s to appear (0.15 s with the chat floating): the ERP's activation waited on the chat's
  browser process. The keyboard focus now moves into the ERP window before every write, click
  and close, as the drill-downs already did.

## [2.20.0] - 2026-10-20

### Added

- OpenAI Responses API for reasoning models with ERP tools. On OpenAI direct, gpt-6.1-sol and
  gpt-6-astra failed every chat turn ("reasoning_effort does not support 'none'"), and every
  other reasoning model from gpt-5.4 on answered ERP requests
  with reasoning switched off whatever the effort chip said: Chat Completions takes function
  tools only with reasoning off. A reasoning model with tools now runs on OpenAI's Responses
  API, with the effort the user picked (`max` where the model has it), the reasoning summary
  streamed into the thinking block and the encrypted reasoning carried between tool rounds.
  OpenRouter is unchanged, and models it reports as always reasoning ("Reasoning is
  mandatory") fall back from Off to the lowest effort instead of failing.
- `set_grid_row` changes an existing line with a `{"coluna":"Linha","valor":"2"}` entry; before,
  the value went to whichever line was selected.
- Articles are read before they go into a line. An article with dimensions written into an editor line opened the ERP's modal variant grid,
  which also locked the chat; a parent article is now kept out of the line (and out of
  `create_sales_document` / `create_purchase_document`) with its variants listed, so the
  assistant writes the variant or asks which one. A variant written in the editor, which the
  ERP shows under an aggregator line with the parent's code, is no longer reported as refused.
- An article whose quantity comes from a formula (m², m³) opened the modal "Fórmula" in the
  editor; the tool now says which measures the formula takes and points to the document tools
  with the quantity already computed. An article with serial numbers carries a note that the
  ERP asks for them in its own window.

### Fixed

- With the effort at Profundo or Máximo, a model that reasons in silence for more than 30 s
  before its first token is no longer cut and sent again; the first-token wait is 90 s there.
- A request the model refused twice in contradictory ways (no "none", and "none" required
  next to tools) looped once more before failing; the second refusal now fails at once.
- The effort ceilings and "off" values for OpenAI models without a published effort list are
  the measured ones: `minimal` only on gpt-5, `none` from gpt-5.1, `xhigh` from gpt-5.2.
- The session panel priced gpt-6 models at zero and assumed a 128k context; the GPT-6 and
  GPT-5.4 to 5.6 families have their context and list prices, gpt-5.6-sol its current price,
  and cached input is priced at the cached rate (an ERP turn's cost came out about eight times
  too high on OpenAI direct). "gpt-5-mini-…" dated ids no longer match the gpt-5 row.
- A turn whose last round ended with no text after the tools had run (gpt-6-luna, an order
  already filled in the editor) showed an "empty answer" error; the model is asked once more
  for the answer.
- OpenRouter's "can only afford N tokens" (HTTP 402) read as a rejected request in English; it
  is now the balance message, in Portuguese.
- A write tool the ERP refused left only "erro" in a customer log; it is now a warning, so the
  log carries the flight recorder with the ERP's reason.
- After a confirmed click in an ERP window, a one-button notice was closed and reported as
  "nothing was saved", even when the notice said the document was saved; it now stays on
  screen and the card says the ERP is waiting for an answer.
- A native message box whose buttons could not be read let non-committing captions through
  the modal gate; only the settlement editor's managed loading form is exempt.
- Approving invoices that were already approved suggested approving them again; the hint now
  points to the payment. The audit trail recorded approvals as receipts.
- `AI/Tools/README.md` counted 24 tools and five that change state (29 and nine).
- A code the company does not have, typed into the Entidade or Artigo field of an editor,
  made the ERP answer "O Cliente 'JMF' não existe." once the field was validated, after the
  tool had already reported it filled: the notice froze the chat and the model said the field
  was set. The code is now checked against the tables first and nothing is typed. A
  one-button notice a write still raises is closed by the tool and its text returned.
- Documents saved through the BSO (sales and purchases) carried no user; the user whose card
  click saved them is now on the record, as in the editor.
- Asked to set "Documento" in an editor, the tool wrote the type into the series combo beside
  it; the document type is now reported as chosen from its list, and `set_entity` returns the
  type the editor is on, so an order is no longer filled into an invoice.
- A series that refuses new documents because older ones carry no signature (imported or demo
  data) is explained with how many and from when, and the way out is another series, an
  expired one extended, or a new one; the assistant had been sending the user to sign them.

## [2.19.0] - 2026-10-18

### Added

- `create_settlement` `kind=aprovacao`: approves supplier invoices for payment (the ERP's
  `APR` document, which moves the pending items from "Aguarda Aprovação" to "Aprovada" and
  pays nothing) from the confirmation card. A payment asked for an invoice still waiting
  approval explains the state and proposes the approval first. A payment or approval named
  by the customer file of a company that is also a supplier ("paga à Sofrio") uses the
  supplier linked in the file or the one with the same tax id, and says so.

### Fixed

- `get_pending_items` answered "no pending items" for a supplier code the chat had never
  loaded (the entity type defaulted to customer); the type now comes from the ERP when the
  cache does not know the code.
- In the settlement editor, `Distribuir` only spreads the amount over the pending grid and
  no longer goes through the confirmation card; the one-button notice the ERP shows after a
  click the user asked for is closed by the tool and its text reported, instead of leaving
  the chat blocked behind the modal. A helper form the editor keeps modal while its grid
  loads no longer blocks a click on a tab.
- A learned skill was applied to a request of another window because both named a
  customer; the prompt now limits a skill to the shape its description gives and carries on
  with the rest of the request.
- SECURITY.md listed the supported versions one release behind.

### Changed

- ROADMAP: the purchase invoice intake is laid out in steps (foundations, rules and
  queue, automatic requests, channels and learning), each proven against the live ERP.

## [2.18.0] - 2026-10-18

### Fixed

- `analyze_sales` summed the line value before discounts (`TotalIliquido`) and called it
  the sales total; on DEMOV10 that was 685 281 EUR against 652 132 EUR actually invoiced
  without VAT. It now sums `PrecoLiquido` (after line and customer discounts, the same as
  the header's `TotalMerc - TotalDesc`), the margin uses the same value, and the result
  tells the model the figures are final, so it stops redoing them in SQL.
- A name that matches several customers and none exactly made the model pick one; it now
  shows the candidates and asks.
- A model that answered an ERP request in text (the tool call written out, "I used
  analyze_sales" with nothing run, a chart of invented clients) is asked once more with a
  tool call required; if it still makes none, the answer says it did not come from the ERP.
- A question about company data sent to a model without tool support is answered by the
  addon, saying so, instead of letting the model invent figures.
- Closing a record with changes reported "still open" for a window that closed a second
  later; the close now waits for the window, a prompt from the ERP or 12 seconds.
- An explorer filter took the entity type from the model instead of the window: a sales
  recipe applied to the purchases explorer looked for a client "F0003". The row's own
  caption (Cliente(s), Fornecedor(es), Artigo(s)) decides, and articles are supported.
- "Abre a consulta de pendentes do cliente X" opened the empty query and stopped; it opens
  the query already filtered for that entity.
- The model no longer names internal tools to the user or in the follow-up suggestions.
- The Total column of a document's lines (document card and data-sheet PDF) showed the value
  before the line's discount next to that discount; it now carries discounts 1 to 3 of the
  line, as a printed invoice does. The customer discount stays in the header totals.
- Opening a client, supplier or article whose code does not exist said "opened": the ERP
  drill-down reports success and leaves the previous record on screen. The code is now
  checked first, and the answer is that it does not exist, with the closest matches.
- A button that is not in the window ("Exportar para Marte") got a write-confirmation card,
  because the second opinion on clicks ran before anyone checked the button existed. The
  answer is now "it does not exist" with the buttons that do, in under a quarter of a second.
- A write into the code field of a record window (the "Cliente" of the Cliente window)
  switched or started a record. It is refused, and `open_record` is the way to another one.
- Low-cost models failed two or three times per form fill on the shape of the values; the
  values are read as a list, a map of label to value, wrapped in an object or encoded twice,
  with English or Portuguese keys.
- A model that thought and then stopped without answering or calling a tool showed "resposta
  vazia" at once; it is asked once more, and if it stops again the message says what to do.
- The pasted e-mail address in a message opened the mention picker; only an @ that starts a
  word does.
- The token counter left out the tool definitions that go with every request.
- A window named by description ("ficha de cliente SOFRIO" for the Cliente window) was not
  found and the call was refused; a window caption inside the description, or the only
  window open, is the one meant.
- A request for a chart answered with a table only gets the chart asked for once more.
- A chart the model drew after a result card was folded away with the rest of the text under
  "Ver resposta do assistente"; the text stays open when it carries a chart.
- A diagram that does not parse shows as its source instead of mermaid's error graphic.
- The text the model writes between tool rounds no longer runs into the next round on the
  same line.

### Added

- `create_settlement` makes customer receipts, supplier payments and encontros de contas
  in the current-accounts engine, without the editor. It reads the pending documents the
  settlement type may take, nets credit notes, settles the oldest first up to an amount
  (the last one in part), and is saved only from the card, which lists every document and
  amount. An encontro de contas takes the supplier associated to the customer, or the one
  with the same tax id. A document pending in a state the type does not settle (a supplier
  invoice waiting for payment approval) is explained with the ERP's own state name and the
  document that changes it.
- The sales and purchase cards show discounts and withholding tax, so the lines add up to
  the total, and the payment terms by name.
- `create_purchase_document` creates a purchase document (supplier invoice, order, receipt)
  in the purchases engine without opening the editor: the ERP validates it on the preview,
  the card shows the real totals, and it is saved only from the card. With no type given it
  uses the company's most-used supplier invoice type and says so; with no series, the
  type's default series for today.
- The purchase and internal-documents editors fill a line through their own events, as the
  sales editor does: the article goes into the grid and quantity, price, discount,
  description and warehouse go into the document line when the ERP identifies it. The
  article cell is written the way those editors take a value written in code (their own
  `Linhas_EditMode`, read from the decompiled editors), without the cell editor.
- A code field named by what it means ("Fatura a 45 dias", "Armazém 2", "Euro") takes the
  code the company's tables have for those words: payment terms, warehouses, currencies,
  sellers, zones, units, families and countries. Several matches go back to the user.
- `analyze_sales` filters by article (`article_code`), so "how much did we sell of A0001 and
  to whom" is answered with data; the sales explorer has no article restriction.
- `erp_steps` runs a whole sequence of ERP tool calls in one request: the model sends the
  plan once (open the explorer, filter, refresh, read the grid) and the addon runs it in
  order, waits for each window to be ready, and stops at the first step that fails or needs
  the user's confirmation. Each step still shows as its own pill and card. The recipes in
  the system prompt use it, so a four-step task costs one round trip to the model instead of
  four.
- In the sales editor, a document line is written through the editor's own
  `ArtigoIdentificado` event: the automation types the article into the grid and the
  editor fills quantity, price, discount, description and warehouse into the line on the
  spot, as the Primavera extensibility manual does. One grid commit per line instead of one
  per column.
- The assistant learns recipes: a request that ran tools and ended clean is stored in
  `AI_Recipes` with the values that came from the request replaced by placeholders. The
  next matching request gets the stored steps as a hint, and after three clean uses the
  steps run before the model is even asked, so the answer round trip is the only one left.
  Recipes are shared by the company and readable in SQL.
- Windows the request names outright ("abre o explorador de vendas…") start opening while
  the model is still planning; the model's own open call finds the window ready.
- A recipe keeps "today" for a date the model filled in, and keeps the name for a client
  code the model looked up from that name (set_entity resolves it again, and asks when it
  is ambiguous). Values are replaced inside the batches of fields and grid columns too, and
  a recipe where any value of the request would not reach its steps is not kept.
- `/receitas` lists the learned recipes; `/receitas skill N nome` turns one into a skill in
  the user's folder (the request as trigger, the steps as one `erp_steps` call) and
  `/receitas apagar N` forgets it.
- A skill whose trigger words are in the request goes along with the first model request,
  so the `use_skill` round trip is gone for the requests it was written for.

### Changed

- A conversation past 80 % of the model's context is summarised before the next request,
  instead of losing its oldest messages to the context optimizer without a trace.
- A step still running after 20 seconds says that the ERP is taking longer than usual.
- Grid cells are written straight into the cell and committed by leaving it, instead of
  through the cell editor, which cost the ERP about 3 seconds per cell: an Explorador filter
  went from 3.5 s to under 0.1 s. Each cell is checked (the value read back; for the article
  of a new line, the line filling in), and a cell that refuses goes through the editor from
  then on.
- A notice the ERP opens during a write (a client with advance payments, the dimensions
  of an article) is reported within about 2 seconds instead of after 15.
- A recipe offered as a hint goes to the model as a short reference that erp_steps resolves,
  instead of a JSON batch to copy (a small model truncated one), and counts as a use only
  when the model followed it.
- The fill cards show the value written next to each field and column.
- The confirmation card for a click names the window it lands on instead of "Janela ativa".
- Sales analyses (top customers, top articles, by period, by family) show as a live table
  under the answer, as query results do; the model had been pointing at a table nobody
  could see.
- A window's field list fits what the model can read: one short line per field, editable
  first. The settlement editor listed 150 fields in 19 842 characters, more than a tool result
  carries, and the assistant could not say what was on screen.
- "Editor de liquidações", "recibos" and similar open the settlement editor (Pagamentos e
  Recebimentos, Operações) instead of the settlement or pending queries.
- The audit trail names the type and series the ERP got when the tool chose them, and says
  documento de compra, recibo, pagamento or encontro de contas instead of documento.
- A field asked for as "Label (Tab)", the way the field list shows it, is found by its label;
  a caption that appears twice in view takes the visible one highest on screen instead of
  asking which.
- Requests to OpenRouter go to the model's lowest-latency provider instead of the cheapest
  one: at night a provider took 25 s for a 27-token answer and missed the prompt cache on
  every call.
- `analyze_sales` returns the dates the company's invoicing covers when a period has few
  rows, so the model says so instead of running three more queries to find out.
- Setting a client in a document reads the window once afterwards instead of twice (about
  1 s less per document).
- The direct write of a new line's article is kept to the sales editor, where it is proven;
  other editors use the cell editor.
- The assistant says when it learns a request and when it starts doing it in one go, and
  the step of a learned request reads "A repetir o que aprendi".
- A model that thinks and stops without an answer is asked again with reasoning off
  (OpenAI-compatible providers; Anthropic refuses a change of effort mid-turn).
- A function whose window is already open is brought to the front instead of being opened
  a second time.
- The model may now issue several tool calls in one reply; the addon still runs them in
  order.
- Buttons that only read (Atualizar, Pesquisar, Filtrar, Fechar…) no longer go to the
  second opinion on clicks, so a refresh in a batch never ends in a confirmation card.
- Native web search (OpenRouter's `:online`) goes only with messages that ask for something
  from the web. On most providers it was billed on every request, about 0.007 USD each, and
  pasted pages from other software vendors into ERP questions.
- Tools that create, change, mail, print, search the web or manage series are sent once the
  conversation asks for them; reading and window automation always go. With the shorter
  tool list in the system prompt, a request went from about 22 thousand input tokens to
  about 12 thousand, and the provider's prompt cache now holds across the conversation.
- The usage line in the log shows the cached prompt tokens.
- The model in the chat header carries "sem ferramentas" or "contexto curto" when that
  applies, and a question about the ERP sent to a model without tools gets a note in the
  chat that the answer does not come from the company data.
- A form fill that the model completes with a second write updates the card already on
  screen instead of leaving a field marked as missing.
- "Not found" answers show as completed steps, not as failures.
- The shipped automation knowledge knows "telemóvel", "preço", "preço unitário",
  "desconto" and "quantidade" in the sales editor and the client record.

## [2.17.6] - 2026-10-15

### Added

- A model that cannot take function tools no longer breaks the conversation. The provider's
  catalogue (OpenRouter's `supported_parameters`), the preset and what the model refused
  earlier decide, before the request, whether the ERP tools go: when they cannot, the
  assistant answers in text with the instructions written for that case, says so once in a
  warning ("Sem automação do ERP com este modelo…"), and never pretends to have opened or
  read anything. A 400 or 404 that says the model has no tool support is learned on the
  spot and the request is sent again without them. The model switcher marks such models
  with "sem ferramentas", and models with less than 48 k of context with "contexto curto",
  and says what each means when one is picked.

## [2.17.5] - 2026-10-15

### Fixed

- The chat did not stay at the end: one scroll request ran once, and the content kept
  changing height after it (the shipped fonts swapping in, code being highlighted, steps
  folding), so a reopened conversation and the end of an answer could sit thousands of
  pixels above the bottom. The end is now kept in view through every change in the chat's
  content while the reader is there; a reader who scrolled up is left where they are.
- The welcome screen overflowed under the composer in short windows; it is compact there
  (smaller mark, no long notice, tighter cards) and fits above the composer.
- The ERP context indicator became an empty dashed box with an eye when the header had no
  room for the name; it is now a chip with the eye and a status dot (green with a record or
  window, red when sharing is off), plus the type and code when a record is open.

## [2.17.4] - 2026-10-14

### Fixed

- The end of the last answer could sit under the composer in the narrow pop-out window.
  The space the chat keeps clear is now the measured distance from the composer's top edge
  to the bottom of the window, refreshed when the composer grows and when an answer ends,
  and the view stays pinned to the last line while it changes.

### Changed

- The assistant's instructions carry two short recipes for the simpler models: filtering an
  explorador by entity is `set_entity` on the row, `Atualizar`, `list_grid`, three calls and
  nothing else; putting an entity in a document is one `set_entity`, and a document that does
  not take that kind of entity ends the attempt. A result that names similar labels or
  candidate entities is used as returned, never retried with the same arguments.

## [2.17.3] - 2026-10-14

### Fixed

- The model switcher's popover was cut to its search box and dragged the header out of view
  in the narrow pop-out window: the header section clips its overflow and the popover lived
  inside it. It is now placed from the button's position, outside the clipped area, and the
  search box takes focus without scrolling anything.

### Changed

- A button that does not exist in a window with its own buttons is answered at once with
  the visible ones, instead of after a four-second UIA walk that came back empty. The name
  check after `set_entity` in an editor waits at most 0,3 s.

## [2.17.2] - 2026-10-13

### Added

- `set_entity` in `interact_erp_window`: the assistant puts a client, supplier or other third
  party into a window by name or code. The code comes from the company tables (Clientes,
  Fornecedores, OutrosTerceiros), the document configuration says which kinds the open
  document accepts (`DocumentosVenda`, `DocumentosCompra`), the write happens once with the
  code, and the name the ERP shows is checked. A supplier asked into a sales document is
  refused before anything is written. On the exploradores several entities are joined with
  `|`, the ERP's own separator, and a code range `A...Z` goes through as is.
- The rows of the restriction grids of the exploradores (Cliente(s), Zona(s)...) are fields:
  listed, written and, through `open_list`, their `...` opened. The classic toolbar buttons
  of those windows (Atualizar, Imprimir) are clickable.

### Changed

- Every step says what it does and to what: "A abrir «Explorador de vendas»", "A ler os
  campos · Explorador de vendas", "A clicar em «Atualizar»", "A consultar os pendentes de
  0031"; the same wording in the status line and in reopened conversations.
- One reasoning line per answer, even when the model thinks again between tools, with the
  time summed. When the ERP window yields few fields, the Debug log keeps an inventory of its
  controls, so an unknown grid is diagnosed from the log instead of from guesses.

## [2.17.1] - 2026-10-13

### Changed

- The reasoning of a thinking model is one quiet line instead of an amber card with the
  raw stream: while it thinks, "A pensar" with a muted glimpse of the last thought; after
  the answer, "Raciocínio · esforço · tempo", collapsed, with the text one click away.
- The automation steps stay grouped from the first one: while a tool runs the line says
  what is happening and how many steps so far, and the list opens on a click and stays
  as the user left it. With "Blocos técnicos das ferramentas" on, both the reasoning and
  the steps open by themselves, as before.

## [2.17.0] - 2026-10-13

### Added

- Conversations can be pinned: up to five per user stay in a "Fixadas" group at the top of
  the list (`AI_ChatSessions.IsPinned`, added on first run). The list loads twenty at a
  time with "Ver mais conversas", and the search box asks the server after two letters, so
  it finds a conversation by what was said in it, not only by its title.
- "Editar e reenviar" on the last question: the message and the answer it had leave the
  conversation and the history, and the text comes back to the composer.
- A "+" button in the chat header starts a new conversation; `Ctrl+N` and the sidebar
  button still work.
- The steps a turn ran in the ERP are kept with the answer (name, outcome and duration,
  never arguments or results) and come back, folded, when the conversation is reopened.
- The toast that warns at 80 % of the context now carries a "Compactar" button.
- IBM Plex Sans and Mono ship with the extension, so the chat looks the same on every
  workstation instead of only on the ones that happen to have the fonts installed.

### Changed

- When a turn ends, the automation steps fold into one line ("4 passos no ERP · 3,2 s", with
  failures and cancellations named); a click reopens them and a pin keeps them always open.
  A call refused by the repetition guard shows as "Chamada repetida, ignorada" instead of a
  red error, and a cancelled step says so instead of reading as a failure.
- Conversations get a real subject line: the heuristic title drops the opening verb and
  cuts on a word boundary (60 characters instead of 30), and after the first answer the
  model proposes a 3-to-6-word title, kept unless the user renamed the conversation
  meanwhile. The exported file uses the conversation title.
- The sidebar remembers whether it was open. Under 900 px it floats over the chat and
  closes on an outside click instead of squeezing the conversation.
- The theme button cycles light, dark and system, each with its own icon, and follows a
  Windows theme change live. Code blocks use a light highlight theme on the light theme,
  and Mermaid diagrams render with the dark theme on the dark one.
- The technical tool blocks (arguments and results of every call) moved from Ferramentas to
  Avançado → Diagnóstico, labelled as a diagnostics aid; the summarised steps are the
  default for everyone.
- "Esta semana" in the conversation list starts on Monday. The welcome screen no longer
  hard-codes a demo client: the suggestions use the record open in the ERP when there is
  one, and the card that matches the ERP window in view comes first.
- When a field or column name does not match and the Jev decision model is off or does not
  reach the confidence threshold, the result names the nearest visible labels ("Nomes
  parecidos nesta janela: Cliente(s); Outro(s) Devedor(es)…") instead of a bare "não
  encontrado", so the model corrects itself on the next call instead of listing the fields
  again until the repetition guard stops it.

### Fixed

- The fill card said "Os valores ficaram na janela do ERP" even when none of the fields was
  found; with zero fields written it now says so.

## [2.16.0] - 2026-10-09

### Added

- The assistant knows what is open in the ERP. Each message carries the client, supplier and
  article records open at that moment (code and name) and the title of the active window,
  so "este cliente", "esta ficha" or "os pendentes daqui" need no code. The block is built
  when the message is sent and kept with it, so a replayed conversation sends the same text
  and the prompt cache holds; it is never stored or shown in the chat.
- The chat header shows what the assistant sees: the active record (`CLI 0031 · name`, `+N`
  for the others), the active window's title, or "Sem janelas abertas". Its popover lists
  everything that goes with the next message and has the switch "Partilhar as janelas
  abertas" (`Assistant:ShareOpenWindows`, on by default); with it off nothing about the ERP
  windows leaves the machine.

### Changed

- `@` and a name now puts the entity into the message as text (`cliente SOFRIO (Sofrio,
  Lda)`), so what the user sees is what the model gets.
- The "Assistente AI" button on client, supplier and article records opens or brings the
  chat forward without asking; the record is already in the context. On the F4 lists the
  button is "Assistente AI" with the AITOOL logo, at the end of the bar, instead of a
  "Selecionar" with a check mark that looked like the selection button other extensions
  add and only opened the chat.
- An empty code no longer falls back to an implicit entity: `get_pending_items` with no
  code returns every entity's pending items, `query_account_balance` and `open_record` ask
  for the code, and `get_entity_details` reads the records open in the ERP. With the context
  automatic, an empty code would otherwise have meant whichever record happened to be open.

### Removed

- The "Adicionar contexto" picker, its entity chips and the hidden context lookup of the
  chat window. A pick never reached the model when the chat was opened from the ribbon, a
  reset brought back the record's entity instead of the one picked, and removing one chip
  cleared them all.

### Fixed

- Opening a function by its full path (`Geral → Documentos Internos`) failed whenever other
  catalogue entries ended in the same name: every path segment scored the same on all of
  them and the tie was reported as ambiguous, even for the exact path the tool had just
  proposed. A vague request ("editor de internos") then took four to six round trips to the
  model. An exact path now wins, and `>` is accepted as a separator.
- The toolbar buttons were one shared item per kind, linked into every open list or
  record: with two lists open, closing one left the other's button dead, the item kept a
  forced `Id = 0` that collided with the host's own items, and a close handler was added on
  every window activation. Each window now gets its own item, created in its own bar
  manager, which goes away with the window.
- Pending items lost the entity's name column: the name lookup aliased its key `Código`
  (accented in the 2.12 wording pass) and read `Codigo`, so it failed on every call and the
  list showed codes only.

## [2.15.1] - 2026-10-07

### Fixed

- OpenAI's newer models on `/chat/completions` (gpt-5.6, gpt-6) refused every turn: they take
  `max_completion_tokens` instead of `max_tokens`, spell the lowest reasoning effort `none`
  instead of `minimal`, and accept function tools only with reasoning off. The request now
  follows those rules for that generation, and any other 400 that names a parameter
  ("Unsupported parameter", "Unsupported value", "set reasoning_effort to …") is learned
  for the model and the request is sent once more with the correction; the chat never shows
  the first refusal. The log carries `Request adapted for <model>: …` when that happens.
- The settings tabs wrap to a second row when the panel is narrow; with the assistant docked
  at 600 px, "Avançado" was behind a scrollbar that was not drawn.
- Saving Max tokens at 0 (or anything outside 256–128 000) closed the modal on "saved" and
  kept the old value. The modal now stays open on the field with the range; an empty field
  goes back to the default 4096. Same check for the tool steps (1–15).
- "Testar ligação" tests the model typed in the field, saved or not, and says so in its
  verdict; it used to test the saved one, so a wrong model looked fine until Guardar. The
  previous verdict no longer shows when the modal is reopened, and clears as soon as the
  model is edited; the model suggestion list closes when the pointer leaves the field, so
  it no longer sits over the test button.
- The log file could stop at company open and stay silent for the whole session. The
  addon only installed its NLog target when nothing else had configured NLog; when the
  ERP's Dashboards engine got there first (or the extension bound to the ERP's own NLog),
  our rules were never added. The target and rules are now added into the active
  configuration, scoped to the addon's logger, and restored whenever the host replaces it.

## [2.15.0] - 2026-10-07

### Changed

- Settings reorganised into seven tabs: Modelo, Ferramentas, Pesquisa web, Jev, Skills,
  Exportação and Avançado. Each tab is one column of titled sections; the two-column grid
  that packed unrelated fields side by side is gone, and "Diagnóstico" appears once. The
  tools list is grouped (consulta, documentos, escrita, automação, pesquisa, skills), shows
  the first sentence of each description with the full text one click away, and no longer
  scrolls inside a 264 px box. "Testar ligação" sits next to the model it tests.
- Skills: "Nova skill" asks for a name, creates the folder from the template with the header
  filled in and opens SKILL.md in the editor; every skill card has "Editar SKILL.md" (or
  "Ver SKILL.md" for shipped and shared ones). The template itself is no longer listed.

### Fixed

- A provider answer such as HTTP 400 or 401 to a non-streaming request (the model check and
  the tools check of "Testar ligação", and any turn with streaming off) was reported as
  "Não foi possível ligar ao fornecedor de IA. Verifique a ligação à internet". The body
  was read and discarded; it now reaches the user as "O fornecedor recusou o pedido
  (HTTP 400): …" with the provider's own reason, so a rejected tool schema or an unknown
  parameter can be acted on. OpenRouter's numeric `"code"` in error bodies no longer breaks
  parsing either.
- "Testar ligação" with a refused key on a provider that lists models showed "✓ Chave
  aceite pelo fornecedor — 0 modelos disponíveis" and then failed on the model step. A 401
  on the listing is now reported as such, and the steps say what they prove: the listing is
  "Fornecedor contactado" (OpenRouter lists models without any key), and the 1-token
  completion is "Chave aceite e modelo disponível nesta conta".
- Enabling two web-search providers one after the other kept only the second: each save
  started from the configuration loaded at start-up. Saved sections are reloaded into
  memory as soon as they are written, so toggles, order and mode persist together and the
  modal shows the real state when reopened.

## [2.14.1] - 2026-10-02

### Fixed

- The chat header and composer at narrow widths. Docked at the default 600 px, the
  context pill ran under the supervisor badge and the AI disclosure ended in an ellipsis.
  The left section now shrinks inside its own box, the badge keeps only its shield below
  640 px (the tooltip keeps the role), the empty-context label collapses to the plus at
  820 px, the model name gets more room, and the composer hint has a short form chosen by
  width, so nothing truncates mid-word.

## [2.14.0] - 2026-09-30

### Added

- `interact_erp_window` fills a whole screen in one call: `set_fields` writes every field of
  a record in the order given and `set_grid_row` a whole document line (article first). The
  result says, field by field, which ERP field each value went to and whether the ERP kept
  it; a dialog that opens midway stops the batch instead of typing into a blocked window.
  One tool call replaces one model round trip per field, and the chat shows the outcome as
  a card ("3 de 3 campos", one row per field).
- Fields on other tabs. A record is read with every tab it has (119 fields on the client
  record, 104 of them outside the tab in view) and the tab is selected before the value is
  written: "NIF" reaches Dados Fiscais and "plafond" reaches Crédito without the user
  switching tabs. A field the ERP keeps closed comes back with the options beside it that
  open it ("Limite" with "Limite em valor").
- Document lines in the ERP's own grids. The line grids of the editors are FarPoint
  spreads; `set_grid_row`, `set_grid_cell` and `list_grid` now read and write them the way
  a user does (the cell enters edit mode, takes the text and is left), so the article
  lookup, the price and the totals run as if typed.
- The assistant learns the windows, and what it learns reaches every workstation.
  - **Shipped knowledge.** The addon comes with what a request means in the windows it was
    measured on ("plafond" is "Limite" on the client record, "editor de documentos de venda"
    is `Vendas → Documentos`). It is inside the addon, and the setup also puts it as text in
    `Knowledge\automation-knowledge.json` in the extension folder, where an administrator
    edits it once for every workstation: add an entry, switch a shipped one off, or delete
    the file to get it back as shipped. Edits are picked up without restarting the ERP, an
    upgrade never overwrites an edited file, and an unedited one follows the new version.
  - **Learned knowledge.** Each workstation keeps what it learned in
    `%LocalAppData%\Cegid\Extensions\AITOOL\automation-memory.json` and shares it with the
    others through the company database (`AI_AutomationKnowledge`), the one place every
    workstation of a client-server installation reaches. The exchange runs behind the turn;
    a database that is slow, unreachable or without the table leaves the workstation
    working with what it has.
  - **It learns from three things:** what the ERP kept (a name resolved by Jev whose value
    stayed in the field); corrections (a request that found no field, followed by the same
    value written under the field's real name); and the user, on the cards, with "Era isto"
    and "Não era isto"; a match that came with the addon is labelled "de origem", one
    the installation learned "aprendido". What the user rejects is never proposed again for that wording and
    never comes back by itself; only "Era isto" takes a rejection back. A value the ERP
    refuses says nothing about the field, so nothing is unlearned there.
  - **No file is indispensable.** A knowledge file that is missing, locked, cut short or
    full of garbage is read as far as it can be, copied beside itself as `.corrupt` and
    rebuilt; the workstation memory keeps a backup of the last good version and is written
    through a temporary file, so a crash or a full disk leaves the previous one whole; two
    ERP processes writing at once keep what both learned.
  Names and captions only, never what was typed. Settings → Avançado shows the counts,
  where the files are and whether the knowledge is being shared. Forgetting what was
  learned reaches every workstation of the company, so it is reserved to the ERP
  administrator, super administrator or technician, asks twice (the second click within
  ten seconds), and is refused by the
  addon itself for anyone else; a single wrong match is corrected by any user with
  "Não era isto".
- `open_erp_function` finds the function by the user's wording: memory first; then, when
  the same function sits in two places of the ribbon (`Compras → Fornecedores` and
  `Geral → Recursos → Tabelas → Terceiros → Fornecedores`), the shortest way; then Jev
  against the whole ERP catalogue (865 entries here, asked in slices at the same time, the
  best of each slice settled in a last question with one option per function). When nothing
  is sure enough the model gets the dozen best candidates instead of the whole catalogue.
  What Jev or the model chose is a proposal: the card asks, and it becomes memory when the
  user says it was right or when the ERP keeps a value in the window it opened.
- The dialogs the ERP raises around a save are known by name: "Movimentos para a
  Contabilidade e Bancos", "O documento da contabilidade não está correto" and "Deseja
  efetuar a sua correção?" come back with what each answer does, so the assistant can tell
  the user that "Não" saves the document and leaves the entry as a draft.
- Two more cards on the welcome screen: filling a window and creating with confirmation.
- `interact_erp_window` `open_list` opens the ERP list of a code field, the F4 of that
  field. "A lista de artigos" is a list, not the Artigos window: `search_entities` now
  lists without a search term, and the record window opens only when asked for.
- `create_article`: creates an article, goods or service, through the ERP object model,
  in the same two steps as the other writers (preview, then the confirmation card). Every
  unit of the article is the base one, so a document line is not refused for a missing
  conversion. The VAT code is never guessed: without one the tool returns the company's
  codes and rates. An optional sale price goes to PVP 1. It replaces filling the Artigos
  window field by field, where the ERP refused the save for a VAT code and a unit the
  assistant had not written.
- `update_sales_series`: extends or reactivates a sales series, for administrators and
  technicians, with the same preview and card as the other writers. Series carry an end
  date and most installations let them run out at the turn of the year; until now every
  document of that type was refused until somebody found the configuration screen. The
  assistant names the series that ran out and offers to extend it. When the old year series
  are still marked as default and would overlap, the extended series is kept and drops the
  default mark, and the card says so.
- Fast decisions with Jev (TypeSafe AI), off by default, in settings → Avançado. Through
  OpenRouter it uses the OpenRouter key already configured; the direct TypeSafe route takes
  its own key, stored encrypted. When on:
  - labels that do not match by name ("NIF" → Contribuinte, "plafond" → Limite de Crédito)
    are resolved against the visible fields or grid columns, all of them in one parallel
    call of about 0.3 s, above an adjustable minimum confidence (0.50-0.95, default 0.60);
    below it the result lists the most likely candidates instead of guessing;
  - an ERP dialog the automation runs into comes back classified (information, save prompt,
    destructive confirmation, error, open session, licence) with the safe next step;
  - every button click without confirmation gets a second opinion that can only send it to
    the confirmation card, never let it through.
  Only window titles, menu names, labels, captions and dialog texts are sent, never field
  values or table data; the settings panel shows the data-protection notice next to the switch, and
  "Testar Jev" checks the key and the route. `scripts/checks/Test-JevDecisions.ps1` covers
  the service offline and, with `-Live`, against both routes.

### Changed

- Reading the fields of an ERP window no longer goes through UI Automation. The editors are
  WinForms trees where the editable control sits inside composites and its caption is a
  label beside the composite; walking the tree takes 0.4 s where the UIA enrichment took
  5 to 17 s and came back without captions. UIA stays for windows with fewer than four
  managed fields.
- A customer or supplier created through the object model had no place of operation, and
  the accounting integration of its first purchase invoice fell on the aggregate account
  ("Conta 221 não é de movimento"). The file now carries the same value the editor gives.
- A customer or supplier created without a payment condition gets the one most files of
  that kind already have, named in the preview; `create_sales_document` takes
  `payment_terms` and, for a customer whose file has none, does the same instead of
  stopping at "A condição de pagamento não está preenchida".
- A sales document the ERP refuses for its type or series (a series of manual copies, one
  with documents left unsigned, one out of date) comes back with the alternatives: the
  other valid series and the types of the same nature, each already put to the ERP as a
  preview, so the assistant proposes what the ERP does accept instead of stopping. What
  reverses a sale (returns, credit and debit notes) is never offered in place of one.
- What Jev was barely sure of is written but not remembered: under 0.80 the match stays a
  proposal on the card ("Era este" / "Não era este") instead of becoming knowledge for
  every workstation.
- `open_list` looks for the field among the code fields and uses what is known about the
  wording first: "cliente" in the sales editor opens the list of Entidade, not the discount
  box whose control happens to be named DescCliente.
- The totals row of the pending items card added up document numbers ("TOTAL 2,00" under
  N.º Doc.); only amounts are totalled.
- A list asked for without a search term starts with the records that have a name, not
  with the blank ones.
- A field name that matches the same caption on several tabs takes the one on the tab in
  view ("Entidade" in the sales editor) instead of asking.
- A compile-only build (`-p:OutDir=...`) with the ERP open no longer empties the shadow copy
  the running ERP is using.
- After a turn that opened or drove an ERP window, the keyboard returns to the chat
  composer (docked chat only), so the next thing typed goes to the assistant and not to the
  field the ERP focused.

### Fixed

- Dates written to masked boxes (the filters of Consulta de Pendentes) came out as
  `20-15-1900`; they now go in as digits in the order of the mask, and `yyyy-MM-dd` sent to
  a plain text box is shown the way the workstation shows dates.
- The click gate let through buttons that post or convert without saying "gravar":
  Estornar, Lançar, Emitir, Processar, Liquidar, Converter, Integrar, Aprovar, Transformar,
  Registar, Contabilizar, Finalizar, Encerrar, and "Fechar" followed by Período, Caixa,
  Exercício, Mês, Ano, Dia or Turno. They now go through the confirmation card; "Fechar" on
  its own still closes windows.
- The confirmation card of a button click said "Gravado" as soon as the click went out,
  even when the ERP had answered with a dialog and nothing was saved. A click now ends as
  "Clique feito" or, when the ERP opened a dialog or is still working, "Falta responder no
  ERP", with the name of the dialog; "Gravado" is kept for writes the ERP confirmed. A
  click that commits is watched for the dialog the ERP may raise after validating, and the
  assistant says "cliquei em Gravar", not "ficou gravado", until it has seen the record.
- Answers to an ERP dialog other than a refusal are no longer offered on a card: a dialog
  the ERP is waiting on blocks the window the chat lives in, so the card could not be
  clicked. The assistant says what the dialog asks and the user answers it in the ERP.
- A document line with an article that does not exist made the ERP raise its own "Ocorreu
  um erro inesperado" dialog, which blocked the chat until it was closed by hand. Articles
  are checked before any line is added.
- `get_sales_document_types` listed 17 of the 22 types of the demo company: the ERP list
  it read leaves out quotes and orders. It now reads the table of types.
- Reading the dialog the ERP opens after a click took 17 s through UI Automation and lost
  a worker. Managed dialogs are read from their control tree and system message boxes from
  their child windows, in milliseconds.
- `create_sales_document` was refused with "a data do documento é posterior à data de
  início do transporte" on series that carry a loading date: the loading date is now never
  before the document date.
- `get_sales_document_types` with the filter "orcamento" found nothing, because the
  description is "Orçamento": the filter ignores accents and also matches the nature.
- The list of articles in the chat showed the description blank: the card read a column
  name with an accent that the query does not have.
- An answer that says "o ERP recusou" in a turn where nothing was put to the ERP now
  carries a note saying the ERP was not consulted, the same way an unbacked "gravei" does.
- `set_field` on its own returned an empty `message` to the model; it now returns the
  outcome and the value the ERP kept.
- In a window with several grids (the sales editor shows the totals grid first) the grid
  tools took the first one and never found "Artigo". The column now decides the grid, and
  `list_grid` reports the editable, widest one.

## [2.13.1] - 2026-09-24

### Fixed

- The log file now carries the key/value details of each entry (model, token counts,
  billed cost, error code), which until now reached only Sentry: "Cost estimate for
  request" is readable in a customer log again.
- Two failures less than 2 s apart: the second one lost its `FLIGHT:` context, because the
  throttle emptied the flight recorder instead of keeping it for the next write.
- The support bundle redacts the logs and the installer reports too (keys, passwords,
  connection strings, `C:\Users\<name>` paths), not only the report. The settings text now
  says what the logs can still contain.
- Professional was shown as "validada" on version alone. The installer pre-flight and the
  session header now say "versão suportada; edição por confirmar" until a customer runs it.
- Error text that reaches the user without a mapped code (connection test, key and web
  search checks) is redacted the same way.
- Diagnostics in settings: "Exportar pacote de apoio" shows progress and cannot start twice;
  "Testar ligação" and "Registos detalhados" no longer stay stuck or show a state that was
  not applied when the C# side fails; the error codes in "Últimos avisos e erros" are
  readable in the dark theme; screen readers get the switch name and each step of the
  connection test.
- A chat opened without its formatting scripts logs `UI_003` (the toast mentioned a code
  nothing recorded) and points to the support bundle.
- Release script: a new release is created empty and its assets are uploaded with retries,
  so a dropped 118 MB upload no longer deletes the release.

### Changed

- README and the security and privacy guide describe what Sentry receives when an operator
  configures a DSN (errors, release-health sessions, a 10% trace sample) and list the
  support bundle as a way data can leave the machine. The installer guide warns that
  `/SQLPASSWORD` is visible on the command line.

## [2.13.0] - 2026-09-22

### Added

- Evolution, Executive and Professional. The installer treats every instance × edition pair
  as a target (`Config[_X]\EV`, `\LE`, `\LP`, each backed by its `Erp100<ED>.exe`), installs
  the same files into all of them and keeps one Extensibility row per instance. A previous
  install left in `Config\EV` on a workstation without Evolution is removed and the addon
  lands in the folder the ERP actually reads. `/EDITIONS=EV,LE,LP|ALL` for silent
  deployments; `-p:PrimaveraEdition` and `-p:PrimaveraInstance` for the build and F5.
- Pre-flight check in the installer, before any file is copied: Primavera version per
  edition, the Cegid WebView2 component (`Cegid.Platform.WebBrowserControl.dll`, absent on
  CefSharp-era builds), DevExpress 21.2, the extensibility engine, .NET Framework 4.8, the
  WebView2 Runtime (installed automatically when missing), the ERP closed, write access to
  each destination. Only the two missing ERP components and an uninstallable WebView2
  Runtime block; everything else warns. A result page after the copy proves each target
  (file present, MD5 equal to the registered row, executable found) and saves a report to
  `%ProgramData%\AITOOL\Install`.
- The addon checks the host before touching DevExpress or WebView2. On an ERP that lacks
  the components it needs, the ribbon gets a single AITOOL button that explains what is
  missing (ERP_004..006) instead of a silent empty tab. A missing WebView2 Runtime shows
  "Instalar WebView2" and "Tentar novamente" in the chat panel (UI_001); any other browser
  start-up failure shows the cause (UI_002). One browser profile per edition.
- Diagnostics for everyone: the settings modal shows one status line and "Exportar pacote
  de apoio", which writes a zip with a redacted report and the last seven days of logs;
  supervisors also get the log folder, a "Registos detalhados (24 h)" switch that really
  raises the log level and expires by itself, and the last warnings and errors.
- "Testar ligação" now verifies the provider the way the chat uses it, in four steps: key
  accepted, configured model reachable, streaming answer received, request with the ERP
  tools accepted. It used to stop at the model list, which passed with a model the account
  could not use.
- Every user turn carries a correlation id (`T-xxxx`) through the log and on the error card
  ("ref. T-xxxx"); the log layout carries the turn and the source class; a session header
  records versions, edition, instance, user and folders; and in RELEASE the last Debug
  lines are dumped into the file just before a warning or error (flight recorder).

### Fixed

- Installed on an Executive-only workstation, the setup used to write into `Config\EV` and
  the ERP reported "Não existe: AITOOL.dll". Reported by an Executive user on 2026-09-17.
- Chat resources and built-in skills were looked up under `Config*\EV` only; on any other
  edition the chat fell back to the embedded page (no markdown, no diagrams) with a toast
  that blamed the network.
- Timeouts (AI_002), a company not yet open (ERP_001) and empty model answers (AI_004) now
  reach the error card with their codes instead of a generic message or a blank bubble.
- The DevExpress version probing on start-up was decorative (references are bound to
  21.2.3.0) and is gone.

### Changed

- Requirements: Primavera v10.20 (build 10.0020) validated on Evolution and Executive;
  Professional installable on the same rules, awaiting a customer confirmation; .NET
  Framework 4.8; WebView2 Runtime 125 or later recommended.
- The installer script compiles on Inno Setup 6.5 and 6.6+ (the `CreateCustomForm`
  prototype changed in 6.6); `build-installer.ps1` picks the newest compiler installed.

## [2.12.1] - 2026-09-14

### Added

- The assistant knows who is signed into the ERP. It reads the name, the login and the
  profile of the ERP user (`AdmEngine`/`clsUtilizador`: name, administrator, super
  administrator, technician, profile description) when the company opens, addresses the
  person by their first name, and the message bubble carries that name. The registered
  e-mail address is never put in the system prompt.
- Supervisor view. An administrator, super administrator or technician of the ERP gets a
  "Supervisor" badge in the header, the `/auditoria todos [N]` command and a "Todos os
  utilizadores" switch on the conversation list. Everyone else sees only their own
  conversations and their own audit entries — the audit trail was visible to every user
  before. This is an application control decided in C# from the ERP profile, not a database
  boundary: whoever holds the SQL connection still reads the `AI_*` tables.
- A confirmation card with a hard gate on every write. `create_entity`, `update_entity`,
  `create_sales_document`, `create_opportunity` and a commit button pressed through
  `interact_erp_window` render a card built in C# from the ERP's own preview — fields,
  warnings and, on documents, the totals the ERP computed. The commit runs only with a
  single-use token the application issues while drawing that card, valid for 15 minutes and
  bound to the exact arguments previewed. The model never sees the token, so a `confirm=true`
  call on its own is refused and lands in `AI_AuditLog` as
  `Recusou (sem confirmação no cartão)`, with the pending card highlighted again. Typing
  "sim" no longer saves anything.
- The assistant does not claim an ERP action it did not perform. When an answer says it
  opened, created or saved something in a turn where no tool ran, the reply gains a note —
  "Nenhuma ação foi executada no ERP neste turno." — and the log a warning. The answer
  itself is not rewritten.
- The change card puts the current value beside the new one for every field `update_entity`
  touches, read off the ficha before anything is applied.

### Fixed

- The user name in the Crystal formulas (`PRI_NomeUtilizador`) came out empty on the
  official document PDFs.
- Reloading skills (`/skills recarregar`, Settings → Skills) rebuilds the system prompt of the
  open conversation; a new skill no longer waited for a new chat.
- OpenAI-compatible providers keep a 10-minute ceiling on the HTTP client, so the configurable
  inactivity timeout is what decides when a stalled request is repeated.
- Remaining strings in pt-PT with accents; gold accent text meets contrast in the light theme.
- The reasoning block opens and closes from the keyboard; the slash-command palette announces
  its items and the selection to screen readers.
- The confirmation token is matched to the arguments by value and not by the raw JSON: an
  accent written literally or escaped, or the keys written in another order, no longer
  breaks the match between the card and the commit.
- A commit the ERP refused reissues the card's token, so Confirmar can be pressed again
  instead of reaching a gate that no longer holds an authorisation.
- Skill descriptions and trigger phrases are bounded in the system prompt, so a long
  `SKILL.md` header cannot crowd out the rules.
- The footer showed a four-part version; a cancelled turn raised two toasts; system messages
  carried emojis.
- The turn that follows a confirmed card no longer gains the "Nenhuma ação foi executada"
  note: that turn runs no tool by design.
- Answering an ERP dialog ("Sim", "OK") or a save button that only resolved inside the
  automation reaches the same confirmation card; the model was told to ask for
  `confirm=true`, which the gate then refused.
- A supervisor opening another user's conversation sees it read-only: nothing they write
  lands in that user's history, and delete and rename are refused on conversations that are
  not theirs. `/auditoria` without a known login shows nothing instead of everything.
- A commit whose outcome the ERP could not confirm closes the card instead of offering a
  second Confirmar; a failure inside the commit resolves the card instead of leaving it on
  "A gravar…".
- The theme button switches on the first click; starting from "sistema" it used to apply the
  theme already on screen.
- The PDF card's "Mais" menu opens anchored to its button and closes on scroll or resize,
  instead of drifting away from it.

### Changed

- The installer creates an empty `%ProgramData%\AITOOL\Skills` and resets its ACL on every
  run, so only SYSTEM and administrators can write there. The skills that ship with the addon
  (`prospecao-de-leads`, `_modelo`) stay in the addon's own `Skills` folder and are no longer
  copied there; the copies 2.12.0 left in the shared folder are removed on upgrade, and
  precedence user > shared > shipped is unchanged.
- A fresh install starts on OpenRouter with `openai/gpt-5.6-sol` (1M of context; the same
  model is `gpt-5.6-sol` on OpenAI direct), changeable in Settings as before. An unknown
  model, one the provider's catalogue does not describe, is assumed to hold 128k.
- Reasoning effort reads Desligado / Rápido / Equilibrado / Profundo / Máximo, and what each
  one sends is decided from the provider's catalogue for that model (`none`, `minimal`,
  `xhigh` or `max` where they are supported) instead of guessing from the model name. The
  choice is remembered per model, so switching models and back restores it.
- Settings → Skills redesigned: a count, an Incluída / Partilhada / Minha pill per skill,
  the description and the phrases that trigger it, and an "Abrir pasta partilhada" button
  that only a supervisor sees. Switching a shared skill off affects only the user who did it.
- A skill's `tools` list guides the assistant; it does not restrict the tools it may call.
- The RELEASE log records every tool that ran, with its duration and its outcome, and every
  request with the model and the reasoning effort. Names, timings and outcomes only — never
  arguments, prompts or keys. A tool that answers `success: false` is an error in that line
  and not an "ok": an ERP refusal used to be recorded as a completed call.
- `create_entity` proposes a code from the name when the user gives none — accents stripped,
  uppercased, cut at the 12 characters the ERP column holds — and shows it on the preview
  card. A code longer than the column is refused before the BSO, which used to truncate it in
  silence.
- Reasoning is asked of OpenRouter as a `reasoning: {effort}` object and read back from
  `delta.reasoning`; the OpenAI-style `reasoning_effort` had OpenRouter billing the thinking
  tokens without ever returning them. When a provider bills reasoning and returns no text,
  the block reads the effort and the time to the first token ("Profundo · 4 s") instead of
  staying empty.
- An installation that only ever had an OpenAI key stays on OpenAI: the active provider is
  deduced from the key that is configured, and the new OpenRouter default applies only where
  nothing is set.
- The PDF card leads with Ver, Imprimir and Guardar como…, with the rest of the actions under
  Mais.
- The Word, Excel and CSV exporters were removed with the packages behind them (Xceed DocX,
  under a non-commercial licence, and MiniExcel); none of the three was ever reachable from
  the UI. Conversations still export to Markdown, HTML and plain text.

### Security

- A tool switched off in Settings is refused at execution, not only left out of the list sent
  to the model.
- The "open file" action from the chat only opens files under the addon's own documents
  folder (`%TEMP%\AITOOL_Docs`); any other path is refused.
- Only the card's token authorises a commit; the card id, which the page carries, no longer
  counts as a credential. Assistant text is no longer attached to telemetry events.
- `run_query` refuses the `AI_*` tables; the assistant's own records are read through
  `/auditoria`.
- The chat page's CSP no longer allows images or connections to external hosts (the page's
  own origin only), and `data:` navigation is removed.
- The API key no longer appears in the Debug log (`updateApiKey` messages).

## [2.12.0] - 2026-09-02

### Added

- Reasoning effort one click from the message: a chip beside the token counter (visible when
  the model reasons) opens Desl./Baixo/Médio/Alto/Máx.; Ctrl+Shift+E opens it from the
  keyboard. It is the same setting the header popover and Settings carry.
- Billed costs: OpenRouter reports the amount it charged for each request and the session
  panel shows it without the "~" ("Custo faturado"); other providers keep the priced estimate.
  Cached input tokens are recorded per request.

### Fixed

- The header and the session panel disagreed on the context size (the header read the
  provider's catalogue, the panel the built-in table: "1.1M" against "400K"). Both now use the
  catalogue, and the panel refreshes when the list arrives or the model changes.
- Tool rounds showed "0 received" in the last requests: streams now ask OpenAI and OpenRouter
  for the final usage chunk, and the local estimate counts the tool-call arguments when a
  provider sends no usage.

## [2.11.1] - 2026-09-01

### Fixed

- A confirmed `create_opportunity` is never retried automatically: it now sits with the other
  ERP writes in the retry policy, so an ERP timeout on save cannot produce two opportunities.
- Web-search source cards and the VIES enrichment card survive the streaming re-render;
  they were dropped by the first text that followed the tool.
- Query results: years, document numbers, codes and any integer under 10 000 print without a
  thousands separator ("2024", not "2.024").
- Opening Settings no longer places the caret in the API key with the value selected; a stray
  keystroke could replace a working key.
- Escape closed Settings twice, re-sending the provider selection.
- Automation step cards stayed where they were streamed instead of jumping above the text.
- The thinking block kept "A pensar…" when reasoning interleaved with tool calls.
- Links pasted in a user message are readable on the navy bubble.
- Memory cards no longer offer "Regenerar".
- Skills tab: a timeout message instead of an endless "A carregar…".
- Web-search cards only follow http(s) links and no longer fetch favicons from a third party.
- Session pill and panel write costs the same way; HTML escaping covers quotes in attributes.
- Reasoning "Desl." on a gpt-5 model now sends `reasoning_effort: minimal`. Sending nothing
  left the model at its default medium effort, and OpenRouter streams nothing while it
  thinks, which over the full 24-tool request showed up as a 100 s silent stall.
- The memory card ends with a line telling the model to answer from the recalled facts
  before querying the ERP again.
- A model call that has produced nothing after 30 s is sent again once, with a toast; the
  same request answered in two seconds on retry every time the stall was seen.
- Escape closes Settings whatever has focus inside it.
- Text on the user bubble is white in the dark theme too.

### Changed

- Amber is a fill colour; where the accent carries text (estimated cost, "Rascunho" badge)
  it uses a darker ink shade that meets contrast.
- Keyboard focus reveals message actions and draws a ring on chips, toggles and sessions.
- Slash-command palette: one icon per command.
- Accents in the remaining Settings and session labels (Raciocínio, Visão, Compatível, Este
  mês, Sem título, Módulo, Série, N.º Doc); "A ligar" instead of "A conectar".
- `/ajuda` lists what the assistant can do today, writes and skills included.
- Docs: 24 tools everywhere, the write surface names CRM opportunities and the e-mail draft,
  SKILLS.md documents the three folders, the template rule and the disabled list, README
  anchors fixed.

## [2.11.0] - 2026-08-30

### Added

- Skills: a folder with a `SKILL.md` teaches the assistant a workflow — a description it
  reads to know when the skill applies, and the steps to follow with the tools it already
  has. Shared folder (`%ProgramData%\AITOOL\Skills`) and per-user
  folder; Settings → Skills lists and switches them; `/skills` in the chat; `use_skill` tool.
  A skill never dispenses with the two-step confirmation of a save. See docs/SKILLS.md.
- `prospecao-de-leads`, the first shipped skill: web search for target companies, existing-
  customer check, customer record and CRM sales opportunity in two steps each, and an e-mail
  draft for review.
- `create_opportunity`: creates a CRM sales opportunity for an existing customer through the
  BSO, preview first, audited on save.
- `draft_email`: prepares an e-mail (to, subject, body) as a card with "Abrir no e-mail" and
  "Copiar"; nothing is sent.

## [2.10.0] - 2026-08-30

### Changed

- Query results read like a report: column names become words ("TOTALPENDENTE" is "Total
  pendente", the SQL alias stays in the tooltip), ISO dates print as dd/mm/yyyy, negatives are
  red, headers stay put while scrolling, the footer states rows and columns and whether the
  result was capped, and a one-number answer is shown as a figure with its label instead of
  a one-cell grid. The filter box appears from six rows.
- Each tool step shows how long it took and how many rows came back.
- The compaction summary is a "Memória da conversa" card: how many messages it replaced,
  when, one line on why it exists, and the summary itself, collapsible.
- The model chip in the header shows the live context use ("2% · 400K").

### Fixed

- A question whose turn timed out, was cancelled or failed stayed in the request, so the next
  message was answered together with the old one (the model would open the record the
  earlier, abandoned question asked for). It now leaves the context; "Tentar novamente" brings
  it back. Nothing is removed from the screen or the history.

## [2.9.0] - 2026-08-29

### Added

- Session panel behind the token counter: context window in use, messages in and out of
  context, and since the ERP opened the number of requests, tokens sent and received, the
  estimated cost, a per-model breakdown when more than one model answered, and the last
  requests one by one. Costs are priced per request with the model that answered it, so
  switching models keeps the total honest. A toast suggests compacting at 80% of the context.
- Prices: OpenRouter's published per-model prices are read from its models endpoint (fetched
  once in the background when the chat opens, and whenever the model list loads), the static
  table gains the Anthropic models and matches ids with a provider prefix such as
  `openai/gpt-5-mini`, which until now showed "no price".
- `/compactar` (and the panel's button): the model summarises the older messages into one
  note and they leave the request; nothing is deleted from the screen or the history. The
  last two exchanges always stay verbatim.

### Fixed

- The context window kept the "first message must be the user's" rule even when nothing was
  being truncated, which silently dropped a message that opened the conversation with the
  assistant (the compaction summary). The rule now only moves a window that is already
  cutting; for Anthropic, a neutral user turn is placed in front instead.

### Changed

- The message box is one card: the text on top, a rail underneath with the options button,
  the AI notice or the shortcut hint, the token counter and a round send button that turns
  into the stop button while a reply streams.
- Every user-facing string is written in accented Portuguese: toasts, the `/ajuda` and
  `/auditoria` output, table headers, settings labels and the tool descriptions and results
  the model relays. Error toasts no longer carry the raw exception text; the detail stays
  in the log.
- Icon-only buttons (conversations, settings, show/hide key, toast close) carry accessible
  names, and the key toggle reports its state.
- Front-end diagnostics go through the debug gate instead of the browser console, so a
  customer opening DevTools sees nothing but their own page.

## [2.8.3] - 2026-08-28

### Fixed

- The print dialog opened from the PDF card (and Ctrl+P in the viewer) previewed a blank
  page: it printed the page hosting the PDF plugin. The viewer now asks Chromium's PDF
  viewer to print the document, and the preview shows the invoice.

## [2.8.2] - 2026-08-27

### Added

- Imprimir on the PDF card: the viewer opens with Chromium's print dialog over the official
  document; Ctrl+P inside the viewer does the same. The one-sentence-to-paper flow closes.
- The AI_* schema upgrades itself: a table created by an older AI_Schema.sql, or trimmed by
  an administrator, gains the columns the current build writes (idempotent, both in the
  runtime bootstrap and in the script).

### Fixed

- The PDF viewer failed to open ("Erro ao abrir o visualizador de PDF", 0x8007139F) after the
  device-scale fix below: it created a second WebView2 environment on the chat's user data
  folder with different browser arguments. Every WebView2 in the addon now shares one
  environment.
- On a monitor scaled above 100% the chat clipped text at its right edge and could not
  scroll to the last line: the ERP client is DPI-unaware and works in virtual 96-DPI
  coordinates while Chromium sized the page for the physical DPI. The browser now uses one
  device scale factor when the host process is DPI-unaware.
- A UIA walk cancelled by the user stops at its next node instead of running out the rest
  of its four-second budget on the retired worker; the log says "replaced after
  cancellation" at Info, keeping the Warning for the timeout case it was written for.

## [2.8.1] - 2026-08-21

### Fixed

- A conversation started from the sidebar's "Nova conversa" button, or left behind after
  deleting the current one, ran without the system prompt — no ERP rules, no tool guidance,
  no date — until the ERP was restarted. Both paths now reset the way `/novo` does.
- The chat resources (markdown, sanitiser, syntax highlighting, diagrams) are found in the
  installed folder when the ERP's shadow copy carries only the DLLs; until now that start fell
  back to the embedded page and rendered plain text.
- `open_record` waits up to 90 s for the ERP window (was 45 s) and logs at 30 s that the ERP
  is slow; on a slow SQL server a plain client record took 51 s and was reported as a failure
  one poll before it appeared.
- The session cost in the footer is priced at the active provider's model, and hidden when
  that model has no pricing row.

### Changed

- The dock panel is named after the product; provider, model and context stay in the chat
  header. Its default width follows the screen (600-860 px) so the KPI cards fit in one row.
- Refusals of irreversible actions name what the action touches (balances, account, fiscal
  maps, stock) instead of asking a bare "are you sure?".

- `close_all_windows` now also closes the PDF viewer the assistant opened and the legacy
  VB6 editors, which are native top-level windows rather than forms; it still stops at the
  first window that raises a save prompt.

## [2.8.0] - 2026-08-21

### Fixed

- The first request after a long tool call or a pause stalled about 20 seconds before the
  single retry rescued it: a pooled keep-alive socket was reused after the provider had
  closed it. Every provider request now closes its connection.

### Changed

- Licence: the product ships under the AITOOL Community License (free of charge, binary
  only, unmodified redistribution allowed) instead of the previous permissive licence. The source repository is private;
  the public repository carries documentation, releases and the issue tracker.
- The installer shows the licence; the setup is not code-signed and the docs now say so
  next to the download.
- Documentation corrected where it overstated the code: no print button on the PDF card,
  RELEASE logs at Info level, Sentry sessions and traces, the favicon host on web-search
  cards, `Shared.Config.dll` in the loose-file list, the Betalgo notice for the vendored SDK.

### Added

- The assistant states that it is one. The welcome screen says so in full, and the line
  under the message box says so for the rest of the session — a returning conversation
  never shows a welcome screen, so a first-interaction-only notice would leave most
  sessions unmarked. AI Act Article 50 has applied since 2 August 2026.
- `.github/FUNDING.yml`, so the repository carries the same sponsorship links as the rest of
  the BolaLabs products.

- The assistant is told today's date. It is stamped onto the system message when each request
  is built, not when the prompt is stored, so a window left open past midnight does not carry
  yesterday's date; the block also resolves the common windows (this month, last year, last 30
  days) so relative questions never depend on the model's own arithmetic. Without it, "what did
  we sell this year" was answered against whatever year the model's training data suggested.
- Rules for reading documents by their business name. `TipoDoc` codes are per-installation, so
  "orçamentos"/"propostas" now get resolved before any query runs, and the answer names the
  codes it used. An empty result is treated as a suspect filter to verify, not as proof that no
  such documents exist.
- `get_sales_document_types` now returns each type's **nature** — the ERP's own classification
  in `DocumentosVenda.TipoDocumento` (request for quote, quote/proposal, order, delivery note,
  invoice) — instead of leaving the model to infer meaning from a free-text description. It was
  already being read and then dropped. On the demo company, matching by nature finds three quote
  types where matching the word "orçamento" finds one: "Fatura Pró-Forma" and "Cotação base de
  Avenças" are both quotes, and neither contains the word.
- Golden set section 8, covering exactly those three failures — relative dates, business
  vocabulary, and empty results reported as absence.
- Portuguese mirrors of the three documents non-developers read: `README.pt.md`,
  `INSTALL.pt.md` and `docs/SECURITY-AND-PRIVACY.pt.md`, with a language switcher at the
  top of each pair. English stays canonical; everything else remains English-only.
- `scripts/checks/Test-DocsSync.ps1` fails the release build when a Portuguese mirror lags
  its English original, so translations can drift during development but never in a tagged
  release. `Installer/build-installer.ps1` runs it automatically (`-SkipDocsSync` opts out).
- `docs/brand/index.html` — visual brand specification (symbol at every size, ribbon
  preview in both themes, palette, wordmark, variants, misuse examples). It loads the real
  SVGs from the repository, so it doubles as a smoke test for the brand assets.
- Portuguese OpenGraph card (`png/og-1200x630.pt.png`) alongside the English one.

### Fixed

- `analyze_sales` overstated every total, ranking and margin it produced. It scoped sales with
  a hardcoded list of document codes (`FA`, `FT`, `FR`, `FS`, `VD`) — codes are configured per
  installation, so it both missed an installation's own invoice types and, more seriously,
  never subtracted credit notes and returns. It now scopes by the ERP's own classification
  (`DocumentosVenda.TipoDocumento = 4`), which includes them; the ERP stores them with negative
  amounts, so they deduct themselves. On the demo company the difference is 701.896,25 gross
  against 683.480,99 net, and two customers whose credit notes exceed their invoices move from
  positive to negative — one of them did not appear in the ranking at all. The result now
  carries the scope it used so the answer can say the figures are net.
- SQL results dropped a column whenever two columns shared a name. SQL Server returns an empty
  name for every unaliased expression, so `SELECT COUNT(*), SUM(Total)` and a join selecting
  `c.Nome` alongside `cl.Nome` both collapsed onto one dictionary key and the earlier column
  vanished from the answer without any error. Column names are now resolved once per result
  set and disambiguated, and `run_query`'s interactive table binds to the same resolution.
- `run_query` turned an unaliased calculated column into SQL error 8155 naming `_q`, the
  internal row-bounding wrapper — a name the model has never seen and cannot act on. It now
  gets told to alias the expression instead.
- The wordmark SVGs clipped their own tagline: the text extended past the 420-unit viewBox,
  so "ERP PRIMAVERA" rendered as "ERP PRIMA". Widened to 500 units, which also leaves room
  for the Arial fallback where Segoe UI is absent.
- The English OpenGraph card is now the default `og-1200x630.png` (it fronts an
  English-canonical repository) and no longer addresses the reader informally.

### Changed

- Dependency refresh since 2.6.0, previously unrecorded: MiniExcel 1.45.0, NLog 6.1.4,
  Sentry / Sentry.NLog 6.7.0, Microsoft.Extensions.* and System.Text.Json 10.0.10.
- `ReportEngine/Lib/` dropped the nine design-time, ASP.NET and WPF assemblies that no
  reference resolved, and gained a README stating what the remaining eighteen are for.
  Nothing resolved from that folder before or after: Crystal comes from the GAC.

## [2.7.0] - 2026-08-09

### Added

- New visual identity: the A·i monogram (navy `#1E3A5F` + gold `#D9A441`, the palette the
  chat UI already uses) replaces the stock "GROW" logo across the product — window icon,
  ribbon, splash, installer wizard, multi-resolution `.ico` files and docs banner.
- Brand guide and media kit in `docs/brand/` (SVG masters, PNG exports, usage rules,
  OpenGraph image). Product and installer assets are regenerated from these masters;
  `make-branding.ps1` now builds the installer branding from them.
- README restructured for both technical and non-technical readers: plain-terms intro,
  navigation table, installer walkthrough with wizard preview, and a "Beyond Primavera"
  section stating the multi-ERP / ERP-agnostic direction.
- Roadmap: "Further out" section — pluggable ERP integrations and an MCP client
  (Streamable HTTP, stateless) as future direction.

### Changed

- Official website is now `https://bolalabs.pt` — updated in the ribbon link, installer
  metadata (`MyAppURL`/`MyAppContact`) and docs.
- Docs diagrams and README badges realigned from the old green accent to the brand gold.

## [2.6.2] - 2026-08-05

### Fixed

- Toasts now fade out (the exit transition was missing) and render as neutral cards with a
  colored status edge, readable in dark mode.
- Tool errors written for the model ("NÃO repitas", timeout wording) no longer reach user
  toasts: tools return a separate `user_message` and the action handler shows only that.
- Sticky table headers actually pin while scrolling result tables: tables switched from
  `border-collapse: collapse` (Chromium does not stick `th` in collapsed tables) to
  `separate`, and result tables scroll inside their own container.
- "Dá-me a lista de pendentes" now routes to `get_pending_items` (KPI cards, ERP-parity
  filters) instead of a raw `run_query`.

### Changed

- Dark theme: entity/doc-type/status badges and context chips use translucent tints instead
  of light pastel fills.
- Context menus, mention dropdown, model picker and command palette share one 90 ms open
  animation with reduced-motion support; hover states unified on theme tokens.
- Rows acknowledge a context-menu action immediately (dimmed while the ERP works).
- pt-PT copy pass: settings pane and toasts fully accented, "provedor" replaced by
  "fornecedor", technical jargon removed from user-facing errors.

## [2.6.1] - 2026-08-03

### Fixed

- Opening a CCT exploration (pendentes, extrato de conta corrente) no longer hangs for 45 s
  when the assistant is docked and the chat has keyboard focus: the drill-down now moves
  focus from the WebView2 to the ERP's MDI client before firing, because the MDI activation
  handshake waits on the focused Chromium window and never completes
  (docs/ERP-AUTOMATION-FACTS.md).

## [2.6.0] - 2026-07-29

First tagged release. Everything below was previously tracked under Unreleased.

### Added

- Country-aware tax-number validation: the entity's country decides which rules apply, the
  Portuguese check digit no longer rejects correct foreign VAT numbers, VIES is queried
  against the entity's own member state, and the country code itself is validated against the
  company's `Paises` table with an actionable message.
- `enrich_entity` accepts a `country` argument; `create_entity`/`update_entity` guidance
  covers foreign entities and the undifferentiated taxpayer (`999999990`).
- Golden-set coverage for enrichment (tools 20-21) and foreign entities
  (`scripts/e2e/golden-set.md` sections 6 and 7), plus a project `ROADMAP.md`.
- Multi-provider AI (OpenAI, OpenRouter, native Anthropic, any OpenAI-compatible endpoint) with
  streaming, reasoning models, per-provider persisted settings and DPAPI-protected API keys.
- Official ERP document PDFs: sales, purchases, settlements and current-account documents print
  the real Primavera report (Crystal formula context, company header, certification signature,
  QR code) with automatic viewer opening; data-PDF fallback for series without a configured map.
- Structured chat renderers: pending items with KPI split by entity kind and clickable filters,
  entity lists, paginated query results, document cards — plus friendly empty states.
- Chat UX: command palette (`/`), `@` entity mentions, live context picker of open ERP windows,
  token pill with draft estimate, inline session rename, session previews, dark/light/system theme.
- Fully offline chat UI: the page is served from a local WebView2 virtual host and marked,
  DOMPurify, highlight.js and Mermaid are vendored with pinned versions and SRI hashes.
- Dependabot configuration for NuGet updates and repository governance
  (`CODEOWNERS`, pull request template, issue forms).
- This changelog.

### Changed

- Default `Assistant:MaxToolIterations` raised from 5 to 15: real chains observed in live
  validation (open, inspect, preview, confirm; search, enrich, create, print) regularly need
  six to ten rounds, and the old cap surfaced as a hard mid-flow error.
- `update_entity` now runs the ERP's own `ValidaActualizacao` during preview, so a save the
  ERP would refuse is refused before the user is asked to confirm it (parity with
  `create_entity`).
- Assistant guidance: once the user confirms a preview the write commits immediately (no
  repeated previews), and series report-map questions resolve via one query over
  `SeriesVendas` instead of window navigation.
- The AI turn loop (streaming, tool execution, transcript replay, cancellation) moved from
  `ChatAIViewModel` into a dedicated `ToolCallOrchestrator` service, unchanged in behavior.
- Dependency refresh: DocX 5.2.0, MiniExcel 1.44.1, PDFsharp 6.2.4, NLog 6.1.3, Sentry 6.6.0,
  Microsoft.Extensions 10.0.9, Dapper 2.1.79, Costura.Fody 6.2.0 (which now removes loose
  copies of embedded assemblies from the output — deploys must mirror the full build folder).

### Security

- Purged a committed strong-name key and legacy branding assets (`ReportEngine/*.snk`,
  `ReportEngine/*.ico`) from the entire git history (2026-07-18 rewrite; clones made before
  that date must be re-cloned). Assembly signing remains disabled; treat the old key as
  compromised. `.gitignore` excludes `*.snk`, `*.pem`, `*.p12`, `*.key`, `*.crt`, `*.cer`.
- Chat CSP no longer allows any CDN host; all scripts are local with enforced SRI.

### Fixed

- Opening a record that does not exist no longer reports success: the ERP's warning box was
  being counted as the record window. The warning text is now read, surfaced as the tool's
  error, and the box is closed automatically — including the successive warnings each failed
  drill-down route raises while the SDK call winds down, which previously stacked up and
  swallowed every later click.
- Synced the latest security and stability fixes that post-dated the Azure DevOps -> GitHub
  migration (telemetry sanitization, ERP backup/rollback hardening, path-traversal protection,
  WebView2 message hardening, thread safety, disposal/leak fixes, SQL safety, PDF export).
- Pending-items parity with the ERP "Consulta de Pendentes" (dynamic account/state filter),
  stratified truncation so entity-kind filters never show an empty table, and PdfSharp font
  resolution under the Primavera host.
