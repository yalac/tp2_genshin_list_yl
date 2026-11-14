# TP2 - Application Genshin Impact

## Thème choisi

J'ai choisi comme thème les personnages de Genshin Impact parce que j'aime ce jeux, et il y a pas mal d'information a récupérer.

## API choisie

- Nom : Genshin DB API (publique, sans clé)
- URL pour la liste des personnages : ***https://genshin-db-api.vercel.app/api/v5/characters?query=names&matchCategories=true***
- URL pour le detail des personnages : ***https://genshin-db-api.vercel.app/api/v5/characters?query=nom*** (il faut remplacer "nom" par le nom du personnages)
- ***Champs utilisés*** :
  - `id`
  - `name`
  - `elementText`
  - `weaponText`
  - `rarity`
  - `region`
  - `affiliation`
  - `description`
  - `birthday`
  - `gender`
  - `images.hoyowiki_icon`
  - `url.fandom`

## Architecture en couches

- ***lib/***
  - ***models/*** : contient les classes de données
    - `character_detail.dart`
    - `characters_list.dart`
    - `favorite.dart`
  
  - ***pages/*** : contient les pages de l'application
    - `detail_page.dart`
    - `favorite_page.dart`
    - `home_page.dart`
    - `navigation_page.dart`
    - `settings_page.dart`
  
  - ***providers/*** : contient les changements d'état de l'application avec provider
    - `character_detail_provider.dart`
    - `character_provider.dart`
    - `favorite_provider.dart`
    - `settings_provider.dart`
  
  - ***services/*** : contient l'accès aux données
    - `api_service.dart`
    - `characters_api.dart`
    - `genshin_impact_database.dart`
    - `genshin_impact_preferences.dart`
  
  - ***utils/*** : contient des fonctions utiles
    - `app_themes.dart`
    - `character_list_filtres.dart`
    - `helper.dart`
  
  - ***widgets/*** : contient le code réutilisables
    - `character_favorite.dart`
    - `character_image.dart`
    - `error_message.dart`
    - `favorite_button.dart`
    - `information_line.dart`
    - `loading_widget.dart`
    - `personal_note.dart`
  
  - ***locator.dart*** : contient l'enregistrement des services
  - ***main.dart*** : page principale

- ***test/***
  - ***mocks/*** contient le mock pour hors réseau
    - `mock_api_service.dart`
  
  - ***models/*** contient les tests des models
    - `character_detail_test.dart`
    - `characters_list_test.dart`
    - `favorite_test.dart`

  - ***providers*** contient les tests des providers
    - `character_provider_test.dart`

  - ***utils/*** contient les tests des utils
    - `character_list_filtres.dart`

## Structure des pages

- `navigation_page.dart` (Page pour la navigation) : c'est une barre en bas avec les trois onglets Accueil, Favoris et Paramètres qui redirigent vers leurs pages.
- `home_page.dart` (Page d'accueil) : liste des personnages avec une barre de recherche, un bouton de tri de A → Z et Z → A, ainsi qu'un coeur pour ajouter ou retirer un favori pour chaque personnages.
- `detail_page.dart` (Page de détail d'un personnage) : fiche détaillée d'un personnage avec son image, son élément, son arme, sa rareté, sa région, son affiliation, son anniversaire, son genre, sa description, et un lien vers son wiki. En plus d'un bouton favori pour le mettre ou le retirer des favoris.
- `favorite_page.dart` (Page des favoris) : liste des favoris avec la date d'ajout et une note personnelle vide par défaut et qu'on peut remplir. On peut aussi retirer un favori avec le coeur.
- `settings_page.dart` (Page des paramètres) : garde en mémoire des paramètre comme le mode sombre et le tri par défaut.

## Attributs des classes modèles

- ***Characters***
  - `name` : nom du personnage

- ***CharacterDetail***
  - `id` : identifiant du personnage
  - `name` : nom du personnage
  - `elementText` : élément du personnage (Geo, Anemo, ...)
  - `weaponText` : type d'arme du personnage
  - `rarity` : rareté du personnage (correspond au nombre d'étoiles)
  - `region` : région d'origine du personnage
  - `affiliation` : groupe ou organisation du personnage
  - `description` : description du personnage
  - `birthday` : date d'anniversaire du personnage
  - `gender` : genre du personnage (homme ou femme)
  - `fandomUrl` : lien vers la page wikipedia du personnage
  - `imageUrl` : lien de l'image du personnage

- ***Favorite***
  - `id` : identifiant du personnage
  - `name` : nom du personnage
  - `elementText` : élément du personnage (Geo, Anemo, ...)
  - `weaponText` : type d'arme du personnage
  - `rarity` : rareté du personnage (correspond au nombre d'étoiles)
  - `region` : région d'origine du personnage
  - `affiliation` : groupe ou organisation du personnage
  - `description` : description du personnage
  - `birthday` : date d'anniversaire du personnage
  - `gender` : genre du personnage (homme ou femme)
  - `fandomUrl` : lien vers la page wikipedia du personnage
  - `imageUrl` : lien de l'image du personnage
  - `personalNote` : note personnelle du personnage (vide par défaut)
  - `dateAdded` : date et heure d'ajout du favori (format : `aaaa-mm-jj hh:mm:ss`)

## Schéma de la base SQLite

- Fichier : `genshin_favorites.db`
- Table : `favorites`

| Colonne | Type | Remarque |
|---|---|---|
| id | Int | Clé primaire / NOT NULL |
| name | String | NOT NULL |
| element_text | String | NULLABLE |
| weapon_text | String | NULLABLE |
| rarity | Int | NULLABLE |
| region | String | NULLABLE |
| affiliation | String | NULLABLE |
| description | String | NULLABLE |
| birthday | String | NULLABLE |
| gender | String | NULLABLE |
| fandom_url | String | NULLABLE |
| image_url | String | NULLABLE |
| personal_note | String | NULLABLE |
| date_added | String | NOT NULL |

 La base SQLite gére : 
  - `l'ouverture`
  - `la création`
  - `l'insertion`
  - `lecture de tous les favoris`
  - `vérification d'existence`
  - `la modification de la note`
  - `la suppression`

## Préférences conservées (shared_preferences)

- `dark_mode` : Il change le thème de toute l'application, light par défaut.
- `sort_ascending` : Tri par défaut de la liste des personnages, A → Z ou Z → A

## Fonctions testées

- `CharacterDetail.fromJson`
- `characterFromJson`
  - `Character.fromJson`
  - `Character.toJson`
- `Favorite.fromDetail`
  - `Favorite.toDetail`
  - `Favorite.toMap`
  - `Favorite.fromMap`
- `filterCharactersByName`
- `sortCharactersByName`
- `CharacterProvider`

## get_it : choix des enregistrements

J'utilise `registerLazySingleton` pour les trois services
 - `ApiService`
 - `GenshinImpactDatabase`
 - `GenshinImpactPreferences`

 Explication : utilisation de registerLazySingleton afin d'être créés qu'au moment de leur première utilisation. Permet d'accélèrer le démarrage et économise la mémoire. Permet également d'éviter de multiplier les connexions ou l'accès aux données.

## Lancer le projet

```
Dézipper le projet
flutter create .
flutter pub get
flutter test
flutter run -d windows
```
