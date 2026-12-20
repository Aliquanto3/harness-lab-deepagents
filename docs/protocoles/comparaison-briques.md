# Comparaison chiffrée des briques : create_agent contre deepagents

Fiche de méthode pour les semaines 6 et 7. Elle couvre le domaine Test du guide d'examen LCAE officiel (PDF lié depuis la [page de la certification LCAE](https://academy.langchain.com/pages/certifications-lcae)), en particulier « reading results without overfitting to noise ». Elle ne contient aucun code : le dataset, l'évaluateur et le script d'expérience sont écrits par Anaël.

Faits LangSmith vérifiés dans la documentation le 2026-12-20. Tout détail non vérifié est marqué « à vérifier ». Sites permis à l'examen : smith.langchain.com, docs.langchain.com, references.langchain.com, academy.langchain.com.

## 1. Question posée

Qu'ajoute `deepagents` par rapport à `create_agent` (prompt système, outils de fichiers, liste de tâches, sous-agents, middleware) et combien ça coûte ? On le mesure par brique : tokens, appels au modèle, latence, coût.

## 2. Unité de mesure

Une unité = une brique × une version (`create_agent` ou `deepagents`) × un scénario × 3 répétitions.

- Même modèle, même température, mêmes outils métier des deux côtés.
- Seule la construction de l'agent change.
- Briques mesurées : 01 à 08. La brique 09 « evaluer » est l'outil de mesure, et les briques 10 et 11 (déployer, surveiller) n'ont pas deux versions comparables.

## 3. Dataset

Les scénarios viennent du dépôt HarnessLab : [agent_cases.yaml](https://github.com/Aliquanto3/harness-lab/blob/main/content/agent_cases.yaml). On en tire 3 à 5 exemples par brique, rangés dans un dataset LangSmith. Le budget (section 7) suppose 5 exemples.

## 4. Expérience

Une expérience LangSmith par brique et par version.

- Appel documenté : `client.evaluate(target, data=..., evaluators=[...], experiment_prefix="...", max_concurrency=2)`. Le nom de l'expérience est le préfixe plus un suffixe généré. Source : [evaluation quickstart](https://docs.langchain.com/langsmith/evaluation-quickstart).
- Préfixes : `brique-02-create_agent` et `brique-02-deepagents`, par exemple.
- Métadonnées à poser : `brique`, `version`, `deepagents_version`, `modele`. Le paramètre exact de `evaluate` pour les passer est à vérifier dans la doc. La doc renvoie à la section sur l'ajout de métadonnées de [filter-experiments-ui](https://docs.langchain.com/langsmith/filter-experiments-ui).
- Répétitions : `num_repetitions=3`, paramètre documenté de `evaluate` et `aevaluate`. Source : [repetition](https://docs.langchain.com/langsmith/repetition).
- Comparaison : vue de comparaison d'expériences, avec les vues Compact, Full et Diff (Diff pour 2 expériences) et « Set as source experiment », qui colore régressions et améliorations par clé de feedback. Source : [compare-experiment-results](https://docs.langchain.com/langsmith/compare-experiment-results).

## 5. Mesures et où les lire

| Mesure | Où la lire dans LangSmith |
|---|---|
| Tokens d'entrée, de sortie, lus en cache | Arbre de trace : `usage_metadata` (`input_tokens`, `output_tokens`, `total_tokens`, `input_token_details` avec `cache_read` et `cache_creation`). Colonnes de métriques de l'expérience : à vérifier dans l'interface. |
| Nombre d'appels au modèle | Arbre de trace : compter les runs de type LLM. Colonne dédiée : à vérifier dans l'interface. |
| Nombre d'appels d'outils | Arbre de trace : compter les runs de type outil. |
| Latence (médiane et p90) | Latence de chaque run dans la trace ou dans les colonnes de l'expérience (à vérifier dans l'interface). Médiane et p90 sur les 3 répétitions : à calculer par Anaël. |
| Coût estimé | Calculé par LangSmith depuis les tokens et sa table de prix, d'après `ls_provider` et `ls_model_name`. Les lectures de cache sont tarifées à part. Un changement de prix ne recalcule pas les traces déjà enregistrées. Source : [cost-tracking](https://docs.langchain.com/langsmith/cost-tracking). |
| Taux de réussite | Score de feedback d'un évaluateur par code (« tâche terminée »), affiché dans la table de l'expérience. |

La doc n'agrège que les scores de feedback entre répétitions : la table affiche leur moyenne, et un clic montre les runs et l'écart type. Elle ne dit rien de l'agrégation pour la latence ni pour les tokens. Ces agrégats se calculent donc à partir des traces, ou se lisent dans l'interface si elle les propose (à vérifier).

## 6. Lecture des résultats

- Un écart entre `create_agent` et `deepagents` n'est retenu que s'il dépasse la dispersion entre les 3 répétitions. Sinon, c'est du bruit.
- Rapporter un écart (étendue ou écart type), jamais une valeur unique.
- Noter la version de `deepagents` dans les métadonnées et dans [NOTES.md](../../NOTES.md) : elle correspond au tag de la brique (voir la section « Suivre la construction » du [README](../../README.md)).
- 3 répétitions sont un minimum. Si l'écart reste du même ordre que la dispersion, ne pas conclure.

## 7. Budget

Estimé le 2026-12-20, avec les prix par million de tokens de la page de prix Anthropic (relevés le même jour).

Hypothèses par exécution :

| Version | Tokens lus | Tokens écrits |
|---|---|---|
| `deepagents` | 25 000 | 1 500 |
| `create_agent` | 5 000 | 1 000 |

Nombre d'exécutions : 8 briques × 2 versions × 5 scénarios × 3 répétitions = 240, soit 120 par version.

Volumes :

- `deepagents` : 120 × 25 000 = 3,00 M lus ; 120 × 1 500 = 0,18 M écrits.
- `create_agent` : 120 × 5 000 = 0,60 M lus ; 120 × 1 000 = 0,12 M écrits.
- Total : 3,60 M lus et 0,30 M écrits.

Coût :

| Modèle | Prix entrée / sortie | Calcul | Total |
|---|---|---|---|
| Haiku 5.5 | 0,10 $ / 0,50 $ | 3,6 × 0,10 + 0,30 × 0,50 = 0,36 + 0,15 = 0,51 $ | environ 0,50 $ |
| Sonnet 5.5 | 2 $ / 10 $ | 3,6 × 2 + 0,30 × 10 = 7,20 + 3,00 = 10,20 $ | environ 10 $ |

Réserves :

- Le cache de prompt réduit encore ces montants (les lectures de cache sont moins chères que l'entrée).
- Le modèle principal n'est pas encore choisi : c'est une décision ouverte du plan.
- Ce sont des hypothèses. À remesurer après la première brique, et à remplacer par les valeurs de LangSmith.

Quota LangSmith : le plan Developer gratuit donne 5 000 traces par mois, partagées avec les labs des cours. Une campagne fait 240 exécutions, donc au moins 240 traces. Si les runs d'évaluateurs comptent comme des traces séparées (à vérifier), on arrive à environ 480 (un évaluateur par exécution). Dans les deux cas, la campagne reste très en dessous du quota, mais chaque nouvelle campagne s'ajoute au total du mois.

## 8. Pas à pas pour Anaël

- Semaines 1 à 5 : pour chaque brique, garder les deux versions (`create_agent` et `deepagents`) et poser le tag `brique-NN-<nom>`.
- Semaine 6 : construire le dataset LangSmith à partir de [agent_cases.yaml](https://github.com/Aliquanto3/harness-lab/blob/main/content/agent_cases.yaml), puis écrire l'évaluateur par code (tâche terminée).
- Semaine 7 : lancer la campagne (une expérience par brique et par version, `num_repetitions=3`), calculer médiane, p90 et écart, puis remplir le tableau « Mesures » de [NOTES.md](../../NOTES.md).
