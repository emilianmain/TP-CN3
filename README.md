# Quelle note viser ?

Emilian Main · EPF · 2A · Numérique 3

## Contexte et objectif

Quand il reste une seule évaluation, la moyenne actuelle ne suffit pas pour
connaître la note à obtenir. Le programme calcule la plus petite note au
centième qui permet d'atteindre une moyenne choisie. Il s'agit d'une simulation
de moyenne pondérée. Les décisions de jury et les règles de compensation ne
sont pas modélisées.

## Exécution rapide

1. Extraire le dossier du projet si nécessaire.
2. Ouvrir `Simulateur.html` dans Safari, Firefox ou Chrome. Aucun serveur
   ni compte n'est nécessaire. Les données restent dans la page.
3. Remplacer les notes et les coefficients de l'exemple. Le calcul se met à
   jour à chaque saisie. Utiliser le curseur pour essayer une autre note.
4. Recharger l'exemple pour retrouver les valeurs initiales.

## Exécution dans AlgoBox

- Ouvrir le fichier natif `src/objectif.alg` avec **Fichier > Ouvrir** dans
  [AlgoBox](https://www.xm1math.net/algobox/). Choisir **Tester l'algorithme**,
  puis **Lancer l'algorithme**.
- La source lisible est `src/objectif.algo`. Pour l'utiliser directement,
  ouvrir le fichier dans un éditeur de texte et copier tout le contenu.
  Dans un document vierge d'AlgoBox, passer en mode éditeur de texte,
  remplacer le squelette par ce contenu et cliquer sur **Vérifier Code**.
- Entrer le nombre de notes, puis chaque note suivie de son coefficient.
  Terminer par la moyenne visée et le coefficient du dernier contrôle.
  Dans AlgoBox, utiliser le point pour les décimales. Dans la page web,
  le point et la virgule conviennent.
- La version native et la source texte expriment le même algorithme.
  Le fichier HTML en propose une implémentation indépendante en JavaScript.

## Exemple

Les valeurs à saisir dans AlgoBox, une à la fois, sont
`2 → 12 → 2 → 15 → 1 → 14 → 2`.

| Donnée | Note sur 20 | Coefficient |
| --- | ---: | ---: |
| Évaluation 1 | 12 | 2 |
| Évaluation 2 | 15 | 1 |
| Objectif de moyenne et poids du dernier contrôle | 14 | 2 |

La moyenne vaut (12 × 2 + 15) / 3 = **13**. Pour obtenir 14 au total,
il manque 14 × 5 − 39 = 31 points pondérés. Il faut donc **15,50/20**.
Avec 0 ou 20 au dernier contrôle, les moyennes finales seraient 7,80 et 15,80.

## Fonctionnalités et limites

- De 1 à 30 notes sur 20, avec au plus deux décimales.
- Coefficients entiers compris entre 1 et 100. Même règle pour le contrôle restant.
- Une note ou une cible hors limites est à corriger. Une note égale à zéro est valide.
- Les moyennes affichées sont arrondies au centième le plus proche.
- La comparaison avec la cible se fait avant tout arrondi d'affichage.
  La note minimale est arrondie au centième supérieur.
- Les deux cas extrêmes sont signalés si 0 suffit ou si 20 ne suffit pas.

## Calcul

Le programme accumule les points en centièmes pour travailler sur des entiers.
Si P est le total pondéré en centièmes, C le poids déjà évalué, T la cible en
centièmes et f le dernier coefficient, il manque D = T × (C + f) − P.
La cible est garantie si D ≤ 0 et impossible si D > 2000 × f.
Sinon, le plus petit nombre entier de centièmes nécessaire est
`floor((D + f - 1) / f)`. Une division par 100 donne la note sur 20.

## Technologies et vérification

- AlgoBox pour le calcul séquentiel. Les instructions sont disponibles en texte et en XML natif.
- HTML, CSS et JavaScript pour le simulateur hors ligne, sans bibliothèque externe.
- Git pour les versions et GitHub pour le dépôt distant.
- [Cas de test et résultats attendus](TESTS.md) pour reproduire les contrôles.

