# Skills

A skill is a workflow written for the assistant in plain Markdown: which tools to use, in
what order, what to confirm, what never to do. The assistant reads it when a request
matches the skill's description and follows it. No code runs from a skill — it can only
combine the tools the addon already has, with the same confirmation card on every write and
the same audit trail.

Portuguese version: [SKILLS.pt.md](SKILLS.pt.md).

## Where skills live

| Folder | Who | Notes |
|---|---|---|
| `<ERP>\Config\<ED>\Extensions\AITOOL\Skills\<name>\SKILL.md` (`ED` = `EV`, `LE` or `LP`) | The addon itself | The skills that ship with each version (`incluída` in `/skills`); replaced on every update, so do not edit here |
| `%ProgramData%\AITOOL\Skills\<name>\SKILL.md` | Everyone on this machine (and, in client-server setups, every workstation that shares it) | Created empty by the installer, which resets its ACL on every run so that only SYSTEM and administrators can write; an update never touches what is in it |
| `%LocalAppData%\Cegid\Extensions\AITOOL\Skills\<name>\SKILL.md` | You | Definições (Settings) › Skills › "Nova skill" creates one here from the template and opens it; "Abrir a minha pasta" opens the folder |

A shared skill with the same name as a shipped one replaces it, and a skill in your folder
replaces both. A folder or `name` starting with `_` is a template: listed, never offered to
the assistant. Skills you switch off are remembered in
`%LocalAppData%\Cegid\Extensions\AITOOL\skills-disabled.json` — a per-user file, so
switching off a shared skill affects only you. Definições › Skills lists how many skills were
found and, for each one, an Incluída / Partilhada / Minha pill, the description, the phrases
that trigger it, the switch and an "Editar SKILL.md" button ("Ver SKILL.md" for shipped
skills, which every update replaces, and for shared ones unless you are a supervisor). A
file the catalogue cannot use (no `description:`, header not closed, body too long) is
listed with the reason and stays off until fixed. "Abrir pasta partilhada" is shown only to
a supervisor (an ERP administrator, super administrator or technician), because what lands
there runs for everyone on the machine. `/skills` in the chat lists them; `/skills recarregar`
reads the folders again and rebuilds the system prompt of the open conversation, so the next
message already sees the change.

## The file

```markdown
---
name: prospecao-de-leads
description: Finds target companies, creates the customer record if missing,
  opens a CRM sales opportunity and prepares a contact e-mail for review.
triggers: leads, prospeção, empresas-alvo, oportunidade de venda
tools: web_search, search_entities, enrich_entity, create_entity,
  create_opportunity, draft_email
version: 1.0
author: Bola Labs
---

# Prospeção de leads

1. Understand the target (sector, area, size). Ask one thing at a time if something is missing.
2. `web_search` for candidates; collect name, tax id, site, e-mail.
3. `search_entities` by tax id and name: reuse an existing customer.
4. Otherwise `enrich_entity`, then `create_entity` (preview, then the card).
5. `create_opportunity` (preview, then the card).
6. `draft_email` for the company contact, or for the user when an internal summary was asked.
```

Header keys:

- `name`: short, no spaces; it is how the assistant calls the skill. Missing, the folder name is used.
- `description` (required): one sentence; the assistant reads it to decide whether the skill applies.
- `triggers`: words that usually appear in the request, comma-separated.
- `tools`: the tools the skill expects to use, comma-separated. The list guides the
  assistant; it does not restrict it. What the assistant may call is decided in Definições ›
  Ferramentas, and
  a tool switched off there stays off whatever the skill says.
- `version`, `author`: free text, shown in Definições › Skills.

The body is free Markdown. Keep the instructions under 12 000 characters (the header does not
count); a longer body is listed with a problem and never used. Write it the way you would brief a new colleague: what to ask first,
which tool answers each step, what to do with the result, where to stop and ask.

## What a skill cannot do

- Skip the confirmation of a save. The eleven tools that write (`create_entity`,
  `update_entity`, `create_article`, `update_article`, `create_sales_document`, `create_purchase_document`,
  `create_settlement`, `create_account_document`, `create_stock_document`, `create_opportunity` and `update_sales_series`) always preview first,
  and the confirmation is always the card: the commit needs a single-use token the application issues when it draws
  that card and the user's click returns. A skill that tells the assistant to save directly,
  or to accept a typed "sim", changes nothing — the call is refused and audited.
- Override the system prompt. The skill's instructions are loaded after it, and the prompt
  tells the model that skills never dispense with its rules.
- Send anything. `draft_email` prepares a draft the user opens in their own mail client.
- Reach systems the addon has no tool for. Calling external APIs (payments, CRMs, ticketing)
  needs a dedicated tool with its own credentials and audit; see [ROADMAP.md](../ROADMAP.md).

## Shipped skills

| Skill | What it does |
|---|---|
| `prospecao-de-leads` | Web search for target companies → existing customer check → customer record (preview, card) → CRM sales opportunity (preview, card) → e-mail draft for review |
| `cobrancas-da-semana` | Overdue amounts by customer and age, with a priority → you choose the customers → balance check → one e-mail draft per customer. Sends nothing |
| `rutura-de-stock` | Articles below the minimum stock → suggested quantity, less what is already on order → purchase order to the usual supplier (preview, card), one at a time |
| `encomendas-por-entregar` | Open customer orders → days late, and whether the stock covers them, oldest first. Reads only |
| `preparar-fecho-do-mes` | Delivery notes and orders not invoiced, supplier delivery notes with no invoice, overdue items, series about to end, gaps in the numbering. Reads only: no accounting entry, no closing |
| `_modelo` | The template behind "Nova skill" (and the one to copy by hand); not listed as a skill, never offered to the assistant |

Their phrases are whole expressions ("cobranças da semana", "rutura de stock", "encomendas por entregar",
"fecho do mês"), so that a plain question such as "quais os pendentes?" still goes to the normal tool.
Use one with the wording of its triggers, or by name: "usa a skill cobrancas-da-semana".

## Skills from what the assistant learned

A request that ran ERP tools and ended with no error and no confirmation card is kept as a
recipe: the request with its values replaced by `{v1}`, `{v2}`… and the steps that solved
it. `/receitas` in the chat lists them with their uses; after three clean uses the steps run
before the model is asked anything. `/receitas skill N nome` writes recipe N as a `SKILL.md`
in your own skills folder, with the request as the trigger and the steps as one `erp_steps`
call, so you can edit it like any other skill and share it. Recipes live in the company
database (`AI_Recipes`), so every workstation learns from every other.

A skill whose trigger words appear in the request is handed to the assistant with the first
request, so it does not spend a round trip asking for it with `use_skill`.

## Sharing skills

A skill is a folder: zip it, mail it, or publish it in a Git repository. A public collection
reviewed by pull request, `BolaLabs/AITOOL-skills`, is on the [roadmap](../ROADMAP.md) under
Exploring; until it exists, the `_modelo` folder and this page are the spec. Never put credentials or customer data in a
`SKILL.md`: it is read into every request that uses the skill.
