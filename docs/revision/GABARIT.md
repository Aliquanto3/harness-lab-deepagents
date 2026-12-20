# Gabarit des questions de révision

Chaque brique terminée reçoit 5 questions au format de l'examen LCAE. Ce fichier donne les règles d'écriture et les blocs à copier. Le fichier d'une brique s'appelle `brique-NN-<nom>.md`, comme son tag git. Une brique bonus s'appelle `bonus-<nom>.md`, même format.

## Règles d'écriture

- Question et choix en anglais, comme à l'examen.
- 4 choix, A à D, une seule bonne réponse.
- Au moins un distracteur-piège plausible : une idée fausse fréquente.
- Pas de « all of the above », pas de négation piégeuse.
- Préférer un scénario à une définition.
- Sur les 5 questions d'une brique, viser au moins :
  - une question **scénario** (une situation, un choix à faire) ;
  - une question **doc** (réponse à retrouver dans la documentation permise à l'examen) ;
  - une question **LangSmith**, quand la brique s'y prête (se résout en naviguant dans l'interface).
- Ne jamais recopier une question de l'examen d'entraînement officiel ni des quiz des cours (droits de LangChain).
- Vérifier la réponse dans la documentation et noter la version de `deepagents` utilisée.

## En-tête d'un fichier de brique

```markdown
# Brique NN : <titre de la brique>

- Tag git : `brique-NN-<nom>`
- Brique : [<dossier ou fichier de la brique>](<lien relatif vers la brique, depuis `docs/revision/` : `../../<chemin>`>)

<bloc question 1>

<bloc question 2>

<bloc question 3>

<bloc question 4>

<bloc question 5>
```

## Bloc d'une question

À copier cinq fois. Laisser la ligne vide après `</summary>` : sans elle, GitHub n'affiche pas le Markdown de la correction.

````markdown
### Question <n>

- Domaine LCAE : <Build | Test | Deploy | Monitor>
- Focus area officielle : <intitulé exact de la liste du guide d'examen officiel (PDF de la page LCAE, lu le 2026-12-20), reprise dans README.md>
- Type : <concept | scénario | doc | LangSmith>
- Version de `deepagents` vérifiée : <x.y.z>
- Date : <AAAA-MM-JJ>

<Énoncé en anglais>

- A. <choix>
- B. <choix>
- C. <choix>
- D. <choix>

<details>
<summary>Réponse</summary>

**Bonne réponse : <lettre>.** <Pourquoi.>

- A : <pourquoi c'est faux, ou « correct »>
- B : <pourquoi c'est faux : préciser l'idée fausse si c'est le piège>
- C : <pourquoi c'est faux>
- D : <pourquoi c'est faux>

Documentation : <URL>

</details>
````
