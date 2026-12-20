# HarnessLab Deep Agents

> 🟡 **En développement.** Rien n'est encore utilisable : le dépôt avance brique par brique, d'après la feuille de route ci-dessous.

[HarnessLab](https://github.com/Aliquanto3/harness-lab) montre, brique par brique, ce qu'un harnais agentique ajoute à un LLM nu. Ses briques sont écrites de zéro : mémoire, prompt système, outils, RAG, MCP, skills, hooks, sous-agent, compression du contexte, cache.

Ce dépôt reconstruit **les mêmes briques avec LangChain, Deep Agents et LangSmith**, et couvre tout le cycle de vie d'un agent : le construire, l'évaluer, le déployer, le surveiller en production. On voit ainsi, pour chaque brique, ce qu'un framework du marché fait à notre place, ce qu'il impose, et ce qu'il coûte.

*English summary at the end.*

## Principe

- **Code écrit à la main**, en mode centaure : l'IA explique, relit et pose des questions, mais n'écrit pas le code de l'agent. Le projet sert de préparation à la certification [LangChain Certified Agent Engineer](https://academy.langchain.com/pages/certifications-lcae).
- **Un seul agent configurable** : chaque brique s'allume par configuration. Chaque module du programme de HarnessLab devient un *assistant* LangSmith, c'est-à-dire une configuration nommée du même agent.
- **Le contenu de HarnessLab est réutilisé, pas son code** : scénarios, prompts, skills, serveur MCP local et cas d'évaluation.
- Pour chaque brique, [NOTES.md](NOTES.md) consigne ce que `create_agent` fait seul et ce que `deepagents` ajoute.

## Feuille de route

| Étape | Domaine LCAE | Briques de HarnessLab | Primitives LangChain / Deep Agents | État |
|---|---|---|---|---|
| Construire | Build | LLM nu, prompt système, mémoire courte et globale | `create_agent` contre `create_deep_agent`, checkpointer, store, `AGENTS.md` | à faire |
| | Build | Outils, MCP | `@tool`, `langchain-mcp-adapters` | à faire |
| | Build | RAG ou recherche agentique, garde-fous | backends de fichiers, sandbox | à faire |
| | Build | Skills, hooks, contexte long, cache | `SKILL.md`, middleware, human in the loop, context engineering pour agents longs (résumé du contexte), cache de prompt | à faire |
| | Build | Sous-agent | sous-agents Deep Agents | à faire |
| Évaluer | Test | Évaluer l'agent | datasets LangSmith et ajout d'exemples, évaluateurs par code et LLM juge, expériences et lecture des résultats ([protocole de comparaison des briques](docs/protocoles/comparaison-briques.md)), évals en CI | à faire |
| | Test | (nouveau) : fiabilité du juge | [alignement de l'évaluateur](docs/protocoles/alignement-evaluateur.md), évaluateurs en ligne (online) contre hors ligne (offline) | à faire |
| Déployer | Deploy | (nouveau) | Agent Server, vocabulaire du déploiement (graph, deployment, revision, assistant, thread, run) | à faire |
| | Deploy | (nouveau) | authentification et autorisation, secrets, service multi-région (multi-region serving), durabilité du stockage (checkpointer et store Postgres) | à faire |
| Surveiller | Monitor | Dépense, cache | traces, threads, coûts, Online Evals, Insights, alertes | à faire |
| | Monitor | (nouveau) | suivi du sentiment des utilisateurs | à faire |

Le programme de l'examen vient du guide d'examen officiel, en PDF sur la [page de la certification LCAE](https://academy.langchain.com/pages/certifications-lcae) : 40 QCM, quatre domaines (Build, Test, Deploy, Monitor) à 25 % chacun.

## Suivre la construction

Chaque brique terminée reçoit un tag git annoté `brique-NN-<nom>` (NN sur deux chiffres, nom en minuscules avec tirets). Une brique bonus, tirée d'un exemple officiel, reçoit `bonus-<nom>`. Ces tags sont distincts des versions `vX.Y.Z` du projet. Les exemples officiels candidats (briques bonus et cas de déploiement) sont décrits dans [docs/exemples-officiels.md](docs/exemples-officiels.md).

| Tag | Brique |
|---|---|
| `brique-01-llm-memoire` | LLM nu, prompt système, mémoire |
| `brique-02-outils` | Outils |
| `brique-03-rag` | RAG ou recherche agentique, garde-fous |
| `brique-04-mcp` | MCP |
| `brique-05-skills-hooks` | Skills, hooks |
| `brique-06-sous-agent` | Sous-agent |
| `brique-07-contexte-long` | Contexte long |
| `brique-08-cache` | Cache |
| `brique-09-evaluer` | Évaluer |
| `brique-10-deployer` | Déployer |
| `brique-11-surveiller` | Surveiller |

Pour remonter l'historique comme un cours :

```bash
git tag -l "brique-*" -n3                         # lister les briques et leur message
git switch --detach brique-02-outils              # se placer dans l'état d'une brique
git diff brique-01-llm-memoire brique-02-outils   # voir ce que la brique ajoute
```

La version de `deepagents` de chaque brique est notée dans [NOTES.md](NOTES.md). Des questions de révision au format de l'examen, par brique, sont prévues dans [docs/revision/](docs/revision/README.md). Le script `scripts/tag-brique.ps1` crée le tag et affiche la ligne à y reporter.

## Installation

Pour le développement, avec [uv](https://docs.astral.sh/uv/) et Python 3.13 :

```powershell
git clone https://github.com/Aliquanto3/harness-lab-deepagents.git
cd harness-lab-deepagents
uv sync
Copy-Item .env.example .env
```

Renseignez ensuite `.env` : une clé LangSmith (région US par défaut ; pour un compte EU, voir le commentaire de `.env.example`) et la clé du fournisseur de modèle.

## Licence

Distribué sous [licence Apache 2.0](LICENSE). Conservez le fichier [NOTICE](NOTICE) et citez « HarnessLab Deep Agents, par Anaël Yahi » avec un lien vers ce dépôt.

---

## English summary

**Status: in development, not usable yet.** This repository rebuilds the building blocks of [HarnessLab](https://github.com/Aliquanto3/harness-lab) (memory, system prompt, tools, RAG, MCP, skills, hooks, sub-agent, context compression, cache) by hand with LangChain, Deep Agents and LangSmith. It covers the whole agent lifecycle: build, test, deploy and monitor. It reuses HarnessLab's content (scenarios, prompts, skills, eval cases), not its code. Each HarnessLab training module becomes a LangSmith *assistant*, a named configuration of a single configurable agent. The code is written by hand, with AI used only to explain, review and quiz, as preparation for the LangChain Certified Agent Engineer exam. The roadmap maps each step to the four LCAE exam domains, and review questions per block (exam format) are planned under `docs/revision/`. Licensed under Apache 2.0.
