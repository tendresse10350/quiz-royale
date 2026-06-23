# QUIZ ROYALE — Cahier des Charges

## 1. Présentation du projet

**Nom du projet :** Quiz Royale

**Pourquoi ce nom ?**
- Facile à retenir
- Fonctionne en français et en anglais
- Évoque la compétition
- Ne dépend pas d’un univers spécifique
- Permet d’ajouter plein de modes de jeu plus tard
- Sonne comme un véritable jeu mobile commercial

**Type :** Jeu de quiz multijoueur inspiré du concept Burger Quiz.

**Plateformes cibles :**
- Android (Format Mobile & Tablette)
- iOS (Format iPhone & iPad)
- Web (éventuellement, pour le cross-play)

**Objectif :** Permettre à des joueurs de s’affronter dans des séries d’épreuves de connaissances, de rapidité, de logique et de mémoire afin d’accéder à une finale à forte tension.

### Architecture & Contraintes d'exécution

**Mode de fonctionnement :** Online dégradé (le jeu doit pouvoir notifier le joueur s'il perd la connexion Internet et tenter une reconnexion automatique sans fermer la partie en cours).

**Outils de développement suggérés :** Flutter (portabilité iOS/Android fluide) avec Firebase pour le backend temps réel.

---

## 2. Concept général

Deux équipes s'affrontent. Chaque équipe doit accumuler des points au travers de plusieurs manches. L'équipe gagnante accède à une finale appelée : **Le Défi Royal**. Le joueur finaliste doit mémoriser une série de questions puis restituer les réponses dans l'ordre exact.

### Déroulement et Équilibre

- **Rôle du Capitaine :** En mode local/multijoueur, un système de "Capitaine d'équipe" ou de vote majoritaire valide la réponse finale de l'équipe lors des manches collectives.
- **Système anti-triche :** Blocage des captures d'écran pendant les phases de questions et détection des comportements suspects (réponses instantanées répétitives).

---

## 3. Public cible

- Adolescents
- Étudiants
- Familles
- Entreprises (team building)
- Écoles
- Joueurs occasionnels

**Âge recommandé :** 12 ans et plus.

### Conformité RGPD & Protection des mineurs

Conformité avec les règles du Google Play Store et de l'Apple App Store concernant la collecte de données des mineurs (options de contrôle parental pour le chat et la visibilité du profil).

---

## 4. Modes de jeu

| Mode | Description |
|------|-------------|
| **Solo** | Le joueur affronte l'IA |
| **Local** | Deux équipes jouent sur le même appareil |
| **Multijoueur** | Joueurs connectés via Internet (matchmaking rapide basé sur le niveau) |
| **Tournoi** | Élimination directe (8, 16, 32 ou 64 joueurs) |
| **Party** | 4 à 20 joueurs. Parfait pour les soirées |

---

## 5. Structure d'une partie

1. **Création des équipes** — Équipe Rouge / Équipe Bleue ou personnalisation libre
2. **Choix du niveau** — Facile / Moyen / Difficile / Expert
3. **Déroulement des manches** — Chaque manche rapporte des points

---

## 6. Les manches

| Manche | Type | Description | Temps | Points |
|--------|------|-------------|-------|--------|
| 1 | **Flash Quiz** | Questions très rapides | 5s | +10 |
| 2 | **Vrai ou Faux** | Culture générale | 5s | +10 |
| 3 | **Choix Multiple** | 4 propositions, une bonne réponse | — | +15 |
| 4 | **Duel** | Premier à répondre (buzzer) | — | +20 / -10 |
| 5 | **Mémoire** | Retenir mots/chiffres/images/symboles | — | +25 |
| 6 | **Catégories** | Histoire, Géographie, Sport, Cinéma, Musique, Informatique, Afrique, Sciences, Jeux vidéo | — | Variable |
| 7 | **Défi Surprise** | Questions aléatoires, bonus, malus, multiplicateurs | — | Variable |

---

## 7. Système de points & Économie

- Bonne réponse : +10 points
- Rapidité : +5 points
- Combo : x2
- Combo supérieur : x3

### Monétisation & Rétention (Freemium)

- **Publicités Reward Video** : 30s pour obtenir un ticket de tournoi ou doubler les gains
- **Boutique In-App** : Packs de Royals Coins
- **Système d'Énergie / Vies** : 5 parties max en solo/multijoueur, 1 vie / 30 min, recharge via Royals Coins

---

## 8. Qualification

L'équipe ayant le plus de points est qualifiée pour la finale.

---

## 9. Finale : Le Défi Royal

**Phase 1 :** Le présentateur virtuel pose 10 questions d'affilée. Le joueur écoute et mémorise (ne répond pas).

**Phase 2 :** Le joueur doit répondre aux 10 questions dans le bon ordre exact.

**Récompenses :**
- 10/10 : Jackpot ×3
- 9/10 : Jackpot ×2
- 8/10 : Jackpot ×1,5
- < 8 : Gain normal

---

## 10. Catégories de questions

Culture générale, Afrique, Technologie, Histoire, Géographie, Cinéma, Séries, Jeux vidéo, Sciences, Littérature, Musique, Sport, Logique, Énigmes

---

## 11. Base de données (Schéma)

### Table: `Users`
| Champ | Type | Description |
|-------|------|-------------|
| id | INT (PK) | Identifiant unique |
| pseudo | VARCHAR | Nom d'utilisateur |
| email | VARCHAR | Adresse email |
| mot_de_passe | HASH | Mot de passe chiffré |
| level | INT | Niveau global d'expérience |
| xp | INT | Points d'expérience actuels |
| royals_coins_balance | INT | Solde de monnaie virtuelle |

### Table: `Questions`
| Champ | Type | Description |
|-------|------|-------------|
| id | INT (PK) | Identifiant unique |
| catégorie | VARCHAR | Catégorie de la question |
| difficulté | VARCHAR | Niveau de difficulté |
| question | TEXT | Énoncé de la question |
| réponse_correcte | TEXT | Bonne réponse |
| fausse_réponse_1 | TEXT | Proposition incorrecte |
| fausse_réponse_2 | TEXT | Proposition incorrecte |
| fausse_réponse_3 | TEXT | Proposition incorrecte |

### Table: `Parties`
| Champ | Type | Description |
|-------|------|-------------|
| id | INT (PK) | Identifiant unique |
| date | DATETIME | Date de la partie |
| mode_jeu | VARCHAR | Solo, Multijoueur, Tournoi, etc. |
| score | INT | Score obtenu |

### Table: `Tournois`
| Champ | Type | Description |
|-------|------|-------------|
| id | INT (PK) | Identifiant unique |
| nom | VARCHAR | Nom du tournoi |
| statut | VARCHAR | En attente, En cours, Terminé |
| récompense | INT | Points / Coins de récompense |

### Table: `Classements`
| Champ | Type | Description |
|-------|------|-------------|
| id | INT (PK) | Identifiant unique |
| joueur_id | INT (FK) | Référence au joueur |
| score_total | INT | Score cumulé |
| type_classement | VARCHAR | Hebdo, Mensuel, Global |

---

## 12. Récompenses & Économie Virtuelle

**Monnaie virtuelle :** Royals Coins

**Utilisation :**
- Acheter des thèmes graphiques pour l'interface
- Acheter et débloquer des avatars exclusifs
- Débloquer des animations et des emojis de célébration

---

## 13. Personnalisation

- Avatars (3D stylisés ou designs vectoriels)
- Cadres d'avatar personnalisés (Bronze, Argent, Or, Royal)
- Badges de prouesse
- Titres honorifiques (ex: "Le King du Quiz", "Cerveau d'Acier")

---

## 14. Système social

- Liste d'amis (Ajouter, Supprimer, Bloquer)
- Invitations à rejoindre une partie en un clic
- Chat textuel en salon privé (filtres de modération automatique)
- Historique des confrontations directes avec ses amis

---

## 15. Intelligence Artificielle

| Difficulté | Temps de réaction | Taux de bonnes réponses |
|------------|-------------------|------------------------|
| Débutant | Variable (lent) | ~40% |
| Normal | Variable | ~65% |
| Difficile | Rapide | ~85% |
| Expert | ~1,5s | ~95% |

Comportement : l'IA simule un comportement humain avec temps de réaction variable et taux d'erreur paramétré.

---

## 16. Effets audiovisuels & Design graphique

- Musique de suspense évolutive (rythme accélère quand le temps diminue)
- Sons : Buzzers, victoire, échec humoristiques
- Animations : Compteurs de score dynamiques, confettis, éclairage de studio TV
- UI : Style coloré, moderne, épuré et festif (inspiré des plateaux de jeux télévisés)

---

## 17. Classements

- Mondial
- National (par pays de résidence)
- Hebdomadaire (reset chaque dimanche, bonus aux 3 premiers)
- Mensuel

---

## 18. Succès (Trophées)

| Succès | Condition |
|--------|-----------|
| Premiers pas | 100 bonnes réponses cumulées |
| Compétiteur | 10 victoires en mode Multijoueur |
| Assidu | 50 parties jouées |
| Perfectionniste | Gagner une manche sans aucune erreur |
