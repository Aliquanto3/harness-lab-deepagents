# Exemples officiels de deepagents : briques bonus et cas de déploiement

Guide pour choisir quels exemples officiels lancer, et à quel moment du plan. Source : dossier `examples` de la branche principale de [langchain-ai/deepagents](https://github.com/langchain-ai/deepagents/tree/main/examples), relevé le 2026-12-20. Dernière version publiée : v0.7.53 du 2026-12-14. Les sorties sont hebdomadaires : revérifier le dossier et la version avant de lancer un exemple.

Ce guide ne contient aucun code d'exemple et rien n'a été exécuté pour l'écrire. Les exemples sont lancés par Anaël. Les prérequis viennent des README des exemples, sauf le plan LangSmith Plus, déduit de la page de prix de LangSmith (Agent Server réservé au plan Plus) ; les modèles viennent des fichiers de code et de configuration des exemples (section 2).

Les libellés de sous-thèmes viennent des 20 focus areas du guide d'examen LCAE, listées dans [docs/revision/README.md](revision/README.md). Les semaines renvoient au plan de préparation (par exemple « semaine 7 du plan »).

## 1. Tableau

| Exemple | Ce qu'il montre | Sous-thème LCAE | Brique HarnessLab | Semaine du plan | Rôle | Prérequis | Coût estimé |
|---|---|---|---|---|---|---|---|
| `rubric_middleware` | `RubricMiddleware` : un juge note le résultat selon une grille et renvoie les critères en échec à l'agent, jusqu'à réussite ou budget épuisé (deux ou trois itérations, `MAX_ITERATIONS`) | Build : Middleware ; Test : Code-based evaluators vs. LLM-as-judge | Brique bonus après la brique 5 (skills et hooks) | 7 | Brique bonus | Clés Anthropic et LangSmith | Local, voir section 2 |
| `async-subagent-server` | Sous-agent asynchrone exposé par un serveur Agent Protocol (FastAPI, `uvicorn`) et un `supervisor.py` | Build : Differences between create_agent and deepagents, Context engineering for long-running agents (un sous-agent isole son contexte) ; Deploy : Deployment terminology (le serveur expose des threads et des runs : `POST /threads`, `POST /threads/{thread_id}/runs`) | Brique 6 (sous-agent) | 5 | Brique bonus | Anthropic requis (modèle retiré à remplacer, voir section 2), Tavily optionnel | Local, voir section 2 |
| `better-harness` | Un agent externe optimise le harnais d'un agent (prompt, outils, skills, middleware) contre des évals pytest ou harbor, avec splits train et holdout ; il garde un changement seulement s'il améliore le score | Test : Running and interpreting experiments (overfitting : train / holdout) | Brique 9 (évaluer) | Après la semaine 7 | Brique bonus | Clé Anthropic (modèle `claude-sonnet-4-6` fixé dans l'exemple) | Le plus cher des exemples, voir section 2 |
| `deploy-coding-agent` | `deepagents deploy`, `AGENTS.md`, skills, MCP via `tools.json`, sandbox LangSmith | Deploy : Deployment terminology, Secret handling ; Build : AGENTS.md and SKILL.md, Sandboxing | Brique 10 (déployer) | 8 et 9 | Cas de déploiement | Clés Anthropic et LangSmith (modèle retiré à remplacer, voir section 2), plan LangSmith Plus | Voir section 2 |
| `deploy-mcp-docs-agent` | Interroge la doc LangChain par MCP (`https://docs.langchain.com/mcp`) et cite la source | Deploy : Deployment terminology, Secret handling | Brique 4 (MCP) et brique 10 | 8 et 9 | Cas de déploiement | Clés Anthropic et LangSmith (modèle retiré à remplacer, voir section 2), plan LangSmith Plus | Voir section 2 |
| `deploy-content-writer` | `deepagents deploy`, mémoire par utilisateur, authentification Supabase dans `deepagents.toml` (cité par le README mais absent du dossier, relevé le 2026-12-20) | Deploy : Authentication vs. authorization, Storage durability | Brique 10 (déployer) | 9 | Cas de déploiement | Clé OpenAI (GPT-4.1), projet Supabase, plan LangSmith Plus | Voir section 2 |
| `deploy-gtm-agent` | Un sous-agent synchrone et un sous-agent asynchrone découverts dans `subagents/`, `mcp.json` | Build : Differences between create_agent and deepagents, Context engineering for long-running agents ; Deploy : Deployment terminology | Brique 6 et brique 10 | Optionnel | Cas de déploiement | Clé OpenAI, plan LangSmith Plus | Voir section 2 |

Autres dossiers, non étudiés ici : `content-builder-agent`, `deep_research`, `downloading_agents`, `llm-wiki`, `nvidia_deep_agent`, `ralph_mode`, `talon`, `text-to-sql-agent`.

## 2. Modèles et coûts

Prix relevés le 2026-12-20 sur la [page de prix d'Anthropic](https://platform.claude.com/docs/en/about-claude/pricing), en dollars par million de tokens (entrée / sortie) : Haiku 5.5 à 0,10 / 0,50 (prompts jusqu'à 100 000 tokens ; au-delà, 0,50 / 2,50), Sonnet 5.5 à 2 / 10, Sonnet 4.6 à 3 / 15. **Claude Sonnet 4.5 est retiré de l'API Anthropic** (il ne reste disponible que sur Amazon Bedrock).

Modèle fixé par chaque exemple (fichiers du dépôt deepagents, relevés le 2026-12-20) :

| Exemple | Modèle par défaut | Comment le changer |
|---|---|---|
| `rubric_middleware` | `anthropic:claude-sonnet-4-6` pour l'agent et pour le juge (`rubric_agent.py`) | Options `--agent-model` et `--grader-model` (le README ne cite que la seconde) |
| `async-subagent-server` | `claude-sonnet-4-5`, en dur dans `server.py` et `supervisor.py` | Modifier ces deux lignes dans sa copie locale : **obligatoire**, le modèle est retiré |
| `better-harness` | `claude-sonnet-4-6` pour l'agent externe et l'agent interne (`deepagents_example.toml`, sections `[experiment]` et `[better_agent]`) | Champs `model` du fichier TOML |
| `deploy-coding-agent`, `deploy-mcp-docs-agent` | `anthropic:claude-sonnet-4-5` (`agent.json`, champ `model_id`) | Modifier `model_id` : **obligatoire**, le modèle est retiré |
| `deploy-content-writer` | `openai:gpt-4.1` (`agent.json`) | Champ `model_id` |
| `deploy-gtm-agent` | `openai:gpt-5.4-nano` (`agent.json`) | Champ `model_id` |

Estimations du 2026-12-20, à remesurer :

- `rubric_middleware` et `async-subagent-server`, 3 exécutions chacun, environ 200 k tokens lus et 10 k écrits par exécution (cumul de tous les appels) : environ 0,15 $ en tout sur Haiku 5.5, tant qu'aucune requête ne dépasse 100 000 tokens, et environ 3 $ sur Sonnet 5.5. `rubric_middleware` laissé sur Sonnet 4.6 : environ 2 à 2,50 $ pour ses 3 exécutions.
- `better-harness` : à part, car sa boucle relance l'agent et les évals à chaque itération. Passer ses deux modèles sur Haiku 5.5 ou Sonnet 5.5, puis mesurer une seule itération (`--max-iterations 1`) avant la boucle complète (3 itérations dans l'exemple).
- `deploy-*` : plan LangSmith Plus, 39 $ par siège et par mois, qui inclut un petit Agent Server serverless sans surcoût ([page de prix de LangSmith](https://www.langchain.com/pricing), relevée le 2026-12-20). Aucun README d'exemple ne parle de plan ni de coût. Sans surcoût si on reste dans le mois déjà prévu aux semaines 8 à 10 du plan.
- `deploy-content-writer` et `deploy-gtm-agent` demandent une clé OpenAI, déjà prévue pour les cours Evals et Monitoring. `deploy-content-writer` demande aussi un projet Supabase.

## 3. Règles

1. Épingler la version de deepagents lue (v0.7.53) et la revérifier avant de lancer : les sorties sont hebdomadaires.
2. Lire le README et le code de l'exemple avant de le lancer.
3. Ne pas exposer `async-subagent-server` hors de la machine : l'exemple est « for demonstration purposes only », sans authentification ni limite de débit.
4. Ne pas copier le code d'un exemple dans HarnessLab sans l'avoir relu et compris : une brique bonus s'écrit, elle ne se recopie pas.

## 4. Lien avec les tags

Une brique bonus terminée reçoit un tag git annoté `bonus-<nom>`, nom en minuscules avec tirets comme pour `brique-NN-<nom>` (voir « Suivre la construction » dans le [README](../README.md)), et ses questions de révision vont dans `docs/revision/bonus-<nom>.md`. Un cas de déploiement n'a pas de tag : il se consigne dans la section « Journal des choix » de [NOTES.md](../NOTES.md).
