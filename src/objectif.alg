<?xml version="1.0" encoding="UTF-8"?>
<Algo>
  <description texte="Calcul de la moyenne et de la note minimale pour une évaluation restante." courant="DEBUT_ALGORITHME" />
  <fonction fctcode="" fctetat="inactif" />
  <repere repetat="inactif" repcode="-10#10#-10#10#2#2" />
  <item algoitem="VARIABLES" code="100#declarationsvariables">
    <item algoitem="nb EST_DU_TYPE NOMBRE" code="1#NOMBRE#nb" />
    <item algoitem="i EST_DU_TYPE NOMBRE" code="1#NOMBRE#i" />
    <item algoitem="note EST_DU_TYPE NOMBRE" code="1#NOMBRE#note" />
    <item algoitem="coef EST_DU_TYPE NOMBRE" code="1#NOMBRE#coef" />
    <item algoitem="points EST_DU_TYPE NOMBRE" code="1#NOMBRE#points" />
    <item algoitem="poids EST_DU_TYPE NOMBRE" code="1#NOMBRE#poids" />
    <item algoitem="moyenne EST_DU_TYPE NOMBRE" code="1#NOMBRE#moyenne" />
    <item algoitem="cible EST_DU_TYPE NOMBRE" code="1#NOMBRE#cible" />
    <item algoitem="futur EST_DU_TYPE NOMBRE" code="1#NOMBRE#futur" />
    <item algoitem="manque EST_DU_TYPE NOMBRE" code="1#NOMBRE#manque" />
    <item algoitem="seuil EST_DU_TYPE NOMBRE" code="1#NOMBRE#seuil" />
    <item algoitem="mini EST_DU_TYPE NOMBRE" code="1#NOMBRE#mini" />
    <item algoitem="maxi EST_DU_TYPE NOMBRE" code="1#NOMBRE#maxi" />
  </item>
  <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
    <item algoitem="AFFICHER &quot;Combien de notes sont déjà connues ? (1 à 30)&quot;" code="4#Combien de notes sont déjà connues ? (1 à 30)#1" />
    <item algoitem="LIRE nb" code="2#nb#pasliste" />
    <item algoitem="TANT_QUE (nb&lt;1 OU nb&gt;30 OU nb!=floor(nb)) FAIRE" code="15#nb&lt;1 OU nb&gt;30 OU nb!=floor(nb)">
      <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque" />
      <item algoitem="AFFICHER &quot;Saisir un entier de 1 à 30.&quot;" code="4#Saisir un entier de 1 à 30.#1" />
      <item algoitem="LIRE nb" code="2#nb#pasliste" />
      <item algoitem="FIN_TANT_QUE" code="17#fintantque" />
    </item>
    <item algoitem="points PREND_LA_VALEUR 0" code="5#points#0#pasliste" />
    <item algoitem="poids PREND_LA_VALEUR 0" code="5#poids#0#pasliste" />
    <item algoitem="POUR i ALLANT_DE 1 A nb" code="12#i#1#nb">
      <item algoitem="DEBUT_POUR" code="13#debutpour" />
      <item algoitem="AFFICHER &quot;Évaluation numéro &quot;" code="4#Évaluation numéro #0" />
      <item algoitem="AFFICHER i" code="3#i#1#pasliste" />
      <item algoitem="AFFICHER &quot;Note sur 20 (ex. 12.5)&quot;" code="4#Note sur 20 (ex. 12.5)#1" />
      <item algoitem="LIRE note" code="2#note#pasliste" />
      <item algoitem="TANT_QUE (note&lt;0 OU note&gt;20 OU note!=round(100*note)/100) FAIRE" code="15#note&lt;0 OU note&gt;20 OU note!=round(100*note)/100">
        <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque" />
        <item algoitem="AFFICHER &quot;Note de 0 à 20, avec deux décimales au plus.&quot;" code="4#Note de 0 à 20, avec deux décimales au plus.#1" />
        <item algoitem="LIRE note" code="2#note#pasliste" />
        <item algoitem="FIN_TANT_QUE" code="17#fintantque" />
      </item>
      <item algoitem="AFFICHER &quot;Coefficient entier (1 à 100)&quot;" code="4#Coefficient entier (1 à 100)#1" />
      <item algoitem="LIRE coef" code="2#coef#pasliste" />
      <item algoitem="TANT_QUE (coef&lt;1 OU coef&gt;100 OU coef!=floor(coef)) FAIRE" code="15#coef&lt;1 OU coef&gt;100 OU coef!=floor(coef)">
        <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque" />
        <item algoitem="AFFICHER &quot;Saisir un coefficient entier de 1 à 100.&quot;" code="4#Saisir un coefficient entier de 1 à 100.#1" />
        <item algoitem="LIRE coef" code="2#coef#pasliste" />
        <item algoitem="FIN_TANT_QUE" code="17#fintantque" />
      </item>
      <item algoitem="points PREND_LA_VALEUR points+round(100*note)*coef" code="5#points#points+round(100*note)*coef#pasliste" />
      <item algoitem="poids PREND_LA_VALEUR poids+coef" code="5#poids#poids+coef#pasliste" />
      <item algoitem="FIN_POUR" code="14#finpour" />
    </item>
    <item algoitem="moyenne PREND_LA_VALEUR round(points/poids)/100" code="5#moyenne#round(points/poids)/100#pasliste" />
    <item algoitem="AFFICHER &quot;Moyenne actuelle sur 20 = &quot;" code="4#Moyenne actuelle sur 20 = #0" />
    <item algoitem="AFFICHER moyenne" code="3#moyenne#1#pasliste" />
    <item algoitem="AFFICHER &quot;Quelle moyenne finale vises-tu sur 20 ?&quot;" code="4#Quelle moyenne finale vises-tu sur 20 ?#1" />
    <item algoitem="LIRE cible" code="2#cible#pasliste" />
    <item algoitem="TANT_QUE (cible&lt;0 OU cible&gt;20 OU cible!=round(100*cible)/100) FAIRE" code="15#cible&lt;0 OU cible&gt;20 OU cible!=round(100*cible)/100">
      <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque" />
      <item algoitem="AFFICHER &quot;Objectif de 0 à 20, avec deux décimales au plus.&quot;" code="4#Objectif de 0 à 20, avec deux décimales au plus.#1" />
      <item algoitem="LIRE cible" code="2#cible#pasliste" />
      <item algoitem="FIN_TANT_QUE" code="17#fintantque" />
    </item>
    <item algoitem="AFFICHER &quot;Coefficient du dernier contrôle (1 à 100)&quot;" code="4#Coefficient du dernier contrôle (1 à 100)#1" />
    <item algoitem="LIRE futur" code="2#futur#pasliste" />
    <item algoitem="TANT_QUE (futur&lt;1 OU futur&gt;100 OU futur!=floor(futur)) FAIRE" code="15#futur&lt;1 OU futur&gt;100 OU futur!=floor(futur)">
      <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque" />
      <item algoitem="AFFICHER &quot;Saisir un coefficient entier de 1 à 100.&quot;" code="4#Saisir un coefficient entier de 1 à 100.#1" />
      <item algoitem="LIRE futur" code="2#futur#pasliste" />
      <item algoitem="FIN_TANT_QUE" code="17#fintantque" />
    </item>
    <item algoitem="mini PREND_LA_VALEUR round(points/(poids+futur))/100" code="5#mini#round(points/(poids+futur))/100#pasliste" />
    <item algoitem="maxi PREND_LA_VALEUR round((points+2000*futur)/(poids+futur))/100" code="5#maxi#round((points+2000*futur)/(poids+futur))/100#pasliste" />
    <item algoitem="AFFICHER &quot;Moyenne finale avec 0 sur 20 = &quot;" code="4#Moyenne finale avec 0 sur 20 = #0" />
    <item algoitem="AFFICHER mini" code="3#mini#1#pasliste" />
    <item algoitem="AFFICHER &quot;Moyenne finale avec 20 sur 20 = &quot;" code="4#Moyenne finale avec 20 sur 20 = #0" />
    <item algoitem="AFFICHER maxi" code="3#maxi#1#pasliste" />
    <item algoitem="manque PREND_LA_VALEUR round(100*cible)*(poids+futur)-points" code="5#manque#round(100*cible)*(poids+futur)-points#pasliste" />
    <item algoitem="SI (manque&lt;=0) ALORS" code="6#manque&lt;=0">
      <item algoitem="DEBUT_SI" code="7#debutsi" />
      <item algoitem="AFFICHER &quot;Objectif garanti même avec 0 sur 20.&quot;" code="4#Objectif garanti même avec 0 sur 20.#1" />
      <item algoitem="FIN_SI" code="8#finsi" />
    </item>
    <item algoitem="SI (manque&gt;2000*futur) ALORS" code="6#manque&gt;2000*futur">
      <item algoitem="DEBUT_SI" code="7#debutsi" />
      <item algoitem="AFFICHER &quot;Objectif impossible même avec 20 sur 20.&quot;" code="4#Objectif impossible même avec 20 sur 20.#1" />
      <item algoitem="FIN_SI" code="8#finsi" />
    </item>
    <item algoitem="SI (manque&gt;0 ET manque&lt;=2000*futur) ALORS" code="6#manque&gt;0 ET manque&lt;=2000*futur">
      <item algoitem="DEBUT_SI" code="7#debutsi" />
      <item algoitem="seuil PREND_LA_VALEUR floor((manque+futur-1)/futur)/100" code="5#seuil#floor((manque+futur-1)/futur)/100#pasliste" />
      <item algoitem="AFFICHER &quot;Note minimale sur 20 = &quot;" code="4#Note minimale sur 20 = #0" />
      <item algoitem="AFFICHER seuil" code="3#seuil#1#pasliste" />
      <item algoitem="FIN_SI" code="8#finsi" />
    </item>
  </item>
  <item algoitem="FIN_ALGORITHME" code="102#finalgo" />
</Algo>
