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

| Étape | Briques de HarnessLab | Primitives LangChain / Deep Agents | État |
|---|---|---|---|
| Construire | LLM nu, prompt système, mémoire courte et globale | `create_agent`, `create_deep_agent`, checkpointer, store, `AGENTS.md` | à faire |
| | Outils, MCP | `@tool`, `langchain-mcp-adapters` | à faire |
| | RAG ou recherche agentique, garde-fous | backends de fichiers, sandbox | à faire |
| | Skills, hooks, contexte long, cache | `SKILL.md`, middleware, human in the loop, résumé du contexte, cache de prompt | à faire |
| | Sous-agent | sous-agents Deep Agents | à faire |
| Évaluer | Évaluer l'agent | datasets LangSmith, évaluateurs par code et LLM juge, expériences, évals en CI | à faire |
| Déployer | (nouveau) | Agent Server, assistants, threads, authentification et autorisation, secrets | à faire |
| Surveiller | Dépense, cache | traces, threads, coûts, Online Evals, Insights, alertes | à faire |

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

**Status: in development, not usable yet.** This repository rebuilds the building blocks of [HarnessLab](https://github.com/Aliquanto3/harness-lab) (memory, system prompt, tools, RAG, MCP, skills, hooks, sub-agent, context compression, cache) by hand with LangChain, Deep Agents and LangSmith. It covers the whole agent lifecycle: build, test, deploy and monitor. It reuses HarnessLab's content (scenarios, prompts, skills, eval cases), not its code. Each HarnessLab training module becomes a LangSmith *assistant*, a named configuration of a single configurable agent. The code is written by hand, with AI used only to explain, review and quiz, as preparation for the LangChain Certified Agent Engineer exam. Licensed under Apache 2.0.
