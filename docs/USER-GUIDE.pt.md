# Guia do utilizador do AITOOL

Para quem usa o assistente dentro do PRIMAVERA v10 todos os dias: vendas, compras,
stocks, contas correntes. A instalação está no [INSTALL.pt.md](../INSTALL.pt.md); o que o produto
é e como está construído, no [README](../README.pt.md).

Os exemplos são da DEMOV10, a empresa de demonstração da Cegid. Troque códigos como `SOFRIO`,
`F0003` ou `A0001` pelos da sua empresa.

**Os pedidos mais usados**

| Para | Escreva, por exemplo | Secção |
| --- | --- | --- |
| Saber o que se passa | *Quais os pendentes da SOFRIO?* | [2](#2-perguntar-pelos-seus-dados) |
| O PDF oficial de um documento | *Imprime a fatura FA C/4* | [2](#documentos-e-pdf) |
| Abrir um ecrã do ERP | *Abre o explorador de vendas* | [3](#3-abrir-qualquer-ecrã-pelo-nome) |
| Uma linha no editor aberto | *Põe uma linha de 3 A0002 a 250 €* | [4](#4-preencher-um-ecrã-por-escrito) |
| Um artigo com variantes | *Põe 2 do I0001 com DDR2-1024 e MT2200* | [4](#4-preencher-um-ecrã-por-escrito) |
| Um artigo com fórmula | *Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento* | [4](#4-preencher-um-ecrã-por-escrito) |
| Uma fatura ou proposta | *Faz uma fatura à SOFRIO com 2 A0002* | [5](#5-criar-documentos-e-fichas-sem-abrir-o-editor) |
| Lançar uma fatura de fornecedor | Largue o PDF ou a foto no chat | [5](#faturas-de-fornecedor-em-pdf-ou-foto) |
| Um recibo, pagamento ou encontro de contas | *Faz um recibo ao cliente SOFRIO de 100 euros* | [5](#recibos-pagamentos-e-encontros-de-contas) |
| Aprovar faturas para pagamento | *Aprova para pagamento as faturas do fornecedor F0003* | [5](#recibos-pagamentos-e-encontros-de-contas) |
| Distribuir um valor no editor de liquidações | *Põe 500 em valor a liquidar e distribui* | [5](#recibos-pagamentos-e-encontros-de-contas) |

O que grava espera sempre pelo seu clique no cartão ([secção 6](#6-o-cartão-de-confirmação)).
Se apareceu uma mensagem de erro, comece pela [secção 15](#15-problemas-frequentes).

---

## 1. Abrir

O friso do ERP tem um separador com o nome de quem forneceu a cópia (**BOLA LABS**, por exemplo) e, nele,
o botão **Assistente de IA**. O chat abre encostado à direita do ERP. O botão **Destacar janela**, no topo do chat, solta-o numa janela
própria; o mesmo botão volta a encostá-lo (`Ctrl+Shift+O`).

As fichas de cliente, de fornecedor e de artigo e as listas do ERP também têm um botão do
assistente. Aberto a partir de uma ficha, ele já a vê: basta perguntar *"qual o saldo deste cliente?"*.

### A primeira vez

O assistente precisa de um modelo de IA. O ecrã inicial mostra **Configurar o modelo**, que abre
as definições no separador **Modelo**:

1. Escolha o **Fornecedor de IA**: OpenAI, OpenRouter, Anthropic ou LM Studio, para um modelo
   que corre no seu computador ou na sua rede.
2. Cole a **Chave de API**. *Obter uma chave* abre a página do fornecedor. A chave fica cifrada
   neste computador e só segue para esse fornecedor. *Apagar chave* tira-a de lá. Um servidor local
   não precisa dela.
3. O **Endereço da API** já vem preenchido. Mude-o só para usar outro serviço compatível ou um
   servidor da empresa.
4. Escolha o **Modelo**. *Atualizar* lê a lista da sua conta.
5. Carregue em **Testar ligação**. O teste confirma a chave, o modelo e as ferramentas do ERP, e
   diz qual falhou.
6. Carregue em **Guardar**.

### O ecrã inicial

Uma conversa nova mostra o [resumo do dia](#resumo-do-dia) e cartões com pedidos prontos: *Análise
de vendas*, *Conta corrente*, *Stock*, *Documentos e PDF*, *Faturas recebidas*, *Navegar no ERP*. Os
que acabam em reticências, como *Criar com confirmação…*, só escrevem o início da frase: complete-a e
envie. Com uma ficha aberta no ERP, o cartão que lhe diz respeito vem primeiro.

### Escrever um pedido

- `Enter` envia, `Shift+Enter` muda de linha. Com a caixa vazia, `↑` traz os pedidos anteriores.
- `/` abre a lista de comandos ([secção 9](#9-comandos-e-atalhos)).
- `@` e duas letras procuram um cliente, um fornecedor ou um artigo e põem o código na mensagem.
- Pode escrever enquanto o assistente responde. O pedido fica *em fila* e segue quando a resposta
  acabar; **Não enviar** retira-o.
- `Esc` para a resposta. Nada foi gravado, mas o que já estava escrito numa janela aberta do ERP
  continua lá.

### As conversas

As conversas ficam guardadas na base de dados da empresa. `Ctrl+N` começa uma nova e `Ctrl+B` abre
a lista. Na lista pode:

- **procurar** pelo título ou pelo texto das mensagens;
- **fixar** uma conversa no topo com o alfinete;
- **mudar o nome** com o lápis;
- **eliminar** com a cruz, que pede confirmação.

Ficam guardadas sempre, a não ser que escolha um prazo em *Definições › Avançado › Histórico*: 1 ano,
6 meses, 3 meses ou 30 dias. O prazo conta a partir da última mensagem. Quando o assistente abre, as
que passaram do prazo são apagadas para sempre, na empresa que estiver aberta. As fixadas ficam em
qualquer caso, e o prazo só vale para as suas: as dos colegas não mudam.

Os supervisores (administradores, superadministradores e técnicos do ERP) têm na lista o
interruptor **Todos os utilizadores**. A conversa de outra pessoa abre só para leitura: a mensagem
seguinte começa uma conversa nova.

## 2. Perguntar pelos seus dados

Escreva a pergunta como a faria a um colega. A resposta vem dos dados do próprio ERP e,
quando o ERP tem uma consulta sua (os pendentes, por exemplo), dessa consulta.

| Escreve | Recebe |
| --- | --- |
| *Que pendentes tem o cliente SOFRIO?* | Os documentos pendentes, em cartões e numa tabela |
| *Quanto devo ao fornecedor F0003?* | O saldo e há quanto tempo está em dívida, por períodos |
| *Quanto vendemos do artigo A0001 desde 2019 e a que clientes?* | As vendas líquidas desse artigo, por cliente |
| *Vendas por mês de 2016* | Um gráfico e a tabela por trás dele |
| *Quais os 10 melhores clientes do ano passado?* | Um ranking com os totais |
| *Qual o stock do A0002 por armazém?* | O stock por armazém |
| *Qual o preço do A0002 para a SOFRIO, 10 unidades?* | O preço e o desconto que o ERP sugere. Sem cliente, o PVP1 |
| *Mostra-me as últimas faturas emitidas* | Os documentos, por tipo, cliente ou data |
| *Procura os clientes de Braga* | As fichas encontradas por nome, código, NIF ou localidade |
| *Mostra os dados deste cliente* | O que está na ficha aberta no ERP |
| *Que tipos de documento de venda existem?* | A lista da empresa, com o que cada um é |
| *Que séries tem a FA?* | As séries, a que está por omissão e a validade de cada uma |

Qualquer outra pergunta sobre os dados da empresa também serve. As vendas são sem IVA e já
descontam as notas de crédito.

### Tabelas, gráficos e diagramas

- **Menu da linha.** O botão direito do rato numa linha, ou `Enter` com a linha selecionada, abre as
  ações: abrir o documento no ERP, gerar o PDF, abrir a ficha, ver os pendentes. Nas listas de
  clientes e fornecedores há botões para o mesmo.
- **Filtrar.** Os resultados de uma consulta têm a caixa *Filtrar…* e páginas de 15 linhas. Nos
  pendentes pode filtrar por tipo de documento e escolher as colunas.
- **Excel** guarda a tabela num ficheiro, com valores e datas a sério. Nos resultados de uma
  consulta há também **Copiar**.
- **Gráficos.** Peça *"mostra num gráfico"*. Cada gráfico tem a tabela com os mesmos números. Com o
  gráfico selecionado, `←` e `→` passam de valor em valor.
- **Diagramas.** Peça, por exemplo, *"desenha o circuito de uma encomenda até ao recibo"*.

### Documentos e PDF

*Mostra a fatura FA C/1* mostra o cabeçalho e as linhas no chat, sem abrir o editor. Quando uma
resposta fala de um documento, o número é uma ligação: um clique mostra-o e o botão direito dá as
ações.

*Imprime a fatura FA C/4* gera o PDF com o mapa da série, ATCUD e QR. O cartão tem **Ver**,
**Imprimir** e **Guardar como**; em **Mais** pode abrir a pasta, copiar o caminho ou abrir o ficheiro
noutro programa. Se a série não tiver mapa no ERP, o cartão avisa que o PDF é uma folha de dados e
não o documento oficial.

### Debaixo de cada resposta

- **Sugestões.** Até três perguntas seguintes, que se enviam com um clique.
- **Copiar** e **Regenerar** (`Ctrl+Shift+R`), para copiar o texto ou pedir outra resposta.
- **Editar**, no seu último pedido, corrige-o e volta a enviá-lo.
- **Raciocínio.** Quando o modelo o mostra, fica numa linha que se abre e fecha.

### Resumo do dia

O ecrã inicial mostra o que está vencido de clientes e a fornecedores, os
artigos abaixo do stock mínimo, as séries de venda por omissão a terminar e as faturas de
fornecedor por tratar. Clique numa linha para pedir o detalhe. Estes números vão do ERP para o
ecrã e não seguem para o modelo de IA; só seguem os dados lidos para responder quando pergunta.
**Ocultar** desliga o resumo nesse posto e **Mostrar o resumo do dia** volta a ligá-lo.

### Origem dos dados

Por baixo de cada resposta feita com dados do ERP, **Origem dos dados** mostra o que foi lido,
com que filtros, quantas linhas e a consulta SQL, se houve uma. Compara também os valores
escritos na resposta com os dados lidos e indica os que o assistente calculou ou arredondou.
Só existe na conversa em curso: ao reabrir uma conversa antiga, os dados lidos já não estão lá.

### Sabe o que tem aberto

Cada mensagem leva a ficha aberta no ERP (um cliente, um fornecedor, um artigo) e a janela
da frente. *"Quanto deve este cliente?"* com a ficha de um cliente aberta não precisa de
código. O botão com o olho, no topo do chat, mostra o que o assistente vê e tem o interruptor
*Partilhar as janelas abertas* para o desligar.

### Pesquisar na web

*"Procura notícias sobre o preço do cobre"* ou *"procura leads de empresas de software em Braga"*:
o assistente pesquisa e mostra as fontes. Precisa de um fornecedor de pesquisa: cole a chave
dele em *Definições › Pesquisa web* e fica ligado ([secção 12](#12-definições)).

## 3. Abrir qualquer ecrã pelo nome

*"Abre o explorador de vendas"*, *"abre o editor de liquidações"*. O assistente procura a função
no friso do ERP, em todos os módulos que a empresa tem, e abre-a. Quando o botão do friso está à
vista, o cursor desliza até ele, para se ver o que está a ser clicado.

Também abre o que já existe:

| Escreve | Abre |
| --- | --- |
| *Abre a ficha do fornecedor F0003* | A ficha |
| *Abre a última fatura da SOFRIO e imprime-a* | O documento, e gera o PDF |
| *Abre os pendentes da SOFRIO* | A janela de pendentes |
| *Abre o extrato do fornecedor F0003* | A conta corrente |

Da primeira vez que uma expressão é usada, o cartão mostra para onde foi e pergunta **Era
isto** / **Não era isto**. A resposta fica guardada para todos os postos da empresa.

*"Fecha esta janela"* e *"fecha as janelas todas"* também funcionam. Se o ERP perguntar se quer
gravar, a resposta "Sim" passa pelo cartão.

## 4. Preencher um ecrã por escrito

Quem não pode usar o rato, ou prefere não o usar, conduz as janelas do ERP por texto. O que o
assistente escreve fica na janela, por gravar.

### Campos

- *"Que campos tem esta janela?"* lista os campos da janela da frente, separador a
  separador, com os valores atuais.
- *"Põe o cliente SOFRIO"* põe o cliente no campo de entidade do documento, confirma que o
  documento aceita esse tipo de entidade e lê o nome que o ERP mostra.
- *"Data de hoje e condição de pagamento a 45 dias"* preenche vários campos de uma vez.
  Expressões como "Fatura a 45 dias" passam aos códigos que as tabelas da empresa têm para
  elas; quando servem dois códigos, pergunta qual.
- *"Abre a lista de clientes no campo cliente"* abre a lista de escolha do ERP, como a tecla `F4`.

Os campos de separadores que não estão à vista são alcançados sem mudar de separador à mão.

### Documentos e linhas

- *"Abre uma encomenda de cliente nova para a SOFRIO"* abre o editor já com o tipo de documento e
  o cliente. Diga logo o tipo de documento: com o cliente e as linhas postos, já não se pode mudar.
- *"Uma linha do artigo A0002, quantidade 3, preço 250"* acrescenta uma linha ao documento, nos
  editores de vendas, compras e documentos internos. O ERP calcula-a como se a tivesse escrito.
- *"Põe 2 do processador Intel"*: um artigo pode ser dito pelo nome em vez do código. Quando servem
  vários, lista-os e pergunta em vez de escrever.
- *"Põe a linha 2 no armazém A2"*: nos documentos, o armazém é uma coluna de cada linha. *"Armazém
  2"* passa a A2 quando a empresa o tem.
- *"Põe 2 do I0001 com DDR2-1024 e MT2200 e 1 com DDR2-512 e MT2500"*: num artigo com
  dimensões, o assistente preenche a grelha de variantes do ERP e confirma-a. O documento fica
  com a linha agregadora do artigo e uma linha por variante. Sem dizer quais, pergunta; *"abre a
  grelha que eu escolho"* deixa-a aberta para si. Se cancelar a grelha, o ERP deixa a linha do
  artigo com quantidade 0: apague-a com o botão direito, em "Remove Linha".
- *"Põe 2 peças do A0005 com 1,5 de largura e 2 de comprimento"*: num artigo com fórmula, as
  medidas vão para a janela "Fórmula" do ERP e a linha fica com a quantidade que o ERP calcula.

### Exploradores

*"Abre o Explorador de vendas, filtra pelo cliente SOFRIO, atualiza e mostra-me os resultados"*
abre a janela, preenche as restrições, atualiza e traz as linhas para o chat.

### Avisos e janelas que bloqueiam

*"Lê o diálogo"* lê uma mensagem que o ERP abriu e diz o que faz cada resposta. Uma resposta que
grava, como "Sim" a "gravar as alterações?", vem num cartão de confirmação.

Quando o ERP abre uma janela que bloqueia o resto (a grelha de variantes, "Fórmula", "Números
de Série", um aviso), o assistente passa para uma janela própria no mesmo lugar e continua a
responder; volta ao painel quando essa janela fecha. Desliga-se em *Definições › Avançado ›
Comportamento*.

**O que nunca faz sozinho:** carregar num botão que grava, anula ou apaga. Gravar,
Confirmar, Anular, Apagar e afins passam pelo cartão de confirmação ([secção 6](#6-o-cartão-de-confirmação)).

## 5. Criar documentos e fichas sem abrir o editor

Nas escritas mais comuns o assistente vai diretamente ao motor de negócio do ERP. Nada é
escrito numa janela; o ERP valida exatamente como quando grava à mão, e a numeração é a do
ERP.

Numa empresa que não usava o AITOOL 2.27.0 ou anterior, isto é gratuito durante 90 dias e depois precisa
do AITOOL Pro. Os dias só contam depois de alguém carregar em **Começar os 90 dias**: o botão aparece por
cima da caixa de mensagem na primeira vez que um pedido precisa dele, e está também em *Definições ›
Licença*. Começam uma só vez e valem para toda a empresa ([Licenciamento](LICENSING.pt.md)).

| Escreve | Prepara |
| --- | --- |
| *Faz uma proposta à SOFRIO com 2 A0001* | Um documento de venda, com os preços e totais do ERP |
| *Faz uma devolução de 1 A0001 da fatura FA 2023/2* | Uma nota de crédito ligada à fatura |
| *Lança a fatura do fornecedor F0003, documento FT 2026/123, 5 A0002 a 300 euros* | Um documento de compra |
| *Regista na conta corrente do F0003 a nota de crédito 77, de 100 euros mais IVA* | Um documento de valores, sem artigos |
| *Transfere 3 B0001 do armazém A2 para o A1* | Uma transferência de stock, com o que fica em cada lado |
| *Dá saída de 1 A0001 do armazém A1, partiu-se* | Uma saída de stock, com o motivo nas observações |
| *Faz um recibo ao cliente SOFRIO de 100 euros* | Um recibo de cliente |
| *Recebe tudo o que o cliente MICROSOFTPOR deve* | Um recibo do saldo todo |
| *Paga 200 euros ao fornecedor F0001* | Um pagamento a fornecedor |
| *Faz um encontro de contas do cliente SOFRIO de 150 euros* | Uma compensação entre cliente e fornecedor |
| *Cria o cliente Exemplo Lda, NIF 999999990* | Uma ficha de cliente |
| *Muda o contribuinte do cliente SOFRIO para 999999990* | Uma alteração à ficha |
| *Cria o artigo AIT1018 'Cabo HDMI 2 m', unidade UN, IVA 23* | Uma ficha de artigo ou de serviço |
| *Muda o preço do artigo A0001 para 1050 euros e o stock mínimo para 12* | Uma alteração à ficha do artigo |
| *Cria uma série nova 2027 para as notas de crédito* | Uma série de venda |
| *Cria uma oportunidade de venda para a SOFRIO, implementação do ERP, 5000 euros* | Uma oportunidade no CRM |
| *Prepara um e-mail ao cliente SOFRIO com os pendentes vencidos* | Um rascunho, que nunca é enviado |

### Documentos de venda e de compra

- **Venda.** Pode indicar outra data, série ou moeda. Se o cliente passar o limite de crédito, o
  cartão avisa.
- **Nota de crédito ou devolução.** Diga a fatura de origem e o motivo, e credite tudo ou só
  algumas linhas.
- **Compra.** Faturas, encomendas, guias de receção e notas de crédito de fornecedor, com a data, o
  vencimento e o IVA de cada linha.
- **Números de série.** Se o artigo os usa, diga um por unidade: *"Faz uma fatura à SOFRIO com 1 A0004,
  número de série 9"*. Numa venda têm de estar em stock; numa compra são novos; numa nota de crédito, os que
  saíram na fatura. Se não os disser, o assistente mostra os que há e pergunta, sem escolher por si.
  Orçamentos e encomendas não mexem no stock e não os levam.
- **Conta corrente, sem artigos.** Para uma nota de crédito ou de débito só de valores. Se faltar o
  código de IVA, o assistente mostra os da empresa e pergunta.

### Entradas, saídas e transferências de stock

Para o que se conta, se parte ou muda de sítio. O que se compra a um fornecedor entra com o
documento de compra, e o que se entrega a um cliente sai com o de venda.

- **O que dizer.** O artigo, a quantidade e o armazém; numa transferência, também o de destino. Sem
  armazém, é usado o da ficha do artigo, e o cartão avisa. Numa entrada pode dizer o custo de cada
  unidade: a zero, o custo médio do artigo pode baixar.
- **O cartão** mostra, em cada linha, de onde sai ou onde entra e o stock desse sítio antes e depois.
- **Localização.** Sai da localização habitual do artigo, quando lá há que chegue. Se não há, e o artigo
  está noutras, o assistente mostra o que cada uma tem e pergunta.
- **Lote.** Se o artigo trabalha com lotes e não disser qual, mostra os que há e pergunta. Um lote novo
  cria-se na ficha do artigo.
- **Números de série.** Um por unidade: novos numa entrada, dos que estão em stock numa saída ou
  transferência. Os de uma linha têm de estar todos no mesmo sítio.
- **Stock que não chega.** Se a empresa não deixar o stock ficar negativo, o assistente diz o que há e
  não prepara o documento. Se deixar, o cartão avisa.
- **O que não faz.** Artigos sem movimento de stock ou feitos de componentes, e transferências que
  emitem documento de transporte ou deixam o stock em trânsito: essas fazem-se no editor do ERP.
- **Tipo e série.** Sem os dizer, usa ES para entradas, SS para saídas e o tipo de transferência da
  empresa, na série por omissão da data. Se a série não aceitar a data, mostra as que estão abertas.

### Fichas

- **Clientes e fornecedores.** Sem código, o assistente propõe um. Se o NIF já estiver noutra ficha,
  avisa.
- **Procurar pelo NIF.** *"Completa a ficha do cliente SOFRIO a partir do NIF dele"* consulta o VIES e
  o NIF.pt, diz de onde veio cada campo e compara com a ficha. Não grava nada: escolha o que quer
  mudar e peça a alteração.
- **Alterar um cliente ou fornecedor.** Muda o nome, o contribuinte, a morada, a localidade, o código postal, o país, o
  telefone e o e-mail. Só os campos que pedir, com o valor antigo e o novo no cartão.
- **Artigos.** Precisa da unidade e da taxa de IVA; se faltarem, pergunta. Pode indicar também a
  família e o preço de venda.
- **Alterar um artigo.** Descrição, família, subfamília, marca, modelo, código de barras, IVA, unidades de
  venda, compra, entrada e saída, peso, observações, inativo, PVP 1 a 6, e stock mínimo, máximo e de
  reposição (do artigo ou de um armazém). O cartão mostra o valor antigo e o novo. Num artigo com
  dimensões, o preço, o stock e o código de barras mudam-se em cada variante. O código e a unidade base
  não se mudam pelo assistente: para o código, o ERP tem a função *Alteração de Códigos*.

### Séries, oportunidades e e-mails

- **Séries de venda.** Criar, prolongar a validade ou reativar. Só para administradores e técnicos
  do ERP; aos outros, o assistente diz a quem pedir. Uma série nova tem de ser comunicada à AT
  antes do primeiro documento.
- **Oportunidades.** O cliente tem de existir. Sem data, a oportunidade termina daí a 90 dias.
- **E-mails.** O cartão diz *Rascunho · por rever*. **Abrir no e-mail** abre-o no seu programa de
  correio, onde o revê e envia; **Copiar** copia o texto.

### Faturas de fornecedor em PDF ou foto

É uma funcionalidade do AITOOL Pro: precisa de uma chave em **Definições › Licença** ([Licenciamento](LICENSING.pt.md)).

Largue o ficheiro no chat, cole uma imagem ou use o clipe junto à caixa de mensagem, até 10 de cada
vez. Um PDF com várias faturas (a conta da luz, um mês de portagens) dá um cartão por fatura, até 20
por ficheiro, cada um com as suas páginas.

| O que recebeu | O que acontece |
| --- | --- |
| PDF, ou fotografia em JPG, PNG, TIFF, HEIC (iPhone), WebP e outras, até 15 MB | Lê-se tal como está. Se o PDF pedir palavra-passe, o assistente pergunta-a; quando é o NIF da empresa, abre sozinho. O mesmo para Word e Excel |
| E-mail (`.eml`, `.msg`), ZIP ou ficheiro assinado (`.p7m`), até 30 MB | Cada documento lá de dentro dá um cartão. Com mais de 10 ficheiros, vão todos para a caixa de entrada. O que não abrir é dito pelo nome |
| Fatura eletrónica em XML (CIUS-PT, UBL, Peppol, Factur-X, ZUGFeRD) | Os valores vêm do próprio ficheiro, com as linhas. Se vier com o PDF, são um só documento |
| Word, Excel, LibreOffice, página web ou texto | Passa a páginas neste computador e lê-se como um PDF |

O assistente não vai buscar à internet as imagens ou páginas para que um ficheiro aponte. As
fotografias HEIC precisam das extensões de imagem da Microsoft Store; se faltarem, o aviso diz quais
são.

1. **O código QR lê-se logo**, no seu computador: fornecedor, número, data e totais.
2. **As linhas leem-se em três passos**, e cada um só entra quando o anterior não chega:
   - *Neste computador*, a partir do texto do PDF ou, numa digitalização, do reconhecimento de
     texto do Windows. Só conta quando soma o que diz o código QR, ao cêntimo. Sem custo e sem
     enviar nada: o cartão diz "Lido neste computador".
   - *Um modelo de IA* que vê a página. O assistente pergunta primeiro e diz para que fornecedor de
     IA segue. **Ler este documento** autoriza só esse; **Enviar sem perguntar** autoriza também os
     próximos, até mudar em *Definições › Documentos*. **Usar só o QR** prepara o documento com uma
     linha por taxa de IVA, sem enviar nada, nem ao assistente; pode mudar de ideias depois.
   - *Uma segunda opinião*, de outro modelo, quando as linhas não batem certo ou o primeiro não
     responde.
3. **As verificações aparecem no cartão.** Um ponto a confirmar não impede de continuar; um
   problema (já está no ERP, é de outra empresa, é um orçamento e não uma fatura, traz um IBAN que
   não é o da ficha do fornecedor) pede que diga que o viu. O preço é comparado com a última compra desse artigo ao mesmo fornecedor, e o
   vencimento com o prazo da ficha.
4. **Os artigos** são sugeridos pelo que já comprou a esse fornecedor. Aceite-os um a um ou com
   *Aceitar as N sugestões*, ou procure por código ou nome. Ao escolher um artigo, pode usá-lo
   também nas outras linhas por confirmar.
5. **Preparar no ERP** mostra o documento de compra com os totais do ERP, ao lado do total da
   fatura. Só *Gravar documento* grava, e o ficheiro original fica anexado ao documento.

**Corrigir no cartão.** Escreva por cima de um valor para o mudar. Numa linha, *Editar* mostra a
descrição, a quantidade, o preço, o desconto e o IVA, e o botão *Retirar linha*. Pode também
*Acrescentar linha*, mudar o tipo de documento e lançar *uma linha por taxa de IVA* em vez das linhas
do fornecedor. Carregue na página para a ver em grande: `+` e `-`, ou `Ctrl` com a roda do rato,
mudam o tamanho, `PageUp` e `PageDown` mudam de página, `Esc` fecha.

**O fornecedor.** É encontrado pelo NIF. Se não se ler, ou se houver duas fichas com o mesmo, escolha
em *Fornecedor no ERP*. Se não tiver ficha, **Criar fornecedor** prepara-a com o que vem na fatura e
espera pelo seu clique.

**Por escrito** também pode pedir: *"O que falta nesta fatura?"*, *"Põe o artigo A0001 na linha 2"*,
*"Acrescenta uma linha de portes de 12 euros"*, *"O fornecedor é o F0003"*. Um documento que ficou só
neste computador não é mostrado ao assistente; *Deixar o assistente ver* muda isso. O mesmo
vale quando um fornecedor lê o documento e a conversa usa outro: autorizar um não é autorizar o outro.

**Outros casos.** Uma fatura noutra moeda vai para o ERP nessa moeda, ao câmbio que o ERP tem para a
data; o cartão de confirmação mostra-o. Num documento lido neste computador, *Ler também com…* pede a
leitura ao modelo. Se já mudou linhas à mão, uma nova leitura pergunta primeiro. Se o documento for
anulado no ERP depois de lançado, *Voltar a lançar* reabre-o.

**A caixa de entrada da equipa.** Cada documento que anexa fica guardado na base de dados da
empresa, com o que já confirmou. Fecha o ERP, volta amanhã, e está lá. Os colegas que usam o
assistente nessa empresa veem a mesma lista. Se a licença acabar, a caixa continua a abrir com o que lá
está, incluindo os documentos já lançados; o que para é ler documentos novos.

- Abre com o botão da caixa no topo do chat, com `Ctrl+I` ou com `/entrada`. O número no botão diz
  quantos documentos estão por tratar.
- A lista tem três grupos: *Prontas a lançar*, *Falta confirmar* (com o problema ou o que falta) e
  *Por ler*. Em cada um, o que vence primeiro está no topo. A caixa de procura aceita fornecedor,
  número ou valor. Com o teclado, `↑` e `↓` percorrem a lista e `Delete` retira o documento.
- Carregue num documento para o abrir no chat, tal como ficou. *Deixar para depois* fecha o cartão
  sem perder nada.
- Se um colega o tiver aberto, a lista diz quem. *Assumir* passa-o para si: o cartão fecha-se no
  posto dele e continua no seu. Enquanto ele está a gravar no ERP, não se pode assumir. Se o
  posto dele se desligou, o documento fica livre ao fim de 10 minutos.
- Largue ficheiros em cima da caixa, até 30 de cada vez, para os guardar sem abrir cartões. *Ler os
  N* pede ao modelo que leia os que esperam, e diz antes para onde seguem as páginas.
- Depois de gravar, *Seguinte na caixa* abre o próximo.
- *Retirar* tira o documento da lista; em *Tratadas* pode *Repor* durante 30 dias. O que foi lançado
  fica lá 90 dias, com o documento do ERP a um clique.
- O mesmo ficheiro não entra duas vezes: abre o que já lá está. A mesma fatura noutro ficheiro é
  avisada no cartão.
- Por escrito: *"O que há na caixa de entrada?"*, *"Mostra na caixa as faturas da Papelaria"*.

Para não guardar nada, desligue *Guardar os documentos recebidos* em *Definições › Documentos*.

**Escolher quem lê.** Em *Definições › Documentos*, *Mudar* mostra os fornecedores (o da conversa,
OpenRouter, Mistral, Google Gemini, OpenAI, Anthropic, Ollama, LM Studio ou outro servidor) e a
lista dos modelos que leem imagens, com o preço por 100 documentos. Os que testámos vêm primeiro,
com quantas de 18 faturas inventadas leram sem um erro. *Testar leitura* experimenta a sua escolha
com uma fatura de exemplo.

| Se quer | Escolha |
| --- | --- |
| Que nada saia da empresa | *Nunca enviar*, ou um modelo no Ollama ou no LM Studio. Os modelos que cabem num computador comum erram mais nas linhas; as contas do cartão dizem quando |
| O melhor preço e rapidez | O modelo marcado *Recomendado* |
| Mais segurança em documentos difíceis | Um segundo modelo, de outra família, em *Segunda opinião* |

**Quando algo não corre como espera**

| O que vê | O que fazer |
| --- | --- |
| *As linhas não somam a base do documento* | Compare com a página ao lado, corrija a linha, ou peça uma segunda opinião |
| *A página e o código QR não dizem o mesmo* | O código manda. Se a diferença for nos valores, confirme com o fornecedor: a página pode ter sido alterada |
| *Sem código QR legível* | Numa fatura portuguesa, peça o PDF original. Numa estrangeira é normal |
| *O IBAN não é o da ficha do fornecedor* | Telefone ao fornecedor, para um número que já tinha, antes de pagar. O documento espera em *Falta confirmar* até marcar *Vi o problema*. Se a conta nova estiver certa, mude-a na ficha do fornecedor e volte a abrir o documento na caixa. Num débito direto o IBAN pode ser o da sua empresa |
| *Este documento já está no ERP* | Já foi lançado; o cartão diz com que número. Retire-o |
| *Falta saber que fornecedor é no ERP* | Escolha a ficha ou carregue em *Criar fornecedor* |
| *O ERP não respondeu* | Carregue em *Verificar de novo* |
| *A caixa de entrada não está disponível* | Falta criar duas tabelas na base de dados da empresa. A mensagem diz o que pedir a quem a gere. Até lá, o documento existe enquanto a conversa está aberta |
| *… ficou com este documento* | Um colega continua com ele. Se foi engano, abra-o na caixa e carregue em *Assumir* |
| *Formato não suportado* | O ficheiro não é um documento que se leia aqui, mesmo que o nome o diga. Peça-o em PDF |
| *Está danificado* | O ficheiro chegou cortado. Peça-o de novo a quem o enviou |

### Recibos, pagamentos e encontros de contas

- Com um valor, liquidam-se primeiro as dívidas mais antigas, a última em parte. As notas de
  crédito e adiantamentos ficam em aberto, a não ser que os indique; o cartão diz quanto ficou de
  fora.
- Sem valor, liquida-se o saldo todo, notas de crédito incluídas.
- Um encontro de contas usa o fornecedor associado ao cliente na ficha ou, se não houver, o
  fornecedor com o mesmo NIF. Também pode indicar o fornecedor.
- Um documento pode estar pendente mas num estado que o ERP não deixa liquidar, como uma fatura de
  fornecedor à espera de aprovação. O assistente diz qual é o estado e que documento o muda.
- *"Aprova para pagamento as faturas do fornecedor F0003"* grava a aprovação (o documento APR do
  ERP) a partir do cartão: as faturas passam de "Aguarda Aprovação" a "Aprovada" e nada é
  pago; o pagamento é o passo seguinte, com o seu próprio cartão.
- No editor de liquidações (Contas Correntes), *"põe 500 em valor a liquidar e distribui"*
  preenche o Valor Entregue do separador Distribuição Automática e carrega em Distribuir:
  o ERP reparte o valor pelos pendentes mais antigos sem gravar nada; só o Confirmar grava,
  e esse passa pelo cartão.
- Quando a ficha não tem modo de pagamento e o ERP o exige, usa-se o mais usado nesses documentos, e
  o cartão di-lo.

## 6. O cartão de confirmação

Cada escrita é mostrada antes de acontecer, num cartão com:

- o tipo de documento e a série, a entidade e o nome;
- cada linha, ou cada documento liquidado, com o valor que vai ser liquidado;
- os totais do próprio ERP: mercadoria, descontos, IVA, retenção na fonte, total, ou o valor
  compensado num encontro de contas;
- os avisos, a âmbar: uma escolha por omissão da ferramenta, um crédito que ficou em aberto,
  um campo que o ERP preencheu;
- as linhas que o ERP acrescenta sozinho (um artigo associado, uma taxa), listadas antes de
  gravar.

A gravação corre quando carrega no botão do cartão e em mais nada. Escrever "sim" no chat
não grava. **Não gravar** cancela.

| O cartão diz | Quer dizer |
| --- | --- |
| *Aguarda o seu clique* | Nada foi gravado. Tem 15 minutos |
| *A gravar* | O ERP está a trabalhar. Espere |
| *Gravado* | Está no ERP, com o número que ele deu |
| *Não gravado* | O ERP recusou, e o cartão diz porquê. Corrija e tente de novo |
| *Botão premido no ERP* | Só nos cartões que carregam num botão de uma janela. Confirme nela o resultado |
| *Não executado* | O botão da janela não foi carregado, e o cartão diz porquê. Peça de novo |
| *Cancelado* | Nada foi gravado |
| *Expirou* | Passaram 15 minutos. Peça de novo |
| *À espera do ERP* | O ERP ainda não acabou, ou abriu uma pergunta. Responda-lhe lá; o cartão muda quando o ERP acabar. Se disser que a ligação caiu, procure o documento no ERP antes de pedir outra vez |
| *Mudou no ERP* | Alguém mexeu no ERP entretanto. Nada foi gravado, e um cartão novo mostra os valores de agora |

Começar outra conversa, ou editar e regenerar o último pedido, cancela os cartões à espera.

Cada gravação, recusa e falha fica registada na base de dados da empresa (tabela `AI_AuditLog`), com
o utilizador, a ferramenta e o resultado. `/auditoria` mostra as suas; os supervisores veem as de
todos com `/auditoria todos`.

## 7. O que faz sozinho

- **Vários passos de uma vez.** *"Abre o editor de compras para o F0003 com uma linha do
  A0002"* é um pedido só. Os passos correm seguidos e param no primeiro que falhe ou que precise da
  sua confirmação.
- **Mostra o que está a fazer.** Uma linha diz o passo em curso e, no fim, quantos foram e quanto
  demoraram. Clique para ver cada um; o alfinete deixa-os sempre abertos.
- **Aprende os pedidos que se repetem.** A partir da terceira vez sem erros, um pedido corre
  diretamente, sem pedir o plano ao modelo de IA: o mesmo tipo de pedido com outros valores (outro
  cliente, outro artigo) demora segundos. Só aprende o que consulta ou abre: um pedido que acaba num
  cartão de confirmação nunca fica aprendido. Ver [Receitas](#receitas).
- **Aprende a maneira de falar da empresa.** "NIF" para Contribuinte, "plafond" para Limite
  de crédito, "editor de liquidações" para Pagamentos e Recebimentos → Operações. Aprende com
  os valores que o ERP guardou, com as correções e com as suas respostas nos cartões, e
  partilha isso com todos os postos pela base de dados da empresa. O que rejeita não volta a
  ser proposto. Um administrador ou técnico do ERP pode apagar tudo em *Definições › Decisões
  rápidas › Esquecer o que aprendeu*.
- **Escolhe por omissão o que faz sentido e di-lo.** Um tipo de fatura de compra quando não
  se indica nenhum (o que a empresa mais usa), a série por omissão para hoje, uma condição ou
  modo de pagamento quando a ficha não os tem. Cada escolha é um aviso no cartão.
- **Avisa quando está lento.** Um passo demorado mostra de que está à espera; um modelo que
  não responde em 30 segundos é repetido uma vez.
- **Mantém o modelo de IA honesto.** Quando um modelo diz que fez alguma coisa no ERP sem ter
  chamado uma ferramenta, o assistente volta a pedir-lhe com a ferramenta obrigatória, e avisa se
  ele insistir.

## 8. Escolher o modelo de IA

Serve qualquer modelo com chamada de ferramentas; a diferença está na rapidez, no custo e
em quantas vezes precisa de ajuda ([secção 7](#7-o-que-faz-sozinho)). Na nossa bancada de 2026-10-18
(os mesmos nove pedidos, ERP real):

| Resultado | Modelos |
| --- | --- |
| Excelente | gpt-oss-120b, MiniMax M3, Nemotron 3.5 Lightning, Claude Haiku 5.5, Mistral Small, GPT-6 Luna |
| Bom | GPT-5.6 Sol (mais lento e mais caro), GLM, DeepSeek, Gemini Flash, Qwen3 14B, Kimi K3 |
| Funciona com ajuda | Llama 4 Maverick |
| Não recomendado | modelos muito pequenos sem chamada de ferramentas |

**Mudar de modelo.** Clique no nome do modelo, no topo do chat. Na lista, *sem ferramentas* marca os
modelos que conversam mas não consultam nem abrem nada no ERP. *Contexto curto* marca os que podem
falhar em conversas longas.

**Raciocínio.** Junto à caixa de mensagem, escolhe entre responder depressa e pensar mais
(`Ctrl+Shift+E` abre a escolha, `←` e `→` mudam-na). Só aparece nos modelos que raciocinam.

**Custo e contexto.** O contador ao lado mostra os tokens. Clique nele para ver quanto do contexto
está ocupado, os pedidos feitos e o custo estimado, por modelo.

**Compactar.** O contexto é o que o modelo consegue ler de uma vez. Quando uma conversa o enche, o
assistente avisa. **Compactar conversa**, no mesmo painel, ou `/compactar`, resume as mensagens
antigas e liberta espaço; a conversa continua com esse resumo.

### Um modelo local com o LM Studio

O [LM Studio](https://lmstudio.ai) corre modelos de IA no seu computador ou num servidor da empresa. A
conversa e o que o assistente lê no ERP não vão para um serviço de IA na internet. A pesquisa web e as
decisões rápidas, se as ligar, continuam a usar os serviços delas.

1. No LM Studio, descarregue um modelo com o símbolo de um martelo: são os que trabalham melhor com as
   ferramentas do ERP.
2. Carregue o modelo com um contexto (*Context Length*) de 48 000 tokens ou mais. As ferramentas do ERP
   ocupam cerca de 22 000; com menos, as conversas longas podem falhar.
3. No separador *Developer*, ligue *Start server*. Se o LM Studio estiver noutro computador, ligue
   também *Serve on Local Network*.
4. No chat, em *Definições › Modelo*, escolha **LM Studio**. Não precisa de chave. O *Endereço da API* é
   `http://localhost:1234`; para outro computador, ponha o nome ou o IP dele em vez de `localhost`.
5. Carregue em *Atualizar*, escolha o modelo, faça *Testar ligação* e carregue em **Guardar**.

Um modelo que cabe num computador comum é mais lento e erra mais do que os da tabela acima.

## 9. Comandos e atalhos

Escreva `/` para ver a lista. As setas escolhem, `Enter` ou `Tab` executa, `Esc` fecha.

| Comando | O que faz |
| --- | --- |
| `/novo` | Conversa nova |
| `/limpar` | Limpa o ecrã, depois de confirmar. A conversa anterior continua na lista |
| `/exportar` | Guarda a conversa em Markdown, HTML ou texto |
| `/config` | Abre as definições |
| `/entrada` | Abre a caixa de entrada: faturas de fornecedor por tratar, partilhadas pela equipa |
| `/auditoria [N]` | O que o assistente gravou por si: as últimas 20 ações, ou até 200 |
| `/auditoria todos [N]` | As ações de todos (supervisores) |
| `/compactar` | Resume uma conversa longa para libertar contexto |
| `/skills` | As skills da empresa. `/skills recarregar` volta a ler as pastas |
| `/receitas` | Os pedidos que aprendeu a fazer diretamente ([secção 14](#receitas)) |
| `/tutorial` | Abre o painel *Aprender*: lições curtas e este manual |
| `/ajuda` | Comandos, atalhos e exemplos |

| Atalho | O que faz |
| --- | --- |
| `Enter` ou `Ctrl+Enter` | Envia |
| `Shift+Enter` | Nova linha |
| `↑` `↓` | Traz os pedidos já enviados |
| `Esc` | Para a resposta |
| `Ctrl+N` | Conversa nova |
| `Ctrl+B` | Conversas anteriores |
| `Ctrl+I` | Caixa de entrada |
| `Ctrl+E` | Exportar a conversa |
| `Ctrl+,` | Definições |
| `Ctrl+/` ou `Ctrl+L` | Volta à caixa de mensagem |
| `Ctrl+Shift+R` | Pede outra resposta |
| `Ctrl+Shift+E` | Esforço de raciocínio |
| `Ctrl+Shift+K` | Limpar a conversa |
| `Ctrl+Shift+O` | Solta ou encosta o chat |
| `Ctrl+Shift+T` | Tema claro, escuro ou o do Windows |
| `F1` | Ajuda |

O menu **…** junto à caixa de mensagem também tem *Nova conversa*, *Exportar conversa*,
*Aprender* (as lições e este manual) e *Limpar conversa*.

## 10. Quando alguma coisa corre mal

- **O cartão de erro** diz o que falhou e tem **Tentar novamente** ou **Abrir definições**. Traz uma
  referência como **ref. T-1a2b**: indique-a ao apoio.
- **O pacote de apoio** gera-se em *Definições › Avançado › Diagnóstico › Exportar pacote de apoio*. É
  um ZIP com um relatório e sete dias de registos, sem chaves nem palavras-passe. Os registos podem
  ter nomes de clientes e de artigos: reveja-os antes de enviar.
- **Uma janela que não responde** tem normalmente um diálogo do ERP aberto por trás. Responda-lhe no
  ERP e volte a pedir.
- **Uma expressão que foi parar ao sítio errado:** responda **Não era isto** no cartão. Não volta
  a ser proposta.
- **A ligação ao modelo** testa-se em *Definições › Modelo › Testar ligação*.

Para quem dá apoio, em *Definições › Avançado › Diagnóstico*:

| Opção | Para que serve |
| --- | --- |
| *Mostrar as instruções do assistente* | Ver na conversa as instruções que o modelo recebe |
| *Blocos técnicos das ferramentas* | Ver os argumentos e o resultado de cada ferramenta |
| *Registos detalhados (24 h)* (supervisores) | Registar tudo durante um dia. Desliga-se sozinho |
| *Últimos avisos e erros* (supervisores) | Encontrar a referência do cartão de erro |
| *Recarregar configuração* | Voltar a ler os ficheiros de configuração mudados à mão |

A secção *Programador* do separador *Avançado*, com o *Modo de depuração*, só aparece em instalações de desenvolvimento.

As mensagens mais comuns e o que fazer estão na [secção 15](#15-problemas-frequentes).

## 11. Limites que convém saber

- Não aplica as permissões por utilizador do PRIMAVERA ao que lê; ver
  [Segurança e privacidade](SECURITY-AND-PRIVACY.pt.md).
- Nunca anula nem apaga documentos sozinho, e não tem ferramenta para isso.
- O Explorador de vendas não tem restrição por artigo: as vendas de um artigo são
  respondidas a partir dos dados, não nessa janela.
- Letras e remessas bancárias fazem-se no ERP; o assistente explica quando um documento
  está à espera de uma delas.
- Os números de série vão nos documentos pedidos no chat. O cartão de uma fatura lida de um ficheiro não
  tem onde os escrever, e uma linha que o ERP junta sozinho (um artigo associado) não os pode pedir: esses
  documentos fazem-se no editor do ERP.
- Um modelo de IA pode errar. Confirme os valores em *Origem dos dados* e no cartão antes de gravar.

## 12. Definições

Abrem com `Ctrl+,` ou com a roda dentada no topo do chat. Em *Modelo*, *Ferramentas*, *Exportação* e
*Avançado*, carregue em **Guardar**. Nos outros separadores, cada mudança fica logo guardada, tal
como a chave de API, e o botão é **Fechar**. Se fechar com alterações por guardar, o assistente
pergunta primeiro e diz em que separador estão.

Com o painel estreito, os separadores passam a uma lista no topo.

| Separador | O que lá muda |
| --- | --- |
| **Modelo** | O fornecedor, a chave, o modelo e o raciocínio. Em *Estilo das respostas*, escolha entre *Preciso*, *Equilibrado* e *Criativo*; a temperatura e os parâmetros avançados são para afinar à mão |
| **Ferramentas** | O que o assistente pode usar, em linguagem corrente. O que desligar deixa de estar disponível. Por exemplo, desligue o grupo *Escrita no ERP* para ele só consultar |
| **Permissões** | O que cada pessoa pode fazer com o assistente ([secção 13](#13-permissões)) |
| **Pesquisa web** | Os fornecedores de pesquisa (Tavily, Brave, Serper, Exa, SearXNG ou a pesquisa do próprio modelo), as chaves, e se correm todos ao mesmo tempo ou por ordem |
| **Decisões rápidas** | O Jev, um modelo pequeno que ajuda a encontrar ecrãs, campos e avisos quando os nomes não batem certo. Nunca autoriza gravações. Ligado, envia para os Estados Unidos os nomes das janelas, dos campos e dos botões e o texto dos avisos do ERP, mas não os valores escritos nos campos. É também aqui que se vê e apaga o que o assistente aprendeu |
| **Documentos** | Quem lê as faturas de fornecedor, se as páginas podem sair do computador e se os documentos ficam na caixa de entrada ([secção 5](#faturas-de-fornecedor-em-pdf-ou-foto)) |
| **Skills** | Criar, ligar, desligar e recarregar skills ([secção 14](#14-skills-e-receitas)) |
| **Exportação** | A pasta, o formato e se o ficheiro abre depois de exportar |
| **Licença** | Como está esta empresa: gratuita, com os 90 dias por começar, em experiência com os dias que faltam, ou com uma chave e a data dela. É aqui que pede uma chave e a cola ([Licenciamento](LICENSING.pt.md)) |
| **Avançado** | O resto: ver abaixo |

Em **Avançado**:

- **Tamanho máximo da resposta.** Deixe vazio para o assistente escolher. Uma resposta que chegue ao
  limite fica cortada, e o chat avisa.
- **Passos de ferramentas por resposta.** Suba-o se os pedidos longos ficarem a meio.
- **Resposta em tempo real.** Desligue-a se a rede da empresa cortar as respostas.
- **Instruções personalizadas.** Um texto seu que acompanha todos os pedidos, como *"Trata-me por
  você e mostra os valores sem cêntimos"*. *Ver as instruções completas* mostra as instruções de origem, que
  continuam a contar.
- **Histórico.** Durante quanto tempo ficam as suas conversas: sempre, 1 ano, 6 meses, 3 meses ou 30
  dias. O registo das gravações no ERP não é apagado.
- **Diagnóstico.** Ver a [secção 10](#10-quando-alguma-coisa-corre-mal).

O tema muda-se no botão do topo do chat ou com `Ctrl+Shift+T`.

## 13. Permissões

Um supervisor do ERP decide o que cada pessoa pode fazer com o assistente, em *Definições ›
Permissões*. Enquanto ninguém definir uma permissão, tudo é permitido menos os **Dados de recursos
humanos**, que começam bloqueados para todos, também para os supervisores.

1. Em **Para quem**, escolha todos, um perfil do ERP ou um utilizador.
2. Em cada linha escolha **Permitido**, **Bloqueado** ou **Segue o geral**. A linha diz qual é o
   resultado, de onde vem, quem escolheu e quando.

- A escolha do utilizador conta mais do que a do perfil, e a do perfil mais do que a de todos.
  Quando dois perfis do mesmo utilizador não concordam, fica bloqueado.
- São treze permissões: documentos de venda; compras e conta corrente; entradas, saídas e
  transferências de stock; recibos, pagamentos e encontros; fichas, artigos, séries e oportunidades;
  preencher e clicar em janelas do ERP; abrir fichas e funções; consultas livres à base de dados;
  caixa de entrada de documentos; imprimir, exportar e e-mail; dados de recursos humanos; enviar
  páginas a um modelo na internet; e pesquisa na internet.
- O stock tem permissão própria: quem trata do armazém não precisa da de compras nem da de vendas,
  e quem lança compras não fica, por isso, a poder acertar o stock.
- Cada escolha fica guardada de imediato, para a empresa que está aberta, e chega aos outros
  computadores em menos de um minuto. Uma gravação que já esteja num cartão de confirmação volta a
  ser verificada quando carrega no botão do cartão.
- O que está bloqueado também fica bloqueado nas janelas do ERP: sem permissão para documentos de
  venda, o assistente também não preenche o editor de vendas.
- Sem **Dados de recursos humanos** o assistente não consulta pessoal, salários, faltas nem férias, não
  diz o que está pendente na conta de um funcionário, e não lê nem preenche as janelas de recursos
  humanos, mesmo que tenha uma aberta. O utilizador continua a usar essas janelas. A recusa diz que um
  supervisor pode dar acesso.
- Há tabelas de outros módulos que também dizem que funcionário fez alguma coisa (um técnico, um
  operador de máquina). Uma consulta livre que as leia também é recusada.
- Só um administrador, super administrador ou técnico do ERP pode mudar permissões, e pode sempre
  tudo, menos usar dados de recursos humanos: tem de os permitir para si no mesmo separador. Os outros veem as suas, sem as poder mudar.
- Estas permissões são sobre o assistente. O que o utilizador faz diretamente no ERP continua a
  depender só das permissões do ERP.
- Se as permissões não puderem ser lidas, param as gravações, o preenchimento de janelas e o envio
  de páginas para a internet até voltarem a ler-se, e param também os dados de recursos humanos. O assistente diz porquê. No resto valem as
  últimas permissões lidas neste computador. Se ainda nenhuma foi lida, tudo o que está na lista
  fica bloqueado.

## 14. Skills e receitas

### Skills

Uma skill é um procedimento da empresa escrito num ficheiro de texto: que passos seguir, por que
ordem, o que confirmar. O assistente segue-a quando o pedido corresponde. Vêm cinco incluídas:

| Peça | O que recebe |
| --- | --- |
| *"Prepara as cobranças da semana"* | Quem deve, quanto e há quanto tempo, por quem começar e um rascunho de e-mail para cada cliente que escolher |
| *"Que artigos estão em rutura de stock?"* | O que está abaixo do mínimo, quanto encomendar e a encomenda ao fornecedor habitual pronta a confirmar |
| *"Que encomendas por entregar temos?"* | As encomendas de clientes abertas, os dias de atraso e se há stock |
| *"O que falta para o fecho do mês?"* | Documentos por faturar, compras sem fatura, pendentes vencidos, séries a terminar e números em falta. É só uma lista |
| *"Procura-me leads de empresas de software em Braga"* | Empresas, uma ficha de cliente, uma oportunidade e um rascunho de e-mail |

Para criar uma:

1. Em *Definições › Skills*, carregue em **Nova skill** e dê-lhe um nome curto, como `controlo-de-caixa`.
2. No ficheiro que se abre, escreva o que ela faz e os passos, por palavras suas.
3. Guarde o ficheiro e carregue em **Recarregar**.

*Abrir a minha pasta* mostra as suas skills. Os supervisores têm também *Abrir pasta partilhada*, com
as que todos os postos usam. Uma skill não corre código e não contorna o cartão de confirmação. O
formato completo está em [Skills](SKILLS.pt.md).

### Receitas

Uma receita é um pedido que o assistente aprendeu a fazer sem planear, ao terceiro uso sem erros. Só
são guardados pedidos que consultam ou abrem janelas; os que pedem confirmação ficam de fora.

| Comando | O que faz |
| --- | --- |
| `/receitas` | Mostra as que existem, numeradas, com os usos de cada uma |
| `/receitas apagar 2` | Esquece a número 2 |
| `/receitas skill 2 explorador-por-cliente` | Transforma a número 2 numa skill, para a poder editar e partilhar |

## 15. Problemas frequentes

### O assistente não responde

| O que aparece | O que fazer |
| --- | --- |
| *Falta configurar a chave de API* | Abra *Definições › Modelo* e cole a chave |
| *Chave de API inválida ou do fornecedor errado* | Confirme que a chave é do fornecedor escolhido. Uma chave `sk-or-` é da OpenRouter, não da OpenAI |
| *Sem saldo/quota no fornecedor de IA* ou *O saldo da conta … não chega* | Carregue a conta no site do fornecedor ou escolha um modelo mais barato |
| *Limite de pedidos atingido no fornecedor* | Espere uns segundos e carregue em *Tentar novamente* |
| *Não foi possível ligar ao fornecedor de IA* | Veja a ligação à internet. Num servidor local, confirme que está ligado e que o *Endereço da API* está certo |
| *O fornecedor não respondeu em … s* | Tente de novo. Se for sempre assim, desligue *Resposta em tempo real* em *Definições › Avançado* |
| *O modelo devolveu uma resposta vazia* ou *O modelo pensou mas não chegou a responder* | Escreva o pedido de outra forma ou mude de modelo |
| *Resposta inválida do fornecedor* | O modelo pode já não existir. Escolha outro em *Definições › Modelo* |
| *O fornecedor recusou o pedido (HTTP …)* | Leia o motivo a seguir. Se fala do modelo ou do tamanho, mude de modelo ou comece uma conversa nova |
| *Abra uma empresa no Primavera antes de usar o assistente* | Abra a empresa e volte a pedir |

### O pedido ficou a meio

| O que aparece | O que fazer |
| --- | --- |
| *Sem automação do ERP com este modelo* | O modelo não usa ferramentas. Escolha outro no topo do chat |
| *Limite de passos de ferramentas atingido* | Escreva *"continua"*, ou suba o limite em *Definições › Avançado* |
| *O ERP tem um diálogo aberto* | Responda ao diálogo no ERP |
| Uma resposta sem números, ou que não abriu nada | Pode ter desligado essa ferramenta. Veja *Definições › Ferramentas* |

### O documento não foi gravado

| O que aparece | O que fazer |
| --- | --- |
| *Expirou: peça de novo* | O cartão vale 15 minutos. Repita o pedido |
| *Não gravado* | O texto por baixo é o motivo do ERP. Corrija-o e carregue de novo no botão |
| *Ler faturas de fornecedor faz parte do AITOOL Pro* | Falta uma chave ativa para esta empresa. Cole-a em *Definições › Licença* |
| *Para criar ou alterar fichas e documentos, comece primeiro os 90 dias grátis desta empresa* | Ainda ninguém começou os 90 dias desta empresa. Carregue em **Começar os 90 dias** por cima da caixa de mensagem e repita o pedido |
| *Só quem pode criar fichas ou documentos com o assistente começa os 90 dias* | As suas permissões não o deixam criar nada com o assistente. Fale com um supervisor do ERP |
| *Não foi possível guardar o início na base de dados desta empresa* | Nenhum dia conta. Quem gere a base de dados tem de executar o `AI_Schema.sql` e dar ao login do ERP os direitos que lá estão. O ficheiro está em `SG100\Config\EV\Extensions\AITOOL\sql` (`LE` ou `LP` em vez de `EV`, conforme a edição) |
| *Criar ou alterar fichas e documentos precisa agora do AITOOL Pro* | Os 90 dias ou a licença desta empresa terminaram. Peça uma chave em *Definições › Licença*. Até lá, peça ao assistente que preencha a janela do ERP e grave-a o utilizador |
| *À espera do ERP* | Veja se o ERP tem uma janela aberta e responda-lhe. O cartão diz depois se ficou gravado; não repita o pedido |
| *Aguarde o fim da resposta para confirmar* | O assistente ainda está a responder. Espere que acabe |
| *não tem série por omissão* | Diga a série no pedido: *"na série 2026"* |
| *A série … não aceita documentos em …* | A série acabou ou ainda não começou. Diga outra, ou peça a um administrador que a prolongue |
| *A série … tem N documento(s) sem assinatura* | O ERP não aceita documentos novos nessa série. Fale com o técnico do ERP |
| *O artigo … usa números de série e a linha não…* | Responda com os números, um por unidade. Para os ver, pergunte pelo stock do artigo |

### Ficheiros e histórico

| O que aparece | O que fazer |
| --- | --- |
| *Este PDF é uma folha de dados* | A série não tem mapa atribuído no ERP, ou falta o ficheiro do mapa. Peça a quem gere o ERP que o atribua |
| *Não foi possível guardar o ficheiro* | Se estiver aberto no Excel, feche-o e tente de novo |
| *Sem permissão para guardar nessa pasta* | Escolha outra pasta |
| *O histórico desta conversa não vai ser guardado* (DB_002) | O chat funciona na mesma. Peça ao administrador da base de dados que execute o `AI_Schema.sql`, que está em `SG100\Config\EV\Extensions\AITOOL\sql` (`LE` ou `LP` em vez de `EV`, conforme a edição) |
| *Os componentes de formatação do chat não carregaram* (UI_003) | Reinstale o AITOOL |

### O assistente não abre

A janela **O AITOOL não pode arrancar neste posto** diz o que falta. **Copiar relatório** copia o
detalhe para enviar a quem dá apoio.

| Código | O que falta |
| --- | --- |
| `ERP_004`, `ERP_005` | O ERP é antigo. Atualize-o para a versão 10.20 ou superior |
| `ERP_006` | O motor de extensibilidade do ERP não está na instalação. Repare ou reinstale o ERP |
| `SYS_002` | O .NET Framework 4.8. Instala-se pelo Windows Update |

Se a mensagem for *O chat precisa do Microsoft Edge WebView2 Runtime* (UI_001), instale esse
componente a partir do site da Microsoft e volte a abrir o ERP.

As mensagens das faturas de fornecedor estão no fim da
[secção 5](#faturas-de-fornecedor-em-pdf-ou-foto).
