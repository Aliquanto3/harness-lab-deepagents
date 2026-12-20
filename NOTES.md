# Notes de conception

Une ligne par choix, au fil des briques : la date, la brique, le choix, et pourquoi.

## create_agent ou deepagents

Pour chaque brique : ce que `create_agent` fait seul, ce que `deepagents` ajoute, et ce que ça coûte (tokens, appels, complexité). Les colonnes « Tag » et « Version deepagents » donnent le tag git de la brique et la version de `deepagents` avec laquelle elle a été vérifiée.

| Tag | Version deepagents | Brique | `create_agent` | `deepagents` | Constat |
|---|---|---|---|---|---|

## Mesures

Résultats de la campagne décrite dans le [protocole de comparaison des briques](docs/protocoles/comparaison-briques.md). Une ligne par brique mesurée (01 à 08), à remplir en semaine 7.

| Brique | Tag | deepagents | Modèle | Tokens (`create_agent` / `deepagents`) | Appels | Latence médiane | Coût | Expérience LangSmith (lien) |
|---|---|---|---|---|---|---|---|---|

## Journal des choix

