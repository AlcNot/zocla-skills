# Kit skill ZOCLA

Le skill di Claude che usiamo per il sito ZOCLA e per i siti dei clienti.
Scelte il 2 dicembre 2026 dai video TikTok e Instagram più seguiti, verificate sui repo GitHub.

## Cosa c'è

| # | Skill | A cosa serve |
|---|-------|--------------|
| 1 | frontend-design (Anthropic) | Evita il "sito da AI": sceglie una direzione estetica e la segue |
| 2 | Impeccable | Regole di design e controllo automatico degli errori tipici dell'AI |
| 3 | taste-skill | Siti premium da un brief, ricontrollati nel browser |
| 4 | emil-design-eng | Animazioni e microinterazioni curate |
| 5 | Playwright (MCP) | Claude apre il sito, lo prova e fa gli screenshot |
| 6 | web-design-guidelines (Vercel) | Oltre 100 regole UX e accessibilità, con file e riga |
| 7 | ui-ux-pro-max | Palette, font e stili pronti: utile per ogni cliente diverso |
| 8 | n8n-skills (n8n) | Claude costruisce i flussi di automazione n8n (serve n8n 2.2+) |
| 9 | skill-creator (Anthropic) | Trasforma un lavoro ripetuto in una skill |
| 10 | marketingskills | Testi, SEO, SEO per le risposte AI, campagne |
| 11 | humanizer | Testi che non sembrano scritti dall'AI |

Riferimento extra, non si installa: **Awesome Design** (VoltAgent/awesome-design-md),
file DESIGN.md ispirati a siti veri da dare a Claude come base di stile.

## Come si installa

Serve Node.js 18 o più recente.

**Su un computer, per tutti i progetti**
- Windows: `.\installa.ps1 -Globale`
- Mac/Linux: `./installa.sh -g`

**Nel sito di un cliente** (così le hanno anche le sessioni nel cloud e chi lavora con noi):
apri il terminale nella cartella del sito e lancia lo script senza opzioni.
Le skill finiscono in `.claude/skills` del progetto: fai commit di quella cartella.

Per aggiungere o togliere una skill basta cambiare `skills.txt`.
