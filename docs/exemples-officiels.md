# Exemples officiels de deepagents : briques bonus et cas de déploiement

Guide pour choisir quels exemples officiels lancer, et à quel moment du plan. Source : dossier `examples` de la branche principale de [langchain-ai/deepagents](https://github.com/langchain-ai/deepagents/tree/main/examples), relevé le 2026-12-20. Dernière version publiée : v0.7.53 du 2026-12-14. Les sorties sont hebdomadaires : revérifier le dossier et la version avant de lancer un exemple.

Ce guide ne contient aucun code d'exemple et rien n'a été exécuté pour l'écrire. Les exemples sont lancés par Anaël. Quand une information (prérequis, modèle, coût) manque dans le tableau, c'est qu'elle n'est pas indiquée dans le README de l'exemple.

Les libellés de sous-thèmes viennent des 20 focus areas du guide d'examen LCAE, listées dans [docs/revision/README.md](revision/README.md). Les semaines renvoient au plan de préparation (par exemple « semaine 7 du plan »).

## 1. Tableau

| Exemple | Ce qu'il montre | Sous-thème LCAE | Brique HarnessLab | Semaine du plan | Rôle | Prérequis | Coût estimé |
|---|---|---|---|---|---|---|---|
| `rubric_middleware` | `RubricMiddleware` : un juge note le résultat selon une grille et renvoie les critères en échec à l'agent, jusqu'à réussite ou budget épuisé (deux ou trois itérations, `MAX_ITERATIONS`) | Build : Middleware ; Test : Code-based evaluators vs. LLM-as-judge | Brique bonus après la brique 5 (skills et hooks) | 7 | Brique bonus | Clés Anthropic et LangSmith | Local, voir section 2 |
| `async-subagent-server` | Sous-agent asynchrone exposé par un serveur Agent Protocol (FastAPI, `uvicorn`) et un `supervisor.py` | Build : Differences between create_agent and deepagents, Context engineering for long-running agents (un sous-agent isole son contexte) ; Deploy : Deployment terminology (le serveur expose des threads et des runs : `POST /threads`, `POST /threads/{thread_id}/runs`) | Brique 6 (sous-agent) | 5 | Brique bonus | Anthropic requis, Tavily optionnel | Local, voir section 2 |
| `better-harness` | Un agent externe optimise le harnais d'un agent (prompt, outils, skills, middleware) contre des évals pytest ou harbor, avec splits train et holdout ; il garde un changement seulement s'il améliore le score | Test : Running and interpreting experiments (overfitting : train / holdout) | Brique 9 (évaluer) | Après la semaine 7 | Brique bonus | Clé Anthropic (modèle `claude-sonnet-4-6` fixé dans l'exemple) | Le plus cher des exemples, voir section 2 |
| `deploy-coding-agent` | `deepagents deploy`, `AGENTS.md`, skills, MCP via `tools.json`, sandbox LangSmith | Deploy : Deployment terminology, Secret handling ; Build : AGENTS.md and SKILL.md, Sandboxing | Brique 10 (déployer) | 8 et 9 | Cas de déploiement | Clés Anthropic et LangSmith, plan LangSmith Plus | Voir section 2 |
| `deploy-mcp-docs-agent` | Interroge la doc LangChain par MCP (`https://docs.langchain.com/mcp`) et cite la source | Deploy : Deployment terminology, Secret handling ; Build : AGENTS.md and SKILL.md | Brique 4 (MCP) et brique 10 | 8 et 9 | Cas de déploiement | Clés Anthropic et LangSmith, plan LangSmith Plus | Voir section 2 |
| `deploy-content-writer` | `deepagents deploy`, mémoire par utilisateur, authentification Supabase dans `deepagents.toml` | Deploy : Authentication vs. authorization, Storage durability | Brique 10 (déployer) | 9 | Cas de déploiement | Clé OpenAI (GPT-4.1), projet Supabase, plan LangSmith Plus | Voir section 2 |
| `deploy-gtm-agent` | Un sous-agent synchrone et un sous-agent asynchrone découverts dans `subagents/`, `mcp.json` | Build : Differences between create_agent and deepagents, Context engineering for long-running agents ; Deploy : Deployment terminology | Brique 6 et brique 10 | Optionnel | Cas de déploiement | Clé OpenAI, plan LangSmith Plus | Voir section 2 |

Autres dossiers, non étudiés ici : `content-builder-agent`, `deep_research`, `downloading_agents`, `llm-wiki`, `nvidia_deep_agent`, `ralph_mode`, `talon`, `text-to-sql-agent`.

## 2. Coûts

Estimations du 2026-12-20, à remesurer.

- Exemples locaux hors `better-harness` (`rubric_middleware`, `async-subagent-server`) : 3 exécutions chacun, environ 200 k tokens par exécution. Environ 0,20 $ en tout sur Haiku 5.5, 2 à 4 $ sur Sonnet 5.5.
- Certains exemples fixent leur modèle (`better-harness` : `claude-sonnet-4-6`) ; pour d'autres, le modèle n'est pas indiqué dans le README. Pour payer le prix d'un autre modèle, changer le modèle dans la configuration de l'exemple, quand elle le permet (à vérifier).
- `better-harness` : hors de l'estimation ci-dessus, son modèle étant fixé à `claude-sonnet-4-6` dans sa configuration d'exemple. Mesurer une seule itération (`--max-iterations 1`) avant de lancer la boucle complète (3 itérations dans l'exemple).
- `deploy-*` : plan LangSmith Plus, 39 $ par siège et par mois, relevé le 2026-12-20 dans le plan de préparation, à revérifier sur la page de prix de LangSmith. Sans surcoût si on reste dans le mois déjà prévu aux semaines 8 à 10 du plan.
- `deploy-content-writer` et `deploy-gtm-agent` demandent une clé OpenAI. `deploy-content-writer` demande aussi un projet Supabase. La clé OpenAI est déjà prévue pour les cours Evals et Monitoring.

## 3. Règles

1. Épingler la version de deepagents lue (v0.7.53) et la revérifier avant de lancer : les sorties sont hebdomadaires.
2. Lire le README et le code de l'exemple avant de le lancer.
3. Ne pas exposer `async-subagent-server` hors de la machine : l'exemple est « for demonstration purposes only », sans authentification ni limite de débit.
4. Ne pas copier le code d'un exemple dans HarnessLab sans l'avoir relu et compris : une brique bonus s'écrit, elle ne se recopie pas.

## 4. Lien avec les tags

Une brique bonus terminée reçoit un tag git annoté `bonus-<nom>`, nom en minuscules avec tirets comme pour `brique-NN-<nom>` (voir « Suivre la construction » dans le [README](../README.md)), et ses questions de révision vont dans `docs/revision/bonus-<nom>.md`. Un cas de déploiement n'a pas de tag : il se consigne dans la section « Journal des choix » de [NOTES.md](../NOTES.md).
