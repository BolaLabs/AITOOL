# Skills

Uma skill é um fluxo de trabalho escrito para o assistente em Markdown simples: que
ferramentas usar, por que ordem, o que confirmar, o que nunca fazer. O assistente lê-a
quando o pedido corresponde à descrição da skill e segue-a. Nenhum código corre a partir de
uma skill — ela só combina as ferramentas que o addon já tem, com o mesmo cartão de
confirmação em cada escrita e a mesma auditoria.

Versão inglesa: [SKILLS.md](SKILLS.md).

## Onde vivem as skills

| Pasta | Quem | Notas |
|---|---|---|
| `<ERP>\Config\<ED>\Extensions\AITOOL\Skills\<nome>\SKILL.md` (`ED` = `EV`, `LE` ou `LP`) | O próprio addon | As skills que vêm com cada versão (`incluída` no `/skills`); substituídas em cada atualização, por isso não edite aqui |
| `%ProgramData%\AITOOL\Skills\<nome>\SKILL.md` | Toda a gente nesta máquina (e, em cliente-servidor, cada posto que a partilhe) | Criada vazia pelo instalador, que repõe a ACL em cada instalação para que só o SYSTEM e os administradores escrevam; uma atualização nunca toca no que lá estiver |
| `%LocalAppData%\Cegid\Extensions\AITOOL\Skills\<nome>\SKILL.md` | Só você | Definições › Skills › "Nova skill" cria aqui uma a partir do modelo e abre-a; "Abrir a minha pasta" abre a pasta |

Uma skill partilhada com o mesmo nome de uma incluída substitui-a, e uma skill na sua pasta
substitui ambas. Uma pasta ou `name` a começar por `_` é um modelo: aparece na lista, nunca
é oferecida ao assistente. As skills que desligar ficam registadas em
`%LocalAppData%\Cegid\Extensions\AITOOL\skills-disabled.json` — um ficheiro por
utilizador, pelo que desligar uma skill partilhada só o afeta a si. Definições › Skills mostra
quantas skills foram encontradas e, para cada uma, uma etiqueta Incluída / Partilhada / Minha, a
descrição, as frases que a ativam, o interruptor e um botão "Editar SKILL.md" ("Ver
SKILL.md" nas incluídas, que cada atualização substitui, e nas partilhadas se não for
supervisor). Um ficheiro que o catálogo não consegue usar (sem `description:`, cabeçalho por
fechar, corpo demasiado longo) aparece com o motivo e fica desligado até ser corrigido. O
botão "Abrir pasta partilhada" só aparece a um supervisor (administrador, superadministrador
ou técnico do ERP), porque o que lá for posto corre para toda a gente na máquina. `/skills` no chat lista-as; `/skills recarregar`
relê as pastas e reconstrói o system prompt da conversa aberta, pelo que a mensagem seguinte
já vê a alteração.

## O ficheiro

```markdown
---
name: prospecao-de-leads
description: Encontra empresas-alvo, cria a ficha de cliente se faltar, abre uma
  oportunidade de venda no CRM e prepara um e-mail de contacto para revisão.
triggers: leads, prospeção, empresas-alvo, oportunidade de venda
tools: web_search, search_entities, enrich_entity, create_entity,
  create_opportunity, draft_email
version: 1.0
author: Bola Labs
---

# Prospeção de leads

1. Percebe o alvo (setor, zona, dimensão). Pergunta uma coisa de cada vez se faltar algo.
2. `web_search` para candidatas; recolhe nome, NIF, site, e-mail.
3. `search_entities` pelo NIF e pelo nome: reutiliza um cliente existente.
4. Senão `enrich_entity` e depois `create_entity` (pré-visualização e cartão).
5. `create_opportunity` (pré-visualização e cartão).
6. `draft_email` para o contacto da empresa, ou para o utilizador se pediu um resumo interno.
```

Chaves do cabeçalho:

- `name`: curto, sem espaços; é assim que o assistente chama a skill. Se faltar, usa-se o nome da pasta.
- `description` (obrigatório): uma frase; o assistente lê-a para decidir se a skill se aplica.
- `triggers`: palavras que costumam aparecer no pedido, separadas por vírgulas.
- `tools`: ferramentas que a skill conta usar, separadas por vírgulas. A lista orienta o
  assistente; não o restringe. O que o assistente pode chamar decide-se em Definições ›
  Ferramentas, e
  uma ferramenta desligada lá continua desligada diga a skill o que disser.
- `version`, `author`: texto livre, mostrado em Definições › Skills.

O corpo é Markdown livre. Mantenha as instruções abaixo de 12 000 caracteres (o cabeçalho
não conta); um corpo maior é listado com um problema e nunca é usado. Escreva-o como escreveria para um colega novo: o que
perguntar primeiro, que ferramenta responde a cada passo, o que fazer com o resultado, onde
parar e perguntar.

## O que uma skill não pode fazer

- Saltar a confirmação de uma gravação. As onze ferramentas que escrevem (`create_entity`,
  `update_entity`, `create_article`, `update_article`, `create_sales_document`, `create_purchase_document`,
  `create_settlement`, `create_account_document`, `create_stock_document`, `create_opportunity` e `update_sales_series`) pré-visualizam sempre, e
  a confirmação é sempre o cartão: a gravação precisa de um token de uso único que a aplicação emite ao
  desenhar esse cartão e que o clique do utilizador devolve. Uma skill que mande o assistente
  gravar diretamente, ou aceitar um "sim" escrito, não muda nada — a chamada é recusada e
  auditada.
- Sobrepor-se ao system prompt. As instruções da skill entram depois dele, e o prompt diz
  ao modelo que as skills nunca dispensam as suas regras.
- Enviar o que quer que seja. `draft_email` prepara um rascunho que o utilizador abre no seu
  próprio programa de e-mail.
- Chegar a sistemas para os quais o addon não tem ferramenta. Chamar APIs externas
  (pagamentos, CRMs, tickets) precisa de uma ferramenta própria com credenciais e auditoria;
  ver o [roadmap](../ROADMAP.pt.md).

## Skills incluídas

| Skill | O que faz |
|---|---|
| `prospecao-de-leads` | Pesquisa web de empresas-alvo → verificação de cliente existente → ficha de cliente (pré-visualização, cartão) → oportunidade de venda no CRM (pré-visualização, cartão) → rascunho de e-mail para revisão |
| `cobrancas-da-semana` | Valores vencidos por cliente e antiguidade, com prioridade → escolhe os clientes → confirmação do saldo → um rascunho de e-mail por cliente. Não envia nada |
| `rutura-de-stock` | Artigos abaixo do stock mínimo → quantidade sugerida, já sem o que vem a caminho → encomenda ao fornecedor habitual (pré-visualização, cartão), uma de cada vez |
| `encomendas-por-entregar` | Encomendas de clientes abertas → dias de atraso e se o stock chega, da mais antiga para a mais recente. Só consulta |
| `preparar-fecho-do-mes` | Guias e encomendas por faturar, guias de fornecedor sem fatura, pendentes vencidos, séries a terminar e faltas de numeração. Só consulta: não faz lançamentos nem fecha períodos |
| `_modelo` | O modelo por trás de "Nova skill" (e o que se copia à mão); não aparece como skill nem é oferecido ao assistente |

Os gatilhos são expressões inteiras («cobranças da semana», «rutura de stock», «encomendas por entregar»,
«fecho do mês»), para que uma pergunta simples como «quais os pendentes?» continue a ir para a
ferramenta normal. Use uma com as palavras dos gatilhos ou pelo nome: «usa a skill cobrancas-da-semana».

## Skills a partir do que o assistente aprendeu

Um pedido que correu ferramentas do ERP e acabou sem erro nem cartão de confirmação fica
guardado como receita: o pedido com os valores substituídos por `{v1}`, `{v2}`… e os passos
que o resolveram. `/receitas` no chat lista-as com os usos; a partir do terceiro uso limpo os
passos correm antes de o modelo ser consultado. `/receitas skill N nome` escreve a receita N
como `SKILL.md` na sua pasta de skills, com o pedido como gatilho e os passos numa só chamada
`erp_steps`, para a editar como qualquer outra skill e partilhar. As receitas vivem na base
de dados da empresa (`AI_Recipes`): cada posto aprende com os outros.

Uma skill cujas palavras-gatilho aparecem no pedido é entregue ao assistente logo no
primeiro pedido, sem gastar uma ida ao modelo a pedi-la com `use_skill`.

## Partilhar skills

Uma skill é uma pasta: comprima-a, envie-a, ou publique-a num repositório Git. Uma coleção
pública revista por pull request, `BolaLabs/AITOOL-skills`, está no [roadmap](../ROADMAP.pt.md)
em estudo; até existir, a pasta `_modelo` e esta página são a especificação. Nunca ponha credenciais nem dados de
clientes num `SKILL.md`: é lido em cada pedido que usa a skill.
