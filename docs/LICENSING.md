# Licensing

**English** | [Português](LICENSING.pt.md)

AITOOL has two levels under the same [licence](../LICENSE):

- **Community**: free, on any number of workstations and companies. No key, nothing to activate,
  nothing sent to Bola Labs.
- **Premium** (AITOOL Pro and the plans in [COMMERCIAL.md](../COMMERCIAL.md)): features marked
  **Pro** in the [ROADMAP](../ROADMAP.md) and the release notes. They work only with a licence
  key issued for your company. The first is reading supplier invoices from a file: a PDF, a photo,
  an e-mail, a ZIP, an Office document or an electronic invoice in XML.

## Without a key

| | A company that already used AITOOL 2.27.0 or earlier | Any other company |
| --- | --- | --- |
| Questions, searches, analysis, opening windows and filling them in | Free, with no time limit | Free, with no time limit |
| Creating and changing records and documents | Free, with no time limit | Free for 90 days from when the company starts them, then AITOOL Pro |
| Reading supplier invoices from a file | AITOOL Pro | AITOOL Pro |

### Starting the 90 days

Installing AITOOL does not start them. They count only after someone in the company presses **Começar os
90 dias**, in **Definições › Licença**. Nobody has to look for the button: when a request needs it, the
assistant says so and the button appears above the message box. Then ask again.

- They are started once and hold for the whole company, on every workstation. If two people press at the
  same time, there is one date.
- Anyone who may create records or documents with the assistant can start them ([permissions](USER-GUIDE.md)).
- There is no form, no card and no key, and nothing is sent anywhere. The date is the database server's
  and stays in the company's own database, in the table `AI_Licence`.
- They end at midnight. **Definições › Licença** says how many days are left, and the chat gives notice in
  the last 14.
- With an active AITOOL Pro key they are not needed and do not count. If the key ends one day, they are
  still there to be started.

If the start cannot be saved, AITOOL says so and no day counts. If the table cannot be read, nothing is
closed.

### How AITOOL knows that a company already used it

The first time it opens a company, this version looks for the assistant's own tables or for older
conversations and audit lines. If it finds them, that company creates records and documents with no key
and no time limit. It makes no difference when you update, or whether the conversations were deleted.
A copy of the database, a restored backup or a new server keeps what the database says.

If your company used 2.27.0 or earlier and is shown the 90 days, write to <bruno@bolalabs.pt>: what was
free stays free.

### When they end

When they end, the assistant still fills in the ERP window and you save it yourself. What was already
saved stays as it is.

## The key

A key is one line that starts with `ait_lic_`. It arrives by e-mail after the purchase and is
also kept in your account on the seller's portal. AITOOL Pro is sold and invoiced by a commercial
partner, the authorised reseller, named in the proposal and in the invoice. The reseller issues the
key, which holds:

| Field | Meaning |
| --- | --- |
| Subscription and key ids | Tie a renewal to the key it replaces, and identify the key to support |
| Organisation | The name the licence was issued to |
| NIF | The company or companies it covers (an accounting office plan lists several) |
| Plan | Pro, Gabinete, Parceiro or a trial |
| Seats | Workstations included in the plan. AITOOL shows the number; it does not count or block workstations |
| Features | The premium features it enables |
| Validity | End of the paid period plus 7 days |

It holds no ERP data, no user names and nothing about how the assistant is used.

## Activating it

1. Open the assistant, then **Definições › Licença**.
2. Paste the key and press **Ativar chave**.
3. The panel shows the plan, the company and the date it is valid until.

The key is checked on the machine, without a network connection: the signature, the date,
and the NIF of the company open in the ERP. A key for another company is kept and becomes
active when that company is opened. Each Windows user keeps their keys in their own
settings file (`appsettings.User.json`, section `Licensing`). An administrator can also install a
key for every user of a computer ([CONFIGURATION.md](CONFIGURATION.md)); it appears in the panel and is
not removed there.

## When it expires or is removed

When the paid period ends there are 7 days of grace with a warning. A trial has no grace. After
that, premium features stop taking new work. Documents already in the inbox still open, with no key.
Whatever was saved in the ERP stays there,
and every Community feature keeps working as before. A renewed key replaces the old one when
pasted; the old key does not need to be removed first. An earlier key of the same subscription
stops counting, even if it has not expired yet.

## What is checked, honestly

The check runs inside the addon. It identifies who is entitled to a premium feature; it is
not copy protection, and the licence (clause 2) is what forbids working around it.

With no network connection, AITOOL cannot know that a key was revoked after it was issued, does
not fetch a renewal by itself and does not count the seats in use. A revoked key works until the
date written in it.
