# DevFlow

**Application Flutter de flashcards pour réviser Flutter, Dart et Android.**

[Essayer la démo · Try the demo](https://yac-lab.github.io/devflow-flashcards/)

[![Test and deploy web demo](https://github.com/yac-lab/devflow-flashcards/actions/workflows/web-demo.yml/badge.svg)](https://github.com/yac-lab/devflow-flashcards/actions/workflows/web-demo.yml)

[Français](#français) · [English](#english) · [Kreyòl](docs/abstract-ht.md)

## Aperçu · Preview

| Accueil · Home | Réponse · Answer | Favoris · Favorites |
| --- | --- | --- |
| <img src="docs/screenshots/accueil.png" width="240" alt="Accueil avec une carte et la progression"> | <img src="docs/screenshots/reponse.png" width="240" alt="Réponse, explication et lien vers la documentation"> | <img src="docs/screenshots/favoris.png" width="240" alt="Liste des cartes favorites"> |

## Français

DevFlow aide les étudiants et les développeurs débutants à préparer un examen, une soutenance ou un entretien technique. Chaque carte pose une question, puis donne une réponse courte, une explication et un lien vers la documentation officielle.

### Fonctionnalités

- Cartes présentées dans un ordre aléatoire, avec une barre de progression
- Écran de réponse avec explication et lien vers la documentation
- Favoris enregistrés sur l'appareil
- Utilisation hors ligne : les cartes téléchargées sont gardées en cache, et 16 cartes sont intégrées à l'application

### Technologies

| Besoin | Outil |
| --- | --- |
| Interface | Flutter, Material Design, `google_fonts` |
| Gestion d'état | `provider` |
| Chargement des cartes | `http`, depuis un fichier JSON en ligne |
| Favoris et cache | `shared_preferences` |
| Liens et images | `url_launcher`, `cached_network_image` |

### Lancer le projet

Il faut un SDK Flutter qui inclut Dart 3.11 ou une version plus récente.

```bash
git clone https://github.com/yac-lab/devflow-flashcards.git
cd devflow-flashcards
flutter pub get
flutter run
```

### Organisation du code

```text
lib/
├── main.dart    Point d'entrée et thème
├── models/      Modèle Flashcard
├── screens/     Lancement, accueil, réponse, favoris, à propos
├── services/    Chargement des cartes, cache et favoris
├── state/       État de l'application (Provider)
└── widgets/     Carte, logo et message d'erreur
```

### Équipe

| Membre | Rôle |
| --- | --- |
| Yves Angello Cesar | Modèle de données, API, stockage local, gestion d'état |
| Wanguy Calvert | Écrans de lancement et d'accueil, navigation, progression |
| Scarline Joseph | Écrans des favoris, de réponse et « À propos », logo, gestion des erreurs |

### Licence

Le code est publié sous [licence MIT](LICENSE).

## English

DevFlow is a Flutter flashcard app that helps students and junior developers review Flutter, Dart and Android before an exam, a project defense or a technical interview. Each card asks a question, then gives a short answer, an explanation and a link to the official documentation.

- Cards in random order, with a progress bar
- Favorites saved on the device
- Offline use, with cached cards and 16 built-in cards
- Built with Flutter, `provider`, `http` and `shared_preferences`

To run it, install a Flutter SDK that includes Dart 3.11 or later, then run `flutter pub get` and `flutter run`.

**Team:** Yves Angello Cesar (data, API, local storage, state), Wanguy Calvert (splash and home screens, navigation, progress), Scarline Joseph (favorites, answer and about screens, logo, error handling). The app interface is in French.

**License:** [MIT](LICENSE).
