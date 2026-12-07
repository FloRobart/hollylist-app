# HollyList — Application

HollyList est l'application qui réunit tout ce qui concerne ses proches : ce qu'ils aiment et n'aiment pas, les événements à ne pas oublier, les idées et les cadeaux. Elle prévient 1 mois et 1 semaine avant chaque événement, pour avoir le temps de trouver un cadeau.

Elle fonctionne sur le web (image Docker servie par nginx) et sur Android. Les données viennent de `hollylist-api`, et la connexion de [Floraccess](https://github.com/FloRobart/FlorAccess_server).

# Table des matières

- [Fonctionnement](#fonctionnement)
  - [Les pages](#les-pages)
  - [Les listes d'envies](#les-listes-denvies)
  - [Le code](#le-code)
  - [Les rappels](#les-rappels)
  - [Simple à utiliser](#simple-à-utiliser)
- [Architecture](#architecture)
- [Configuration des environnements](#configuration-des-environnements)
- [Développement](#développement)
- [Tests et qualité](#tests-et-qualité)
- [Production](#production)

# Fonctionnement

- **Connexion sans mot de passe** : l'utilisateur entre son email, reçoit un code de 6 caractères (lettres majuscules et chiffres), puis le saisit. Floraccess crée le compte s'il n'existe pas : connexion et inscription ne font qu'un.
- **Rien n'est gardé sur l'appareil**, à part le JWT, l'email de connexion, le thème, le choix des rappels et les clés des réservations faites depuis une liste partagée : les listes restent sur le serveur. Au démarrage, l'application supprime ce que les anciennes versions laissaient dans le stockage (le code, en clair ou haché, et une copie de tous les cadeaux).
- **Session refusée par le serveur** (expirée, ou « déconnexion de tous les appareils ») : l'application revient d'elle-même à l'écran de connexion.

## Les pages

| Page | Ce qu'elle montre |
|---|---|
| À venir | Les prochains événements : quand, pour qui, si le cadeau est trouvé ou acheté, et quoi faire ensuite |
| Proches | Chaque proche avec son prochain événement, s'il a un cadeau pour cet événement, et ses idées |
| Cadeaux | La liste de courses, les idées, ce qui est acheté et ce qui est offert, avec les prix |
| Mes listes | Les listes d'envies de l'utilisateur : celles à venir, celle de toute l'année, puis les passées |
| Fiche d'une liste | Son occasion, le lien qui la partage avec les proches, et ses envies |
| Fiche d'un proche | Ses événements, sa description, ses goûts, ses idées et tous ses cadeaux |
| Fiche d'un événement | Le cadeau de chaque proche et le budget, année par année |
| Liste partagée | Ouverte par un proche avec le lien, **sans compte ni code** : les envies, et « Je l'offre » pour en réserver une |

Un cadeau passe par quatre étapes, que l'application trouve elle-même :

| Étape | Quand |
|---|---|
| Idée | Noté pour plus tard, sans date ni achat |
| À acheter | Choisi pour un événement, ou avec un achat prévu |
| Acheté | L'achat est fait, l'événement reste à venir |
| Offert | L'événement est passé |

Les dates des événements sont toutes calculées par l'API, pour que chaque appareil dise la même chose.

## Les listes d'envies

L'utilisateur crée **une liste par occasion** : Noël 2026, sa crémaillère 2026, son anniversaire… ou une liste pour **toute l'année**, sans occasion. L'occasion reprend les types des événements, avec une année. La date de Noël, de Pâques et des autres fêtes du calendrier est calculée par l'API ; pour les autres, l'utilisateur la choisit s'il la connaît.

Dans chaque liste, il note ce qui lui ferait plaisir, puis crée un **lien secret** à envoyer à ses proches (`<APP_URL>/#/shared/<jeton>`). Chaque liste a son propre lien. Le jeton est après le `#` : le navigateur ne l'envoie jamais à nginx, il reste hors de ses journaux.

- **L'année suivante, il suffit de changer d'année.** Une fois l'occasion passée, sa fiche propose « Passer à Noël 2027 » : les envies et le lien sont gardés, les **réservations des proches sont effacées** (les cadeaux ont été offerts). L'application prévient avant, car l'utilisateur ne sait pas ce qui était réservé.
- **Le lien peut expirer**, si l'utilisateur le veut : il choisit son dernier jour une fois la liste partagée (« Modifier »). L'application propose le lendemain de l'occasion. Un lien expiré ne s'ouvre plus, comme un lien supprimé ; « Prolonger le lien » le fait remarcher, sans avoir à le renvoyer.

- **Un proche n'a besoin ni de compte ni du code.** `route_guard.dart` laisse passer la page, et `AppLockGate` ne la cache pas : elle ne montre rien de privé.
- **« Je l'offre »** réserve une envie, avec un prénom facultatif. Les autres proches voient qu'elle est prise. La clé de la réservation reste sur l'appareil du proche : lui seul peut l'annuler, depuis cet appareil.
- **La surprise est gardée.** L'utilisateur ne voit jamais les réservations, même en ouvrant son propre lien (« Voir comme un proche ») : la page le reconnaît et les cache, sans changer l'ordre des envies.
- **Un seul bouton « Partager »** : il crée le lien puis ouvre aussitôt le menu de partage du téléphone (celui d'Android dans l'application, celui du navigateur sur le web, via `system_share.dart`). L'utilisateur n'a pas à savoir qu'un lien existe. Ensuite, la carte montre le lien, « Partager le lien » et sa durée ; les actions plus rares sont dans son menu ⋮. Sans menu de partage, comme dans la plupart des navigateurs d'ordinateur, le lien est copié à la place.
- **« Nouveau lien »** remplace le lien : l'ancien ne fonctionne plus. **« Arrêter le partage »** le supprime. Dans les deux cas, les envies et les réservations sont gardées.

## Le code

Un code à **4 chiffres**, choisi à la première utilisation, cache l'application : les proches ne voient pas leurs cadeaux. Il n'y a pas de déverrouillage par empreinte digitale.

- Il est **facultatif** : « Ne pas mettre de code » ouvre l'application sans code, sur tous les appareils. Le profil permet ensuite d'en choisir un, ou de supprimer le code existant (après l'avoir tapé).

- Il est **le même sur tous les appareils** : le serveur garde son empreinte, l'appareil ne garde rien.
- Il est demandé à chaque ouverture, et après **1 minute** passée hors de l'application. Les pages sont cachées, pas fermées : un formulaire en cours est toujours là ensuite.
- Après 5 codes faux, il faut attendre 5 minutes.
- **« Code oublié ? »** déconnecte l'utilisateur. Après sa reconnexion par email, il en choisit un nouveau.
- Il cache **l'écran** à ceux qui utilisent le même appareil. Ce n'est pas une deuxième connexion : c'est la session (le JWT) qui donne accès aux données sur le serveur.
- Sur Android, l'aperçu dans la liste des applications récentes est vide. Avant Android 13, cela empêche aussi les captures d'écran.

## Les rappels

Une notification, **1 mois et 1 semaine avant** chaque événement daté. Elle ne nomme jamais un cadeau : l'écran peut être vu par la personne à qui il est destiné. Chaque appareil les active lui-même.

- **Android** : l'application programme ses notifications toute seule, à 9 h, à partir de ce que donne l'API. Elles apparaissent même sans réseau, et n'utilisent aucun service de Google.
- **Navigateur** : l'API les envoie (Web Push), et `web/push_service_worker.js` les affiche, même si HollyList est fermé. Sur iPhone, il faut d'abord ajouter HollyList à l'écran d'accueil.

## Simple à utiliser

L'application doit rester facile pour tous, y compris avec un trouble du neurodéveloppement (TDAH, autisme, troubles dys...). Toute nouvelle page suit ces règles :

- **une seule action principale** par page, avec un verbe : « Choisir un cadeau », « J'ai acheté « ... » » ;
- **jamais une information par la couleur seule** : toujours une icône et un texte ;
- **des dates concrètes** : « samedi 12 décembre », puis « dans 10 jours » ;
- **l'essentiel d'abord**, le reste se déplie ;
- **le moins possible à saisir** : seul le prénom d'un proche, ou le nom d'un cadeau, est obligatoire ;
- **pas de piège** : ce qui est fait peut être annulé, et ce qui ne peut pas l'être demande une confirmation.

# Architecture

La même que celle d'`econoris-app` : MVVM avec [Riverpod](https://riverpod.dev), [go_router](https://pub.dev/packages/go_router), [Dio](https://pub.dev/packages/dio) et des modèles [freezed](https://pub.dev/packages/freezed).

```
lib/
├── config/        ← configuration (.env, --dart-define), clés du stockage, constantes
├── data/          ← DTO, repositories, clients d'API, session (AuthManager), verrouillage (AppLockManager) et notifications
├── domain/        ← modèles de l'application et cas d'utilisation
├── routing/       ← routes, et route_guard.dart qui décide où envoyer l'utilisateur selon sa session
├── ui/            ← écrans, widgets et view models
└── utils/
```

- `ui/core/view_models/user_data.dart` réunit les proches, les cadeaux et les événements, et en déduit ce que montrent toutes les pages.
- `ui/app_lock/widgets/app_lock_gate.dart` cache toutes les pages tant que le code n'est pas tapé.

Après un changement d'un modèle freezed ou d'un DTO, régénérer le code :

```bash
./scripts/generate_json_serializable_models.sh
```

# Configuration des environnements

L'application charge la configuration dans cet ordre de priorité :

1. Fichier `.env` optionnel servi au runtime, chargé par `flutter_dotenv`
2. Valeurs de compilation via `--dart-define`
3. Valeurs de fallback dans le code

Variables supportées :

- `APP_NAME`
- `AUTH_URL` : l'API de Floraccess
- `DATA_URL` : `hollylist-api`
- `APP_URL` : l'adresse publique de l'application web, au début des liens de partage. Indispensable sur Android ; sur le web, l'adresse de la page sert si elle est absente
- `LOCALIZATION`

⚠️ Le `.env` est servi par nginx à tous les visiteurs : il ne doit jamais contenir de secret.

### Android : valeurs à la compilation

```bash
flutter build apk --dart-define-from-file=.env
```

### Web : override au runtime via `.env`

Le fichier `.env` est lu au démarrage (requête sur `/assets/.env`) et permet de changer les URL sans recompiler le code Dart.

En production, le navigateur ne peut appeler que les adresses listées dans le `connect-src` de `nginx.conf` (`https://api.hollylist.florobart.fr` et `https://api.floraccess.florobart.fr`). Une nouvelle adresse doit donc aussi y être ajoutée, puis publiée avec une nouvelle image. En local, `http://localhost` est toujours autorisé.

# Développement

1. Démarrer la base et l'API (voir les README de `hollylist-database` et de `hollylist-api`), ainsi que Floraccess sur le port `26001`.
2. Créer le fichier d'environnement :

    ```bash
    cp .env.example .env
    ```

3. Lancer l'application web sur le port attendu par le CORS de l'API :

    ```bash
    flutter run -d chrome --web-port 26006 --dart-define-from-file=.env
    ```

Avec VS Code, les configurations de `.vscode/launch.json` passent déjà `--dart-define-from-file=.env`.

# Tests et qualité

```bash
dart format --set-exit-if-changed .
```

```bash
flutter analyze
```

```bash
flutter test
```

La CI ([Github-ci](https://github.com/FloRobart/github-ci), type « Flutter ») lance ces trois contrôles sur chaque pull request, puis construit l'APK de debug et l'image Docker. Elle installe Flutter **3.47.9**, la version fixée dans `pubspec.yaml` : le `pubspec.lock` doit être généré avec cette version. À chaque merge sur `main`, elle publie l'image `florobart/hollylist-app` (`<version>` et `latest`) et l'APK dans la GitHub Release.

# Production

L'application est déployée par `hollylist-wrapper`, avec l'API, la base et Traefik : voir son README. Le [docker-compose.yml](docker-compose.yml) de ce dépôt est celui de production : nginx durci (`dhi.io`, sans shell, utilisateur non-root, système de fichiers en lecture seule), aucun port publié, et le `.env` de la machine monté en lecture seule sur `/assets/.env`.

L'image n'utilise aucun CDN (`--no-web-resources-cdn`) et embarque la police Roboto : la Content-Security-Policy de `nginx.conf` n'autorise que les scripts et les polices de l'application elle-même. Seule exception : `fonts.gstatic.com`, d'où Flutter télécharge les polices des emojis et des symboles absents de Roboto (sinon ils s'affichent en carrés vides).
