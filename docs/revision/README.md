# Questions de révision

Après chaque brique, 5 questions au format de l'examen [LangChain Certified Agent Engineer (LCAE)](https://academy.langchain.com/pages/certifications-lcae). Elles servent d'auto-test à l'auteur, et chacun peut les réutiliser pour réviser. Les règles d'écriture et les blocs à copier sont dans [GABARIT.md](GABARIT.md).

## S'auto-tester

1. Ouvrir le fichier d'une brique.
2. Lire la question et choisir une réponse, sans chercher la solution.
3. Cliquer sur « Réponse » pour voir la correction, l'explication de chaque choix et le lien vers la documentation.

## Format de l'examen (guide officiel)

Source : guide d'examen officiel (PDF lié depuis la [page de la certification LCAE](https://academy.langchain.com/pages/certifications-lcae)), lu le 2026-12-20. Les 20 focus areas du tableau plus bas viennent du même guide.

- 40 QCM en anglais, 120 minutes, seuil de réussite 28/40.
- Quatre domaines : Build, Test, Deploy, Monitor.
- Documentation permise : docs.langchain.com, reference.langchain.com (le guide écrit « references.langchain.com », domaine inexistant, vérifié le 2026-12-20), smith.langchain.com, academy.langchain.com. Interdits : recherche web générale, outils d'IA (y compris l'assistant IA de docs.langchain.com), second écran.
- Une organisation LangSmith est fournie : certaines questions se résolvent en y naviguant.

## Index des briques

| Brique | Fichier | État |
|---|---|---|
| LLM nu, prompt système, mémoire | `brique-01-llm-memoire.md` | à écrire |
| Outils | `brique-02-outils.md` | à écrire |
| RAG ou recherche agentique, garde-fous | `brique-03-rag.md` | à écrire |
| MCP | `brique-04-mcp.md` | à écrire |
| Skills, hooks | `brique-05-skills-hooks.md` | à écrire |
| Sous-agent | `brique-06-sous-agent.md` | à écrire |
| Contexte long | `brique-07-contexte-long.md` | à écrire |
| Cache | `brique-08-cache.md` | à écrire |
| Évaluer | `brique-09-evaluer.md` | à écrire |
| Déployer | `brique-10-deployer.md` | à écrire |
| Surveiller | `brique-11-surveiller.md` | à écrire |

Une brique bonus s'appelle `bonus-<nom>.md`, avec le même format.

## Couverture des focus areas

Colonne de droite à remplir au fil des briques (numéros de question, par exemple `brique-02 Q3`). Une ligne vide avant l'examen est un trou à combler.

| Domaine | Focus area | Questions qui la couvrent |
|---|---|---|
| Build | Differences between create_agent and deepagents | |
| Build | Middleware | |
| Build | Context engineering for long-running agents | |
| Build | AGENTS.md and SKILL.md | |
| Build | Sandboxing | |
| Test | Code-based evaluators vs. LLM-as-judge | |
| Test | Online vs. offline evaluators | |
| Test | Running and interpreting experiments | |
| Test | Evaluator alignment | |
| Test | Adding examples to a dataset | |
| Deploy | Deployment terminology (graph, deployment, revision, assistant, thread, run) | |
| Deploy | Multi-region serving | |
| Deploy | Secret handling | |
| Deploy | Authentication vs. authorization | |
| Deploy | Storage durability | |
| Monitor | Reading traces | |
| Monitor | Grouping traces into threads | |
| Monitor | Tracking costs and user sentiment | |
| Monitor | Online Evals vs. Insights | |
| Monitor | Alerting | |
