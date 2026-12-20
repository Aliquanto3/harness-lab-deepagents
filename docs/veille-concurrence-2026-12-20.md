<!-- Veille concurrentielle du 2026-12-20, faite depuis la recherche par topic GitHub et le web. Synthèse des dix projets : https://claude.ai/artifact/V3WtjaFGqRpjUdtVXCkREA -->

# harness-lab-deepagents

**Objectif initial** : reconstruire à la main, avec LangChain, Deep Agents et LangSmith, les briques de HarnessLab (mémoire, prompt système, outils, MCP, RAG, skills, hooks, sous-agent, contexte long, cache) sur tout le cycle de vie d'un agent (construire, évaluer, déployer, surveiller), pour montrer ce qu'un framework fait à notre place, ce qu'il impose et ce qu'il coûte. Public : Anaël d'abord, en préparation de la certification LangChain Certified Agent Engineer (LCAE), puis les visiteurs de la vitrine pédagogique.
**Topics étudiés** : ai-agents, deepagents, langchain, langgraph, langsmith.

## Concurrents principaux

Étoiles et dates relevées le 2026-12-20 sur GitHub.

| Concurrent (lien) | Type / maturité | Features | Fond technique | Interface |
|---|---|---|---|---|
| [LangChain Academy](https://academy.langchain.com/) + dépôt [langchain-academy](https://github.com/langchain-ai/langchain-academy) | Cours officiels gratuits ; dépôt 3,1 k★, actif (2026-11-24) | Les six cours prérequis de la LCAE : LangChain, Deep Agents, évals, déploiement de « managed agents », surveillance en production, Agent Server | Programme calé sur l'examen ; un dossier `studio` par module avec les graphes à ouvrir dans LangGraph Studio | Vidéos + notebooks Jupyter, `pip install`, consignes Windows PowerShell ; un examen blanc officiel |
| [deep-agents-from-scratch](https://github.com/langchain-ai/deep-agents-from-scratch) | Tutoriel officiel, 858★, dernier push 2026-08-11 (ralentit) | Reconstruit les primitives de Deep Agents en cinq notebooks : `create_agent`, liste de tâches, fichiers virtuels, sous-agents, agent de recherche complet | Même démarche que le projet (refaire pour comprendre), mais limitée au « construire », sans éval ni déploiement | `uv sync` puis `uv run jupyter notebook` ; LangGraph Studio pour l'agent final |
| [deepagents](https://github.com/langchain-ai/deepagents) (exemples officiels) | Bibliothèque, 32,1 k★, v0.7.53 du 2026-12-14 : sorties très fréquentes | 15 exemples, dont `deep_research`, `rubric_middleware`, `better-harness`, `llm-wiki`, `async-subagent-server`, quatre `deploy-*` | Montre l'usage « officiel » des nouveautés (rubriques de notation, sous-agents asynchrones) avant qu'elles n'arrivent dans les cours | Code d'exemple seul, sans progression pédagogique |
| [deepagents-in-action](https://github.com/datawhalechina/deepagents-in-action) (Datawhale) | Livre ouvert en chinois, 3,1 k★, actif (2026-11-24) | 17 chapitres : harnais, fichiers virtuels, planification, sous-agents (synchrones, asynchrones, dynamiques), skills, mémoire longue, human in the loop, sandbox, permissions, MCP, rubriques, streaming | **Chaque chapitre indique la version de `deepagents` avec laquelle il a été vérifié** ; schéma d'architecture des trois couches (Deep Agents, LangChain, LangGraph) | Site web par chapitre, modèle d'expérience par chapitre, guide de débogage par traces LangSmith |
| [langchain-course](https://github.com/emarco177/langchain-course) (Eden Marco) | Cours par projets, 1,9 k★, actif (2026-12-19) | Agent de recherche avec `create_agent`, « agents sous le capot » (boucle ReAct), RAG, middleware de routage de modèles | **Une branche par projet, un commit par leçon** : on remonte l'historique pour suivre la construction | `uv sync`, `uv run python main.py` ; pas de notebook |
| [Hugging Face Agents Course](https://github.com/huggingface/agents-course) | Cours gratuit, 36,8 k★, actif (2026-12-01) | Bases des agents, trois frameworks comparés (smolagents, LlamaIndex, LangGraph), bonus observabilité et évaluation, RAG agentique | **Projet final évalué automatiquement sur un benchmark, avec classement des élèves** et certificat | Pages de cours + notebooks, communauté Discord |
| [AI Agents for Beginners](https://github.com/microsoft/ai-agents-for-beginners) (Microsoft) | Cours gratuit, 83,6 k★, actif (2026-12-19) | 18 leçons indépendantes, du concept à l'agent hébergé | Microsoft Agent Framework et Foundry : enseigne un écosystème, comme le projet enseigne celui de LangChain | Plus de 50 traductions (dont le français), guide d'étude avec questions de révision par leçon |

**Abandonnés** : [agents-from-scratch](https://github.com/langchain-ai/agents-from-scratch) (officiel, 2,5 k★, archivé) et [deepagents-quickstarts](https://github.com/langchain-ai/deepagents-quickstarts) (archivé, « REPO MOVED »). Ne pas les citer comme références.
**Frameworks alternatifs** (points de comparaison, pas concurrents pédagogiques) : [OpenAI Agents SDK](https://github.com/openai/openai-agents-python) 31,4 k★, [smolagents](https://github.com/huggingface/smolagents) 30,9 k★, [Pydantic AI](https://github.com/pydantic/pydantic-ai) 21,8 k★, [Claude Agent SDK](https://github.com/anthropics/claude-agent-sdk-python) 8,8 k★ ; tous actifs en décembre 2026.

## Ce qui distingue déjà le projet

- **La comparaison à trois niveaux** (fait main dans HarnessLab, `create_agent`, `deepagents`) avec son coût en tokens et en appels. Les tutoriels refont les briques (deep-agents-from-scratch) ou les utilisent (Academy), aucun ne chiffre l'écart.
- **Le cycle complet** construire, évaluer, déployer, surveiller. Les cours tiers s'arrêtent presque tous au « construire ».
- **Un seul agent configurable, un assistant LangSmith par module** : colle au vocabulaire de l'examen (assistant, thread, run).
- **Le contenu de HarnessLab réutilisé** (scénarios, cas d'éval, serveur MCP) : chaque brique a déjà sa démonstration sans framework à comparer.
- **Le code écrit à la main** (mode centaure) et le français : rare et crédible pour une vitrine de certification.

## Programme de la certification LCAE

Source officielle : 40 QCM en 120 min, 28/40 pour réussir, quatre domaines à 25 % (construire, tester, déployer, surveiller). Sous-thèmes confirmés par le guide d'examen officiel (PDF lié depuis la page LCAE), identiques au blueprint CertSafari.

| Domaine | Sous-thèmes (guide officiel) | Déjà dans la feuille de route | Manque |
|---|---|---|---|
| Construire | `create_agent` vs `deepagents`, middleware, contexte des agents longs, `AGENTS.md` et `SKILL.md`, sandbox | Tout | — |
| Tester | évaluateurs par code vs LLM juge, en ligne vs hors ligne, expériences, **alignement de l'évaluateur**, ajout d'exemples à un dataset | datasets, juges, expériences, CI | alignement de l'évaluateur, éval en ligne vs hors ligne |
| Déployer | graphe, déploiement, **révision**, assistant, thread, run ; **service multi-région** ; secrets ; authentification vs autorisation ; **durabilité du stockage** | Agent Server, assistants, threads, auth, secrets | révisions et runs, multi-région, durabilité du stockage |
| Surveiller | traces, threads, coûts et **sentiment des utilisateurs**, Online Evals vs Insights, alertes | Tout sauf le sentiment | suivi du sentiment |

Ces manques sont repris dans la feuille de route du README (piste 1).

## Pistes d'inspiration

Classées par rapport gain/effort.

1. **Ajouter à la feuille de route une colonne « domaine LCAE » et les sous-thèmes manquants** (alignement de l'évaluateur, en ligne vs hors ligne, révisions et runs, multi-région, durabilité, sentiment) — source : page officielle LCAE et blueprint CertSafari ; gain : aucune zone de l'examen oubliée ; effort **S**.
2. **Un tag git par brique et la version de `deepagents` notée dans NOTES.md pour chaque brique** — sources : langchain-course (une branche par projet), deepagents-in-action (version vérifiée par chapitre) ; gain : vitrine lisible étape par étape, et reproductible malgré une bibliothèque qui sort une version par semaine ; effort **S**.
3. **Cinq questions de révision par brique**, écrites par Anaël au format de l'examen (QCM avec piège), en plus de l'examen blanc officiel — sources : guide d'étude de Microsoft, examen blanc de l'Academy ; gain : mémorisation par l'auto-test, avec un contenu réutilisable par les visiteurs ; effort **S**.
4. **Rendre la comparaison chiffrée visible** : pour chaque brique, le même scénario HarnessLab passé en version `create_agent` et en version `deepagents`, avec une expérience LangSmith qui aligne tokens, appels et latence, et un tableau dans NOTES.md — sources : deep-agents-from-scratch (refaire pour comprendre), projet final noté du cours Hugging Face ; gain : c'est la promesse unique du projet, et elle couvre au passage le domaine « tester » ; effort **M**.
5. **Traiter l'alignement de l'évaluateur avec un regard critique** : LangSmith mesure l'alignement d'un juge en pourcentage d'accord brut avec l'humain (environ 20 exemples équilibrés conseillés). Montrer aussi l'accord corrigé du hasard, en reprenant le module 1 d'eval-dojo — source : documentation LangSmith « Align Evaluator » ; gain : sous-thème d'examen couvert, et un point de vue que les cours officiels n'ont pas ; effort **S à M**.
6. **Suivre les exemples officiels récents** (`rubric_middleware`, `async-subagent-server`, `better-harness`, les `deploy-*`) comme briques bonus ou comme cas de déploiement — source : dossier `examples` de deepagents ; gain : coller aux nouveautés que l'examen risque d'intégrer, et nourrir l'étape « déployer », la plus mince des cours tiers ; effort **M**.

## Sources

- https://academy.langchain.com/pages/certifications-lcae
- https://www.certsafari.com/langchain/certified-agent-engineer (blueprint tiers, confirmé par le guide d'examen officiel)
- https://academy.langchain.com/ et https://github.com/langchain-ai/langchain-academy
- https://github.com/langchain-ai/deep-agents-from-scratch
- https://github.com/langchain-ai/deepagents (dossier `examples`, release v0.7.53)
- https://github.com/datawhalechina/deepagents-in-action
- https://github.com/emarco177/langchain-course
- https://github.com/huggingface/agents-course
- https://github.com/microsoft/ai-agents-for-beginners
- https://docs.langchain.com/langsmith/improve-judge-evaluator-feedback
- `gh search repos --topic` (ai-agents, deepagents, langchain, langgraph, langsmith) et `gh api repos/…`, le 2026-12-20
