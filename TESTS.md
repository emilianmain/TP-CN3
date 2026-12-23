# Vérification du simulateur

Dans AlgoBox, saisir les valeurs de gauche à droite, une par invite.
La première valeur donne l'effectif. Chaque paire suivante contient une note
et son coefficient. Les deux valeurs finales donnent la cible et le dernier
coefficient. Pour la page web, renseigner ces mêmes valeurs dans les champs.
Les bornes indiquent les moyennes finales obtenues avec 0 et avec 20.

| Cas | Entrées AlgoBox | Moyenne | Bornes | Résultat attendu |
| --- | --- | ---: | --- | --- |
| 01 · Coefficients différents | `2 12 2 15 1 14 2` | 13,00 | 7,80 à 15,80 | 15,50 |
| 02 · Cible garantie | `1 18 2 10 1` | 18,00 | 12,00 à 18,67 | 0 suffit |
| 03 · Cible impossible | `1 8 3 12 1` | 8,00 | 6,00 à 11,00 | Impossible |
| 04 · Limite supérieure | `1 10 1 15 1` | 10,00 | 5,00 à 15,00 | 20,00 exactement |
| 05 · Décimale périodique | `1 8 1 10 3` | 8,00 | 2,00 à 17,00 | 10,67 |
| 06 · Limite inférieure | `1 20 1 10 1` | 20,00 | 10,00 à 20,00 | 0 suffit exactement |
| 07 · Notes décimales | `2 12.5 2 9.75 1 12 2` | 11,58 | 6,95 à 14,95 | 12,63 |
| 08 · Arrondi trompeur | `1 9.99 1 10 2` | 9,99 | 3,33 à 16,66 | 10,01 |
| 09 · Effectif maximal | 30 fois la paire 10 et 100, cible 10, dernier coefficient 100 | 10,00 | 9,68 à 10,32 | 10,00 |
| 10 · Reprise après erreur | Après corrections, `1 10 1 10 1` | 10,00 | 5,00 à 15,00 | 10,00 |

## Contrôles à effectuer

- **Cas 01.** La somme des coefficients est 3 avant le contrôle et 5 ensuite.
  La note 15,50 conduit à (39 + 31) / 5 = 14.
- **Cas 05.** À 10,66, la moyenne est 9,995. À 10,67, elle est 10,0025.
  Le verdict doit donc changer entre ces deux centièmes.
- **Cas 08.** Dans la page web, abaisser le curseur de 10,01 à 10,00.
  La moyenne exacte vaut alors 29,99 / 3. Elle est inférieure à 10 même si
  l'affichage arrondi indique 10,00. Le verdict doit rester « Sous la cible ».
- **Cas 09.** Dans AlgoBox, commencer par 30. Dans le simulateur, le bouton
  d'ajout doit se désactiver à la trentième ligne.
- **Cas 10.** Dans AlgoBox, saisir successivement
  `0 1.5 1 21 10.125 10 0 1.25 1 -1 10 101 1`.
  La boucle redemande uniquement la valeur invalide. Dans le navigateur, tester
  21 comme note, 0 comme coefficient, −1 comme cible et 101 comme dernier
  coefficient. Le résultat doit disparaître jusqu'à correction du champ.
- **Interface.** Vérifier qu'on ne peut pas retirer la dernière ligne. Vider
  une note, essayer une lettre, puis rétablir l'exemple. Aucun résultat périmé
  ne doit rester affiché après une entrée invalide.

