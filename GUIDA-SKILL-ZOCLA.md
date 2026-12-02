# Guida skill di Claude per ZOCLA

Aggiornata al 2 dicembre 2026. Vale per il sito ZOCLA e per i siti dei clienti.

## Da dove viene questa lista

- Una ventina di video TikTok su "claude skills", letti trascrizioni e descrizioni.
- 29 post Instagram su "claude skills", di cui 11 su siti e automazione.
- Nomi, comandi e stelle controllati su GitHub e su due guide del 2026 (bitdoze.com, composio.dev).

TikTok e Instagram concordano: per i siti le più consigliate sono **frontend-design, Impeccable, Taste ed Emil Kowalski**.

## La classifica

### Per fare siti

| # | Skill | Cosa fa | Perché serve a noi |
|---|-------|---------|--------------------|
| 1 | **frontend-design** (ufficiale Anthropic) | Sceglie una direzione estetica e la segue, scarta i font più abusati | È la base: niente "sito fatto con l'AI" |
| 2 | **Impeccable** (pbakaus) | Regole di design + controllo automatico degli errori tipici dell'AI | Rifinisce i siti finiti |
| 3 | **taste-skill** (Leonxlnx) | Siti premium da un brief, ricontrollati nel browser | Ottima per le pagine nuove |
| 4 | **emil-design-eng** (Emil Kowalski) | Animazioni e microinterazioni curate | Siti che si muovono bene, logo animato ZOCLA |
| 5 | **Playwright** (MCP) | Claude apre il sito, lo prova e fa gli screenshot | Controlla desktop e telefono da solo |
| 6 | **web-design-guidelines** (ufficiale Vercel) | Oltre 100 regole UX e accessibilità, con file e riga | I nostri siti sono Next.js |
| 7 | **ui-ux-pro-max** | Libreria di stili, palette e abbinamenti di font | Ogni cliente ha uno stile diverso |

### Per automazione e contenuti

| # | Skill | Cosa fa |
|---|-------|---------|
| 8 | **n8n-skills** (ufficiale n8n) | Claude crea e sistema i flussi n8n: form, email, CRM, social. Serve n8n 2.2 o più recente |
| 9 | **skill-creator** (ufficiale Anthropic) | Un lavoro che fai ogni settimana diventa una skill |
| 10 | **marketingskills** (coreyhaines31) | Testi, SEO, SEO per le risposte di ChatGPT e Google AI, campagne |
| 11 | **humanizer** (blader) | Riscrive i testi perché non sembrino scritti dall'AI |

### Extra, da usare quando servono (non installati)

- **Awesome Design** (VoltAgent/awesome-design-md): file DESIGN.md ispirati a siti veri, da dare a Claude come riferimento di stile.
- **Figma MCP**: solo se disegni in Figma.
- **Claude Code Setup** (plugin Anthropic): guarda il progetto e consiglia skill, hook e agenti.
- **find-skills**: trova da sola la skill giusta per un lavoro.

### Da saltare

Grill Me, Caveman, last30days, Teach, career-ops: utili ma non per siti o automazione.
I post "13 skill gratis, commenta RISORSA / PRO / CLAUDE" servono a raccogliere contatti: i link sono tutti pubblici e qui sopra.

## Dove sta il kit

- **GitHub (privato):** https://github.com/AlcNot/zocla-skills
- **Sul PC:** `Desktop\zocla-skill-kit`

Dentro ci sono:
- `skills.txt`: la lista. Per aggiungere o togliere una skill cambi solo questo file.
- `installa.ps1` (Windows) e `installa.sh` (Mac/Linux): installano tutto.
- `README.md`: istruzioni brevi.

## Come si usa

Serve Node.js 18 o più recente (sul PC c'è la v24).

**Sul tuo computer, per tutti i progetti** (già fatto il 2 dicembre 2026):
```
cd $env:USERPROFILE\Desktop\zocla-skill-kit
powershell -ExecutionPolicy Bypass -File .\installa.ps1 -Globale
```

**In un sito cliente**, così le skill viaggiano col sito e funzionano anche nel cloud e per chi lavora con noi:
```
cd C:\percorso\del\sito-cliente
powershell -ExecutionPolicy Bypass -File $env:USERPROFILE\Desktop\zocla-skill-kit\installa.ps1
```
Le skill finiscono in `.claude\skills` dentro il sito: fai commit di quella cartella.

**Controllare cosa è installato:**
```
npx -y skills ls -g
claude mcp list
```

Dopo ogni installazione chiudi e riapri Claude Code.

## Cose da sapere

- Claude non può installare da solo skill globali sul PC: Claude Code lo blocca per sicurezza, perché poi ogni sessione legge quelle istruzioni. Il comando lo lanci tu.
- Playwright è già collegato a Claude Code sul PC per tutti i progetti.
- Prima di installare una skill nuova trovata sui social, controlla il repo su skills.sh o GitHub: sono istruzioni che Claude seguirà.
