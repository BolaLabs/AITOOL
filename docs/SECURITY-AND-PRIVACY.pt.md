[English](SECURITY-AND-PRIVACY.md) | **Português**

# Segurança e privacidade — o que um responsável de TI precisa de saber

Este é o documento a ler antes de aprovar o AITOOL numa máquina da empresa. Descreve o
addon tal como é instalado: não a postura de segurança do próprio fornecedor de IA, não a
do PRIMAVERA, não a proteção do seu SQL Server.

A comunicação de vulnerabilidades está em [SECURITY.md](../SECURITY.md).

---

## 1. Onde o software corre

In-process dentro do cliente PRIMAVERA (`Erp100EV.exe`, `Erp100LE.exe` ou `Erp100LP.exe`,
consoante a edição), na estação de trabalho do utilizador (.NET Framework 4.8), instalado
em `<SG100>\Config\<EV|LE|LP>\Extensions\AITOOL\` e registado na tabela de
Extensibilidade do ERP (`PRIEMPRE..ExtensibilityConfiguration`).

Os documentos de fornecedores são a exceção: quem os abre é o `AITOOL.Reader.exe`, um programa
na mesma pasta que corre com os direitos do mesmo utilizador, não tem janela, não escuta em nenhuma porta
e não escreve ficheiros. Um ficheiro danificado ou hostil pode deitar abaixo esse programa, não o ERP.
Termina ao fim de cinco minutos parado, e com o ERP.

Não existe componente de servidor. **Nenhum serviço da Bola Labs é contactado em
runtime** — uma chave de licença premium é verificada no computador, sem rede
([LICENSING.pt.md](LICENSING.pt.md)); sem endpoint de telemetria, sem verificação de
atualizações. Para o retirar, use as **Aplicações** do Windows; o
[INSTALL.pt.md](../INSTALL.pt.md#desinstalar) diz o que fica na máquina. À mão, é uma pasta e uma linha de
Extensibilidade.

## 2. O que sai da máquina, e para quem

| Destino | O quê | Quando | Como impedir |
| --- | --- | --- | --- |
| O fornecedor de IA configurado por **si** | A conversa, o system prompt (que inclui o código da empresa e o utilizador), o código e o nome das fichas de cliente, fornecedor e artigo abertas no ERP com o título da janela ativa, e todos os resultados de ferramentas — nomes de clientes, números de contribuinte, saldos, valores de vendas, linhas de resultados SQL | Em cada turno | Configurar um endpoint local compatível com OpenAI; nada sai da máquina. Só o bloco das janelas abertas se desliga no cabeçalho do chat ("Partilhar as janelas abertas") |
| O fornecedor escolhido em Definições › Documentos (por omissão, o da conversa) | As imagens das páginas e o texto de um documento de fornecedor largado no chat, quando o que se lê no próprio computador (código QR, texto do PDF, reconhecimento de texto do Windows) não chega. Com uma segunda opinião configurada, também o fornecedor desse modelo. O que foi lido pode acompanhar as perguntas seguintes ao fornecedor da conversa; de um documento que ficou no computador o assistente só sabe o id | Só depois de o utilizador carregar em "Ler este documento", ou em todos os documentos que chegam a esse passo se escolher "Enviar sem perguntar" | "Nunca enviar" em Definições › Documentos, ou um modelo de visão na sua rede. A autorização vale para o destino que o cartão indica: se as definições mudarem depois, volta a perguntar. Um endereço fora da rede só é aceite com https, e a chave de um servidor próprio só segue para esse servidor. Na OpenRouter ficam de fora os fornecedores que guardam ou treinam com os dados |
| Fornecedor de pesquisa web (Tavily / Brave / Serper / Exa / SearXNG self-hosted) | Apenas o texto da consulta de pesquisa | Apenas quando o `web_search` corre | Desativar a ferramenta, ou deixar a chave por definir |
| A pesquisa web do próprio fornecedor de IA (OpenRouter ou Anthropic) | Nada além da conversa que o fornecedor já recebe. É ele que decide, a partir dela, o que pesquisar, e entrega a consulta ao seu motor de pesquisa | **Apenas se um utilizador ligar "Pesquisa nativa do modelo" em Definições › Pesquisa web. Desligada por omissão**, e então só num turno cuja mensagem fala da web ou de algo que só a web tem: internet, web, Google, site, um endereço www, notícias, legislação, uma lei ou decreto, taxas de juro, Euribor, concorrentes. Nesse caso, todos os pedidos do turno podem pesquisar, e a OpenRouter cobra cada um. O assistente não pede confirmação antes | Deixar o interruptor desligado |
| VIES e NIF.pt | Um número de contribuinte | Apenas quando o `enrich_entity` corre | Desativar a ferramenta |
| Jev (TypeSafe AI, alojado nos Estados Unidos), diretamente ou através da OpenRouter | Títulos de janelas, nomes de menus, etiquetas de campos e colunas, legendas de botões e texto dos diálogos da janela do ERP que está a ser automatizada, mais o nome que o utilizador deu ao que pediu. Nunca os valores escritos nos campos, nunca dados das tabelas | **Apenas se um utilizador ligar "Decisões rápidas (Jev)" nas definições. Desligado por omissão**; o painel mostra um aviso de proteção de dados junto do interruptor | Deixar o interruptor desligado |
| Sentry | Eventos de nível erro, sessões de release health e uma amostra de 10% de traces de desempenho, sanitizados; sem conteúdo do chat | **Apenas se um operador configurar um DSN. Nenhum DSN é distribuído.** | Deixar `Sentry:Dsn` vazio (a predefinição) |
| Quem receber o pacote de apoio enviado pelo utilizador | Um .zip com o relatório da instalação, os registos locais dos últimos 7 dias, as preferências do utilizador sem credenciais e os últimos relatórios do instalador; chaves, palavras-passe, connection strings e caminhos `C:\Users\<nome>` são redigidos. Os registos podem ainda mostrar clientes, artigos ou tabelas consultados pelas ferramentas | Apenas quando um utilizador carrega em **Exportar pacote de apoio** (Definições › Avançado › Diagnóstico) e envia o ficheiro | Não o exportar, ou revê-lo antes de enviar |
| Bola Labs | Nada, nunca | — | — |

O que chega ao fornecedor é o que o assistente obteve para responder àquela pergunta —
não uma exportação em massa. Não há controlo de residência de dados para além do que o
próprio fornecedor oferecer.

## 3. O que o assistente consegue fazer

- **Ler** dados do ERP: entidades, documentos, stocks, contas correntes, pendentes,
  análise de vendas e SQL só de leitura.
- **Conduzir o cliente ERP**: abrir funções navegando o friso (ribbon), abrir registos
  nos respetivos editores, listar e preencher campos e células de grelha em janelas
  abertas — incluindo os editores clássicos VB6, via UI Automation.
- **Escrever**: criar e atualizar fichas de cliente/fornecedor e artigos, criar documentos
  de venda e de compra, documentos de stock (entradas, saídas e transferências entre
  armazéns), documentos de conta corrente sem artigos, recibos, pagamentos a fornecedores,
  aprovações para pagamento (APR) e encontros de contas, criar oportunidades de venda no CRM
  e, só para administradores e técnicos, criar, prolongar ou reativar uma série de vendas —
  cada uma delas dependente do cartão de confirmação descrito na secção 4. Os rascunhos de e-mail são entregues ao cliente de
  correio predefinido para revisão e nunca enviados pelo addon.
- **Gerar** o PDF do mapa oficial Crystal de um documento e abri-lo.
- **Pesquisar na web**, com os resultados marcados como conteúdo não confiável.

O teto: sem lançamentos contabilísticos, sem anular nem apagar documentos, sem escritas
diretas nas tabelas do ERP.

## 4. O que o limita, e com que força

Três níveis. A distinção importa, por isso é dita com clareza em vez de esbatida.

**Imposto no código.** O `run_query` aceita apenas `SELECT`/`WITH`, depois de reduzir a
instrução ao seu esqueleto executável (comentários e literais de string removidos,
parêntesis retos removidos dos identificadores, letras Unicode parecidas normalizadas), rejeita
empilhamento de instruções e rejeita nomes cross-database e `db..object`. O comportamento da
lista de bloqueio é fixado por `scripts/checks/Test-SqlGuard.ps1`; o limite de 500 linhas é aplicado no
`RunQueryTool` (como reescrita `TOP` quando a query pode ser envolvida, senão parando o leitor
ao fim de 500 linhas) e não é coberto por nenhum script. Toda a escrita no ERP depende de um
token de uso único que a aplicação emite ao desenhar o cartão de confirmação, detalhada mais abaixo.
Os botões de commit e de destruição na automação de janelas (gravar, guardar, anular, apagar,
eliminar, remover, confirmar) passam pelo mesmo portão — avaliado sobre o
botão que o ERP resolveu, e não sobre a legenda pedida, porque a resolução é por substring. O
cartão diz a janela, o documento que ela mostra e o botão; o clique vai para esses três, ou é
recusado se algum mudou entretanto.
Dentro de um diálogo modal passam recusas e diálogos de um só botão, e também Confirmar e OK
nos diálogos que só completam uma linha do editor ainda por gravar (a grelha de variantes,
"Fórmula", "Números de Série"). Qualquer outra resposta passa pelo mesmo cartão enquanto o chat
está numa janela própria; com o chat ancorado, fica para o utilizador, no próprio ERP. Uma interação de janela de
cada vez, e uma só gravação de cada vez. Os endpoints de pesquisa web são HTTPS com
redirects desativados. A CSP da página de chat confina as origens de script, estilo, framing
e ações de formulário à origem da própria página, e todas as bibliotecas vêm dentro do produto, com
verificação de integridade (SRI). Dois limites que vale a pena dizer com todas as letras: script e estilo inline são
permitidos, porque a superfície é um único ficheiro, pelo que a CSP restringe de onde vem o
código e não o que markup inline injetado poderia fazer — é para isso que existe o DOMPurify;
e imagens e ligações de saída ficam confinadas à origem da própria página, pelo que markdown
renderizado no chat não consegue carregar uma imagem remota nem chegar a um host externo.

**Imposto pelo prompt, não pelo código.** A regra de que o output das ferramentas é dados e nunca
instruções, e a instrução para perguntar antes de uma ação irreversível. Um modelo pode
ignorar uma regra do prompt. É por isso que o trilho de auditoria e os interruptores de corte
(kill switch) existem.

**Imposto pela configuração.** Tools individuais podem ser desativadas
(`Assistant:DisabledTools`), ou toda a camada de ferramentas do ERP (`ErpTools:Enabled=false`),
deixando um chat simples sem acesso ao ERP. Uma ferramenta desligada é recusada na execução, e não
apenas omitida da lista enviada ao modelo.

### O portão de escrita, com precisão

As ferramentas de escrita recebem uma flag `confirm`. Com ela a false, o ERP valida o rascunho e
devolve um preview sem gravar. **É a aplicação, e não o modelo, que transforma esse preview
num cartão de confirmação** — os campos, os avisos e, nos documentos, os totais que o próprio
ERP calculou, lidos do JSON do ERP e não do que o modelo escreveu. Ao construir o cartão, a
aplicação emite um token: de uso único, válido 15 minutos, e ligado a um hash da
ferramenta e dos argumentos exatos que foram pré-visualizados.

A gravação exige esse token. Ele chega à ferramenta apenas pelo clique do utilizador no
cartão, e nunca faz parte do que o modelo vê ou consegue escrever. Por isso `confirm=true`
sozinho já não grava nada: a chamada é recusada, o cartão pendente volta a ser destacado, e a
recusa fica em `AI_AuditLog` como `Recusou (sem confirmação no cartão)`. Escrever "sim" no
chat também não grava — o botão do cartão é o único caminho. Alterar o rascunho invalida o
cartão, porque os argumentos deixam de coincidir com o hash a que o token estava ligado.

O mesmo portão cobre os botões de gravação e de destruição premidos por `interact_erp_window`.

**O que este portão não é.** É um controlo de aplicação dentro do addon, não uma fronteira de
base de dados. Limita o que um modelo — ou uma injeção de prompt bem-sucedida — consegue fazer
o ERP gravar. Não faz nada quanto a quem chega à base de dados do ERP com a mesma ligação que
o addon usa. Se mesmo a superfície de escrita com portão for inaceitável para uma dada
empresa, desative as ferramentas de escrita, ou a camada de ferramentas por inteiro.

### Não impõe as permissões por utilizador do PRIMAVERA

As ferramentas que passam pelo modelo de objetos do ERP atuam como o utilizador ERP com sessão
iniciada. **As ferramentas que leem por SQL não**: `search_entities`, `query_documents`,
`query_account_balance`, `analyze_sales`, `check_stock`, `render_document` e `run_query`
usam a ligação à base de dados do próprio ERP, e as permissões do PRIMAVERA são impostas
pela aplicação, não pela base de dados. Um utilizador que não consegue ver saldos de
fornecedores no ERP pode, ainda assim, pedi-los ao assistente. Os dados de recursos humanos são a
exceção: começam bloqueados para todos (ver [O que cada utilizador pode fazer](#o-que-cada-utilizador-pode-fazer)).

Limite-o desativando essas ferramentas para a população que não as deve ter, ou apontando o
addon para um login SQL só de leitura com o âmbito que aceitar.

## 5. Credenciais

As chaves de API são cifradas com Windows DPAPI (âmbito `CurrentUser`) e guardadas em
base64 em `%LocalAppData%\Cegid\Extensions\AITOOL\secrets.dat`. Por utilizador e por
máquina: não legíveis por outra conta Windows, não portáveis, e **não recuperáveis se o
perfil se perder ou for reposto** — a chave simplesmente aparece como nunca tendo sido
definida, e tem de ser introduzida de novo.

As chaves nunca são escritas em `appsettings`, nunca são registadas em log, e nunca são
enviadas para lado nenhum exceto o fornecedor. A UI de definições mostra uma máscara,
nunca o valor. Esvaziar o campo, ou **Apagar** ao lado da chave, apaga-a do ficheiro; não
fica nenhuma cópia.

Existem fallbacks por variável de ambiente para instalações não assistidas:
`OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `LMSTUDIO_API_KEY`.

Nota para implementações em terminal server, VDI e perfis roaming: o DPAPI `CurrentUser`
segue o perfil Windows. Um perfil não persistente significa reintroduzir a chave em cada
sessão.

**O setup lê o login SQL do ERP.** Para listar as instâncias e as empresas, e para escrever a
linha do AITOOL no ecrã de Extensibilidade do ERP, usa o servidor, o utilizador e a palavra-passe
SQL do próprio ERP, que lê de `<SG100>\Config[_INSTANCE]\<EV|LE|LP>\PRISECLE.BIN`. O
desinstalador volta a lê-los para retirar essa linha. Servem só para entrar nesse SQL Server e não
ficam guardados: em `HKLM\SOFTWARE\AITOOL` ficam apenas o nome do servidor e o tipo de
autenticação, para a atualização seguinte. Para usar outro login, indique-o na janela SQL do setup,
ou corra-o com `/SQLSERVER` e `/SQLAUTH=windows` (ou `sql`, com `/SQLUSER` e `/SQLPASSWORD`). Evite
o `/SQLPASSWORD`: uma linha de comandos é visível a outros utilizadores da máquina e fica no registo
do setup e das ferramentas de distribuição.

## 6. O que fica guardado na sua base de dados

Nove tabelas são criadas **automaticamente, na base de dados de empresa do ERP**
(`PRI<CodEmp>`) na primeira utilização. Não há base de dados separada nem passo de
migração.

| Tabela | Conteúdo |
| --- | --- |
| `AI_ChatSessions` | Metadados de sessão por utilizador e empresa |
| `AI_ChatMessages` | Conteúdo das mensagens, em texto simples, incluindo dados do ERP devolvidos pelas ferramentas |
| `AI_AuditLog` | Timestamp, utilizador, empresa, ferramenta, resumo, flag de sucesso, e os argumentos serializados da ferramenta com os valores de key/token/secret/password ocultados, truncados a 2000 caracteres |
| `AI_AutomationKnowledge` | O que a automação das janelas aprendeu, partilhado pelos postos: o texto do pedido, a janela, a etiqueta e o nome do controlo do campo, coluna ou funcionalidade do ERP que ele quis dizer, as etiquetas que um utilizador rejeitou, um contador de utilizações, a data e o utilizador que alterou por último. Só nomes e etiquetas, nunca os valores escritos |
| `AI_Recipes` | Os modelos de pedido aprendidos, partilhados pelos postos: o texto com marcadores no lugar dos valores, os passos a executar, um contador de utilizações, a data e o utilizador que alterou por último |
| `AI_InboxFiles` | Os documentos de fornecedor que as pessoas anexam: o ficheiro original, uma vez, e o que se encontrou nas páginas (texto e códigos QR), comprimido |
| `AI_Inbox` | Uma linha por documento desses ficheiros: fornecedor, número, datas, total, estado, o que foi lido e confirmado, uma imagem pequena da página, quem o trouxe, quem o alterou e quem o tem aberto |
| `AI_Permissions` | O que cada utilizador, perfil ou todos podem fazer com o assistente, quem o escolheu e quando |
| `AI_Licence` | Uma linha: se a empresa já usava o AITOOL 2.27.0 ou anterior, e quando começaram os 90 dias dela e que utilizador do ERP os começou |

**Por omissão nada expira.** Cada utilizador pode escolher durante quanto tempo guarda as suas
conversas (Definições › Avançado › Histórico: 30 dias, 3 meses, 6 meses ou 1 ano, a contar
da última mensagem). As mais antigas são apagadas da `AI_ChatSessions` e da `AI_ChatMessages`
quando o assistente abre, na empresa que está aberta; as conversas fixadas ficam. A escolha é
do utilizador do ERP que a fez, nesse posto, e nunca chega às conversas de outro utilizador do
ERP; nada é apagado a quem nunca abre o assistente.
A `AI_AuditLog` nunca expira, as sessões também podem ser apagadas uma a uma, e os dados
sobrevivem à desinstalação do addon. Para uma política que abranja todos os utilizadores, ou o
registo de auditoria, agende um delete contra as três primeiras
tabelas. A `AI_AutomationKnowledge` e a `AI_Recipes` não guardam dados
pessoais além do código do utilizador que alterou a linha por último.

O navegador embutido (Microsoft Edge WebView2) não guarda nada do que se escreve no assistente. Até à
2.27.0 guardava os valores escritos, mensagens incluídas, em texto simples nos seus ficheiros, em
`%LocalAppData%\Cegid\Extensions\AITOOL\WebView2\`, e apagar a conversa não os removia. As versões
seguintes desligam isso e apagam o que lá está quando o assistente abre, na edição que está aberta.

A caixa de entrada (`AI_InboxFiles`, `AI_Inbox`) é a exceção ao "nada expira". Um documento
retirado da lista é apagado, com o ficheiro, ao fim de 30 dias. Um documento lançado é apagado ao
fim de 90 dias, e só quando o ERP guardou o original em anexo. O que está por tratar fica até alguém
tratar dele. Quem usa o assistente nessa empresa vê a lista, quaisquer que sejam as suas permissões
de compras no ERP; gravar continua a depender das permissões do ERP. O assistente só sabe o que diz
um documento quando esse mesmo utilizador o enviou a um modelo, ou quando o modelo da conversa está
na sua rede. Desligue-a em Definições › Documentos num posto, e os documentos lá anexados não ficam
guardados.

Permissões necessárias: as que a ligação do ERP já tem, mais `CREATE TABLE` na base de dados
e `ALTER` no esquema `dbo` na primeira execução do addon.

Se o seu login não puder criar tabelas — e muitos não podem — execute o
[`AI_Schema.sql`](../sql/AI_Schema.sql) uma vez por empresa, como `db_owner`. O setup deixa-o em
`<SG100>\Config\<EV|LE|LP>\Extensions\AITOOL\sql\`. A partir
daí o addon não precisa de nenhum direito de DDL: `SELECT, INSERT, UPDATE, DELETE` em
`AI_ChatSessions` e `AI_ChatMessages`, `SELECT, INSERT` em `AI_AuditLog`, que nunca é
atualizado nem apagado, e `SELECT, INSERT, UPDATE` em `AI_AutomationKnowledge` e `SELECT, INSERT, UPDATE, DELETE` em
`AI_Recipes`. A caixa de entrada precisa de `SELECT, INSERT, UPDATE, DELETE` em `AI_Inbox` e de
`SELECT, INSERT, DELETE` em `AI_InboxFiles`. Sem estas quatro tabelas nada falha: cada posto fica
com o que aprendeu só para si, e um documento existe enquanto a conversa está aberta.
A `AI_Permissions` precisa de `SELECT`, e de `INSERT, UPDATE, DELETE` para um supervisor a mudar. Sem
a tabela nada fica restringido. A `AI_Licence` precisa de `SELECT, INSERT, UPDATE`; sem ela nada se fecha.

**Uma gravação é recusada quando o registo de auditoria está inacessível.** Criar ou alterar
um registo no ERP a partir do cartão de confirmação verifica primeiro que consegue escrever no
registo, e para com uma mensagem acionável se não conseguir. As pré-visualizações e as
leituras continuam, porque não alteram nada no ERP. Antes disto, uma base de dados que
bloqueasse as tabelas deixava a escrita passar e ficavam dois avisos num ficheiro local como
único rasto.

### O que o trilho de auditoria cobre

**Coberto**: commits através do modelo de objetos (criar/atualizar entidade, criar/alterar artigo,
criar documento de venda, criar documento de compra, criar documento de conta corrente, criar entrada, saída ou transferência de stock,
recibos, pagamentos, aprovações para pagamento e encontros de contas através de `create_settlement`, criar oportunidade de venda,
criar ou alterar série de vendas), commits recusados, falhas, e as
ações de janela que alteram estado (escrita em campo, um ou vários; escrita em grelha, uma
célula ou uma linha; clique em botão, fecho de janela, fecho de todas as janelas, e as
respetivas recusas).

**Não coberto**: previews e tentativas não confirmadas, navegação no friso
(`open_erp_function`), leituras, `print_document` e `enrich_entity` (só de leitura).

**Modo de falha**: se o próprio insert de auditoria falhar, a escrita no ERP mantém-se e
a falha é registada apenas localmente.

**Consulta**: `/auditoria [N]` no chat mostra as entradas recentes do próprio utilizador; a
tabela é sua para consultar. As tabelas `AI_*` são recusadas pelo `run_query`, pelo que o
assistente não consegue ler os seus próprios registos através do SQL escrito pelo modelo — só
por `/auditoria`.

### Quem vê os registos de quem

As sessões de chat e as entradas de auditoria são do utilizador ERP que as criou: um
utilizador comum vê as suas conversas e as suas ações, e mais nada. Um administrador, super
administrador ou técnico do ERP é tratado como supervisor — um badge no cabeçalho,
`/auditoria todos [N]`, e um interruptor "Todos os utilizadores" na lista de conversas. Uma
conversa de outra pessoa abre só de leitura: nada do que o supervisor escreve entra nela, e
renomear e apagar são recusados.

O perfil é lido do ERP (`AdmEngine`, `clsUtilizador`) na abertura da empresa, e o âmbito é
aplicado em C# antes de a consulta correr. **É um controlo de aplicação, não uma permissão de
base de dados**: as linhas vivem na base de dados de empresa e quem lá chegar com um cliente
SQL lê-as todas, seja qual for o perfil que tenha no ERP. O e-mail registado do utilizador é
lido mas nunca colocado no system prompt.

### O que cada utilizador pode fazer

Em Definições › Permissões um supervisor permite ou bloqueia, para todos, para um perfil do ERP ou
para um utilizador, o que o assistente grava, preenche, abre, consulta, exporta e envia para a
internet. A verificação é feita em C# antes de cada ferramenta, ação da página e página enviada,
nunca pelo prompt: uma ferramenta bloqueada não é oferecida ao modelo, uma chamada a ela é recusada,
e a recusa fica em `AI_AuditLog`, tal como cada mudança de permissão. Uma gravação volta a ler a
permissão quando o utilizador a confirma. Se a tabela existir e não puder ser lida, param as
gravações, o preenchimento de janelas e as páginas para a internet, e no resto valem as últimas
permissões lidas nesse computador; se nenhuma foi lida, fica tudo bloqueado. Se só não se puderem
ler os perfis do utilizador, vale para ele um bloqueio de todos ou de qualquer perfil. Tal como o
âmbito acima, é um controlo de aplicação: quem puder escrever na base de dados da empresa pode mudar
as linhas. Não limita o que o utilizador faz diretamente no ERP nem, fora os dados de recursos humanos,
os registos que uma consulta devolve.

#### Dados de recursos humanos

A permissão «Dados de recursos humanos» (`hr_data`) é a única que começa bloqueada: sem tabela
`AI_Permissions`, com ela vazia, quando não se consegue ler, e também para os supervisores. Um
supervisor permite-a para todos, para um perfil ou para um utilizador, e tem de a permitir para si.
Enquanto estiver bloqueada:

- O `run_query` é recusado antes de a consulta correr quando ela lê uma tabela, vista, função ou
  sinónimo com dados de pessoal, seja como for que o nome esteja escrito e onde quer que esteja na
  consulta. Isso decide-se por uma lista das tabelas de pessoal do PRIMAVERA, pelas colunas da própria
  base de dados da empresa (qualquer tabela ou vista que indique um funcionário) e pelo que cada
  vista, função e sinónimo lê. Se a base de dados não deixar ver o que as vistas leem, nenhuma vista é
  permitida; se nada se puder verificar, a consulta não corre. Uma vista que leia outra base de dados,
  que não a do próprio ERP, também é recusada.
- As contas de funcionários e de trabalhadores independentes estão nas mesmas tabelas das de clientes e
  fornecedores (pendentes, histórico, liquidações e documentos de tesouraria). O `run_query` e o
  `query_account_balance` deixam essas linhas no servidor e dizem-no na resposta.
- O `interact_erp_window` não lê, não preenche nem carrega em botões de uma janela dos módulos de
  recursos humanos, de uma lista de funcionários ou de um diálogo à frente de uma delas, e o modelo
  recebe «janela de recursos humanos» em vez do título. Quando uma dessas janelas pergunta alguma coisa
  ao fechar, o modelo fica a saber que há uma pergunta, não o que ela diz. Abrir e fechar essas janelas continua
  possível: o ERP aplica as suas permissões, e nada do que mostram vai para o modelo.
- Cada recusa fica em `AI_AuditLog`, sem os dados.

O que fica de fora: os lançamentos da contabilidade e os movimentos de bancos, onde o pagamento de um
salário é uma linha como as outras e tirá-la daria um saldo errado; as janelas de outros módulos
(contas correntes, tesouraria, bancos) que tenha abertas na conta de um funcionário; tabelas feitas para a empresa que
guardem salários em colunas com nomes que o addon não conhece; o que uma pré-visualização de relatório
mostra no ecrã; e as conversas anteriores, que mantêm o que tinham. Uma tabela de outro módulo que indique um
funcionário também é recusada, mesmo que a pergunta fosse sobre outra coisa.

## 7. Logs locais

`%LocalAppData%\Cegid\Extensions\AITOOL\Logs\`, rotação diária, retenção de 7 dias, nunca
enviados para fora. As builds DEBUG registam com verbosidade, incluindo argumentos das
ferramentas; as RELEASE registam Info e acima (operações e contexto das escritas no ERP, nunca a chave). As consultas de pesquisa web nunca são
registadas — podem conter nomes e números de contribuinte.

A mesma pasta guarda o `automation-memory.json`: o que a automação das janelas aprendeu,
em JSON legível, com uma cópia de segurança da versão anterior ao lado. Regista que campo,
coluna de grelha ou funcionalidade do ERP um pedido acabou por querer dizer ("plafond" é
"Limite" na ficha de cliente) e quais o utilizador rejeitou. Só nomes e etiquetas; os
valores escritos nunca lá ficam. Pode ser lido, editado ou apagado. Definições › Decisões rápidas › **Esquecer o que
aprendeu** esvazia-o nesse posto e, pela tabela partilhada, nos outros; isso é recusado a quem não for
administrador, superadministrador ou técnico no ERP.

O conhecimento que o addon traz de origem está dentro do próprio addon e, em texto, em
`Knowledge\automation-knowledge.json` na pasta da extensão. É esse o ficheiro que um
administrador edita. O ERP verifica a integridade da DLL do addon, não deste ficheiro.

## 8. Prompt injection

Campos do ERP, resultados SQL e páginas web são texto que um atacante pode influenciar, e
os três chegam ao modelo.

Mitigações: uma regra nas instruções do modelo que trata o output das ferramentas como
dados e nunca como instruções; marcação `untrusted_content` nos resultados web com um
aviso inline; e telemetria sobre formulações de injeção conhecidas.

Risco residual, dito com clareza: uma injeção bem-sucedida podia causar uma chamada de
ferramenta que o utilizador não pretendia. O que a limita é o conjunto de ferramentas, o guard de SQL, o
portão de escrita — uma instrução injetada não consegue obter o token do cartão, logo
não consegue fazer o ERP gravar seja o que for — e o trilho de auditoria. Ver a secção 4.

## 9. Rede

Saída, por TLS 443, para os destinos que ativar de entre estes: o host da API do seu
fornecedor de IA, o seu fornecedor de pesquisa web, `ec.europa.eu` (VIES) e `nif.pt` se o
`enrich_entity` for usado, `api.typesafe.ai` ou `openrouter.ai` se as decisões rápidas (Jev)
estiverem ligadas, e o seu host Sentry se configurar um DSN. Nada mais. Não há
listener de entrada.

A UI de chat é servida a partir de um host virtual do WebView2 (`https://aitool.local`)
que nunca toca na rede.

## 10. Checklist antes de aprovar

- [ ] Escolher o fornecedor de IA — ou um modelo local — e rever a respetiva política de
      uso de dados
- [ ] Decidir se as ferramentas de escrita ficam sequer ativas (toda a escrita depende de um
      cartão de confirmação que alguém tem de carregar)
- [ ] Decidir se o `run_query` fica ativo, e se o addon deve apontar para um login SQL só
      de leitura
- [ ] Aceitar que nove tabelas são criadas na base de dados de empresa, e decidir durante
      quanto tempo se guardam as conversas (predefinição: sempre; a auditoria nunca expira)
- [ ] Decidir o DSN do Sentry (predefinição: nenhum)
- [ ] Conhecer o caminho de remoção: apagar a pasta, remover a linha de Extensibilidade;
      as nove tabelas sobrevivem por design
- [ ] Notar que o instalador ainda não é assinado (code signing) — o SmartScreen vai
      avisar, e o SHA256 publicado com cada release é a forma de verificar o download
