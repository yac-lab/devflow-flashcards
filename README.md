# DevFlow

**Application Flutter de flashcards pour réviser Flutter, Dart et Android.**

[Français](#français) · [English](#english) · [Kreyòl](docs/abstract-ht.md)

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
git clone https://github.com/yac-lab/DevFlow.git
cd DevFlow
flutter pub get
flutter run
```

### Organisation du code

```text
lib/
├── main.dart    Application, état et écrans
├── models/      Modèle Flashcard
└── services/    Chargement des cartes, cache et favoris
```

Les dossiers `screens/`, `state/` et `widgets/` contiennent une version découpée de `main.dart`, qui n'est pas encore utilisée par l'application.

### Limites connues

- La version Android de production ne déclare pas encore la permission Internet. Elle utilise donc les cartes intégrées.
- Le test de démarrage échoue, car il n'attend pas la fin de l'écran de lancement.

### Équipe

| Membre | Rôle |
| --- | --- |
| Yves Angello Cesar | Modèle de données, API, stockage local, gestion d'état |
| Wanguy Calvert | Écrans de lancement et d'accueil, navigation, progression |
| Scarline Joseph | Écrans des favoris, de réponse et « À propos », logo, gestion des erreurs |

L'utilisation de l'IA est documentée par chaque membre : [Yves Angello](Apependix-Ai_Cesar_Yves_Angello.md), [Wanguy](AI-UsageWanguyC.md), [Scarline](AI-UsageScarlineJ.md).

## English

DevFlow is a Flutter flashcard app that helps students and junior developers review Flutter, Dart and Android before an exam, a project defense or a technical interview. Each card asks a question, then gives a short answer, an explanation and a link to the official documentation.

- Cards in random order, with a progress bar
- Favorites saved on the device
- Offline use, with cached cards and 16 built-in cards
- Built with Flutter, `provider`, `http` and `shared_preferences`

To run it, install a Flutter SDK that includes Dart 3.11 or later, then run `flutter pub get` and `flutter run`.

**Known limitations:** the Android release build does not declare the Internet permission yet, so it uses the built-in cards. The startup test currently fails because it does not wait for the splash screen to finish.

**Team:** Yves Angello Cesar (data, API, local storage, state), Wanguy Calvert (splash and home screens, navigation, progress), Scarline Joseph (favorites, answer and about screens, logo, error handling). The app interface is in French.
