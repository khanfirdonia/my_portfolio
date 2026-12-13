# MyPortfolio Universe

Application Flutter présentant deux portfolios étudiants indépendants
dans un univers graphique inspiré de la galaxie.

Plateformes configurées : Android et Web.

## Binôme

- Nour Omrane
- Donia Khanfir

## Fonctionnalités développées

- Galaxy Home avec une planète par étudiante.
- Consultation publique des portfolios.
- Présentation personnelle : nom, spécialité, biographie et email.
- Présentation du parcours académique.
- Présentation des compétences techniques et personnelles.
- Project Lab alimenté par l’API REST GitHub.
- Affichage détaillé des projets et ouverture des dépôts.
- Création et vérification d’un PIN propre à chaque portfolio.
- Modification du PIN après vérification du code actuel.
- Modification des informations personnelles.
- Ajout, modification et suppression des formations.
- Ajout, modification et suppression des compétences.
- Ajout, modification et suppression des liens sociaux.
- Modification du nom d’utilisateur GitHub.
- Sélection, remplacement et suppression de la photo de profil.
- Sauvegarde locale des modifications.
- Mode clair/sombre global, conservé après fermeture de l’application.

## Fonctionnement

Le visiteur sélectionne une planète pour consulter un portfolio.

Pour modifier un portfolio, l’étudiante utilise
« Modifier mon portfolio ».

Lors de la première utilisation, elle crée un PIN numérique
de 4 à 6 chiffres et le confirme.

Lors des utilisations suivantes, elle saisit le PIN enregistré.

Cette protection est locale et pédagogique.
Elle ne vérifie pas l’identité réelle de la personne
lors de la première configuration.

## Apparence

Le bouton lune/soleil de l’accueil et de l’écran du profil permet de changer
le thème. Le menu latéral propose également un interrupteur « Mode sombre ».
Le choix s’applique à tous les écrans et est enregistré localement,
indépendamment des portfolios et des PIN.

## API GitHub

Les projets proviennent des dépôts publics du compte GitHub
renseigné dans le profil.

Chaque projet affiche son nom, sa description, son langage,
ses sujets GitHub, sa date de mise à jour et ses étoiles.

Les états de chargement, d’erreur et de liste vide sont gérés.

L’application ne crée, ne modifie et ne supprime pas
les dépôts GitHub.

## Sauvegarde locale

Les profils et les PIN utilisent flutter_secure_storage,
avec des clés distinctes pour chaque étudiante.

Les photos sélectionnées sont conservées sous forme de données
Base64 dans le profil.

Les modifications des formations, compétences, liens et photos
sont enregistrées depuis leurs écrans respectifs.

Le bouton « Enregistrer le profil » sauvegarde les champs personnels
et le nom d’utilisateur GitHub.

## Organisation

- lib/models : modèles de données.
- lib/data : portfolios initiaux.
- lib/services : API GitHub, stockage, PIN et photos.
- lib/pages : écrans de consultation et d’édition.
- lib/widgets : composants graphiques réutilisables.
- lib/theme : palette de couleurs.
- assets/images : images fournies avec l’application.

## Dépendances principales

- material_ui
- google_fonts
- http
- url_launcher
- flutter_secure_storage
- image_picker

## Lancement

Prérequis : Flutter et les outils de compilation de la plateforme choisie.
Pour Android, prévoir le SDK Android et un émulateur ou un appareil connecté.
Pour le Web, prévoir Chrome ou Edge.

Depuis le dossier du projet :

```powershell
flutter pub get
flutter devices
flutter run
```

Si plusieurs appareils sont proposés, sélectionner l’émulateur Android
ou un navigateur. Pour lancer directement la version Web dans Chrome :

```powershell
flutter run -d chrome
```

## Validation finale

L’analyse du code se lance avec `flutter analyze`.

Pour générer l’APK Android : `flutter build apk --release`.
Pour générer la version Web : `flutter build web`.
