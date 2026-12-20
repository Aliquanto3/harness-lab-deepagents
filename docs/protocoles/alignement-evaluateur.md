# Alignement de l'évaluateur : accord corrigé du hasard

Fiche de méthode pour la semaine 7. Elle couvre le sous-thème d'examen « Evaluator alignment » de la LCAE. Elle ajoute ce que LangSmith ne montre pas : l'accord corrigé du hasard (kappa de Cohen). Elle ne contient aucun code : le juge et le calcul sont écrits par Anaël.

Faits LangSmith vérifiés dans la documentation le 2026-12-20. Sites permis à l'examen : smith.langchain.com, docs.langchain.com, references.langchain.com, academy.langchain.com.

## 1. Pourquoi

Un LLM juge (LLM-as-judge) note les sorties de l'agent. Si on ne mesure pas sa fiabilité, on ne sait pas ce que valent les scores qu'il produit. L'alignement consiste à comparer ses verdicts à ceux d'un expert humain, puis à corriger son prompt.

LangSmith calcule un score d'alignement : le pourcentage d'exemples où le juge et l'humain donnent le même verdict. Ce pourcentage est brut. Il ne corrige pas le hasard. Un juge paresseux peut donc avoir un bon score sans rien mesurer.

Source : [Align Evaluator](https://docs.langchain.com/langsmith/improve-judge-evaluator-feedback).

## 2. Exemple chiffré : classes déséquilibrées

20 exemples annotés par l'humain : 18 « pass » et 2 « fail ». Le juge répond toujours « pass ».

Tableau de contingence (lignes : humain ; colonnes : juge) :

| | juge pass | juge fail | total |
|---|---|---|---|
| humain pass | 18 | 0 | 18 |
| humain fail | 2 | 0 | 2 |
| total | 20 | 0 | 20 |

Calcul :

- Accord observé : p_o = (18 + 0) / 20 = 0,90, soit 90 %.
- Accord attendu par hasard : p_e = somme, pour chaque classe, du produit des marges (part de l'humain × part du juge).
  - pass : 0,90 × 1,00 = 0,90
  - fail : 0,10 × 0,00 = 0,00
  - p_e = 0,90 + 0,00 = 0,90
- Kappa : (p_o − p_e) / (1 − p_e) = (0,90 − 0,90) / (1 − 0,90) = 0 / 0,10 = **0**.

Lecture : 90 % d'accord brut, mais le juge n'apporte rien par rapport au hasard. Le kappa le montre, le pourcentage le cache.

## 3. Exemple chiffré : classes équilibrées

10 exemples (version réduite pour le calcul) : 5 « pass » et 5 « fail » pour l'humain. Le juge se trompe 2 fois : il dit « fail » sur 1 « pass » humain et « pass » sur 1 « fail » humain.

| | juge pass | juge fail | total |
|---|---|---|---|
| humain pass | 4 | 1 | 5 |
| humain fail | 1 | 4 | 5 |
| total | 5 | 5 | 10 |

Calcul :

- p_o = (4 + 4) / 10 = 0,80, soit 80 %.
- p_e = 0,50 × 0,50 + 0,50 × 0,50 = 0,25 + 0,25 = 0,50.
- kappa = (0,80 − 0,50) / (1 − 0,50) = 0,30 / 0,50 = **0,60**.

Comparaison : ici le hasard donne 50 % d'accord, donc le pourcentage brut (80 %) et le kappa (0,60) racontent la même histoire, et l'écart entre eux est modéré. Avec 18 / 2, le pourcentage (90 %) et le kappa (0) divergent totalement. C'est pourquoi LangSmith conseille au moins 20 exemples « balanced in both 0 and 1 labels », représentatifs de la production.

## 4. Lecture du résultat

Ne pas comparer à un seuil absolu. Comparer au plafond humain : l'accord entre deux annotateurs, ou entre Anaël et lui-même à une semaine d'écart. Un juge ne peut pas raisonnablement dépasser la cohérence des humains qui l'ont étalonné.

Repères conventionnels de Landis et Koch (1977), souvent cités et discutés, pas une règle :

| Kappa | Qualification |
|---|---|
| < 0 | pire que le hasard |
| 0,00 à 0,20 | faible (slight) |
| 0,21 à 0,40 | passable (fair) |
| 0,41 à 0,60 | modéré (moderate) |
| 0,61 à 0,80 | substantiel (substantial) |
| 0,81 à 1,00 | presque parfait (almost perfect) |

Le kappa dépend de la répartition des classes et du nombre d'exemples : avec 20 exemples, l'incertitude est grande. Consigner aussi le pourcentage brut.

## 5. Pas à pas de la semaine 7

1. Constituer 20 exemples équilibrés (10 / 10) depuis `agent_cases.yaml`, représentatifs de l'usage réel.
2. Envoyer les runs ou les expériences dans une file d'annotation avec **Add to Queue**, puis noter chaque exemple (verdict humain). Doc : [Align Evaluator](https://docs.langchain.com/langsmith/improve-judge-evaluator-feedback).
3. Ajouter les exemples notés avec **Add to Reference Dataset**. Même doc.
4. Ouvrir l'**Evaluator Playground**, lancer **Start Alignment**, lire le score d'alignement, corriger le prompt du juge, recommencer. Les modifications du prompt ne sont pas enregistrées par défaut : les sauvegarder explicitement (emplacement exact du bouton : à vérifier dans l'interface). Même doc.
5. Exporter les verdicts juge et humain (procédure d'export : à vérifier dans l'interface).
6. Calculer le kappa. Code écrit par Anaël, 5 à 10 lignes (`sklearn.metrics.cohen_kappa_score` est une option). Ne pas l'écrire dans cette fiche.
7. Consigner dans NOTES.md le pourcentage brut ET le kappa, avec la version du prompt du juge.

Cela vaut pour les évaluateurs hors ligne (onglet Evaluators d'un dataset) et en ligne (Tracing > Online Evaluators).

Page voisine : les corrections humaines peuvent être réinjectées en exemples few-shot (5 par défaut ; non disponible pour les evaluators du prompt hub ni pour les decision models) : [Create few-shot evaluators](https://docs.langchain.com/langsmith/create-few-shot-evaluators).

## 6. Pièges

- Sur-apprentissage : un prompt réglé sur 20 exemples colle à leur bruit (« without overfitting to noise »). Garder des exemples de contrôle jamais utilisés pendant l'alignement, et y mesurer le kappa final.
- Prompt non sauvegardé : les modifications ne sont pas enregistrées par défaut.
- Classes déséquilibrées : le pourcentage brut devient trompeur (section 2). Équilibrer ou rapporter le kappa.
- Annoter seul : un seul annotateur ne donne pas de plafond humain. Prévoir une seconde annotation à une semaine d'écart.

## 7. Lien avec l'examen

Questions types sur l'alignement : voir le gabarit de révision dans `docs/revision/` (GABARIT.md). Elles ne sont pas écrites ici.

## 8. Prolongement

Le module 1 « Mesurer la mesure » d'EvalDojo (dépôt `eval-dojo`, en conception) approfondit ce sujet. Il n'est pas public : pas de lien.
