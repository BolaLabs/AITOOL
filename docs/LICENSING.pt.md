# Licenciamento

[English](LICENSING.md) | **Português**

O AITOOL tem dois níveis com a mesma [licença](../LICENSE.pt):

- **Community**: gratuita, em quantos postos e empresas quiser. Sem chave, sem nada para ativar,
  sem nada enviado para a Bola Labs.
- **Premium** (AITOOL Pro e os planos do [COMMERCIAL.md](../COMMERCIAL.md)): as
  funcionalidades marcadas **Pro** no [ROADMAP](../ROADMAP.pt.md) e nas notas de versão. Só
  funcionam com uma chave de licença emitida para a sua empresa. A primeira é ler
  faturas de fornecedor a partir de um ficheiro: PDF, fotografia, e-mail, ZIP, documento do Office ou
  fatura eletrónica em XML.

## Sem chave

| | Empresa que já usava o AITOOL 2.27.0 ou anterior | Qualquer outra empresa |
| --- | --- | --- |
| Perguntas, pesquisas, análises, abrir janelas e preenchê-las | Gratuito, sem prazo | Gratuito, sem prazo |
| Criar e alterar fichas e documentos | Gratuito, sem prazo | Gratuito durante 90 dias, a contar de quando a empresa os começa, depois AITOOL Pro |
| Ler faturas de fornecedor a partir de um ficheiro | AITOOL Pro | AITOOL Pro |

### Começar os 90 dias

Instalar o AITOOL não os começa. Só contam depois de alguém da empresa carregar em **Começar os 90
dias**, em **Definições › Licença**. Ninguém tem de procurar o botão: quando um pedido precisa dele, o
assistente explica e o botão aparece por cima da caixa de mensagem. Depois, repita o pedido.

- Começam uma só vez e valem para toda a empresa, em todos os postos. Se duas pessoas carregarem ao
  mesmo tempo, fica uma só data.
- Pode começá-los quem puder criar fichas ou documentos com o assistente ([permissões](USER-GUIDE.pt.md)).
- Não há formulário, cartão nem chave, e nada é enviado para fora. A data é a do servidor da base de
  dados e fica na base de dados da própria empresa, na tabela `AI_Licence`.
- Acabam à meia-noite. **Definições › Licença** diz quantos dias faltam, e o chat avisa nos últimos 14.
- Com uma chave ativa do AITOOL Pro não são precisos e não contam. Se um dia a chave acabar, continuam
  por começar.

Se não for possível guardar o início, o AITOOL di-lo e nenhum dia conta. Se a tabela não puder ser lida,
nada se fecha.

### Como o AITOOL sabe que uma empresa já o usava

Na primeira vez que abre uma empresa, esta versão procura as tabelas do assistente, ou conversas e linhas
de auditoria mais antigas. Se as encontrar, essa empresa cria fichas e documentos sem chave e sem prazo.
Não interessa quando atualiza, nem se as conversas foram apagadas. Uma cópia da base de dados, uma
cópia de segurança reposta ou um servidor novo mantêm o que a base de dados diz.

Se a sua empresa usava a 2.27.0 ou anterior e lhe aparecem os 90 dias, escreva para
<bruno@bolalabs.pt>: o que era gratuito continua gratuito.

### Quando acabam

Quando acabam, o assistente continua a preencher a janela do ERP e é o utilizador que grava. O que já
foi gravado fica como está.

## A chave

Uma chave é uma linha que começa por `ait_lic_`. Chega por e-mail depois da compra e fica
também na sua conta no portal de quem a vendeu. O AITOOL Pro é vendido e faturado por um parceiro
comercial, o vendedor autorizado, identificado na proposta e na fatura. É ele que emite a chave, que
contém:

| Campo | Significado |
| --- | --- |
| Ids da subscrição e da chave | Ligam uma renovação à chave que ela substitui e identificam a chave no suporte |
| Organização | O nome para quem a licença foi emitida |
| NIF | A empresa ou empresas que cobre (o plano Gabinete lista várias) |
| Plano | Pro, Gabinete, Parceiro ou experiência |
| Postos | Postos de trabalho incluídos no plano. O AITOOL mostra o número; não conta nem bloqueia postos |
| Funcionalidades | As funcionalidades premium que ativa |
| Validade | Fim do período pago mais 7 dias |

Não contém dados do ERP, nomes de utilizadores nem nada sobre o uso do assistente.

## Ativar

1. Abra o assistente e depois **Definições › Licença**.
2. Cole a chave e carregue em **Ativar chave**.
3. O painel mostra o plano, a empresa e a data até quando é válida.

A chave é verificada no computador, sem ligação à rede: a assinatura, a data e o NIF da
empresa aberta no ERP. Uma chave de outra empresa fica guardada e passa a ativa quando essa
empresa for aberta. Cada utilizador do Windows guarda as suas chaves no seu ficheiro de
definições (`appsettings.User.json`, secção `Licensing`). Um administrador também pode instalar uma
chave para todos os utilizadores de um computador ([CONFIGURATION.md](CONFIGURATION.md)); aparece no
painel e não se remove aí.

## Quando expira ou é removida

Quando o período pago termina, há 7 dias de tolerância com um aviso. Uma experiência não tem
tolerância. Depois disso, as funcionalidades premium deixam de aceitar trabalho novo. Os documentos
que já estão na caixa de entrada continuam a abrir, sem chave. O que já foi gravado no ERP fica lá, e todas as funcionalidades Community continuam iguais. Uma chave renovada substitui a
anterior quando é colada; não é preciso remover a antiga primeiro. Uma chave anterior da mesma
subscrição deixa de contar, mesmo que ainda não tenha expirado.

## O que é verificado, com franqueza

A verificação corre dentro do addon. Identifica quem tem direito a uma funcionalidade
premium; não é proteção contra cópia, e é a licença (cláusula 2) que proíbe contorná-la.

Como não há ligação à rede, o AITOOL não sabe de uma chave anulada depois de emitida, não vai
buscar a renovação sozinho e não conta os postos em uso. Uma chave anulada funciona até à data
que tem escrita.
