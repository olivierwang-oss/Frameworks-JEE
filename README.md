# TP5 - JSF avec Validation

## Description
Ce projet est un exemple d'application JSF (JavaServer Faces) avec validation de formulaire utilisant Bean Validation (Jakarta Validation).

## Structure du projet

```
src/
├── main/
│   ├── java/
│   │   └── com/example/tp5/
│   │       ├── model/
│   │       │   └── User.java          # Modèle avec annotations de validation
│   │       └── bean/
│   │           └── UserBean.java      # Managed Bean JSF
│   ├── resources/
│   │   └── messages_fr.properties     # Messages internationalisés
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── web.xml                # Configuration web
│       │   ├── faces-config.xml       # Configuration JSF
│       │   └── beans.xml              # Configuration CDI
│       ├── index.xhtml                # Page de formulaire
│       └── success.xhtml              # Page de succès
```

## Fonctionnalités

### Validation implémentée :
- **Nom et Prénom** : 2-50 caractères (obligatoire)
- **Email** : Format valide (obligatoire)
- **Âge** : Entre 18 et 100 ans (obligatoire)
- **Mot de passe** : Minimum 6 caractères avec au moins :
  - Une majuscule
  - Une minuscule
  - Un chiffre
- **Téléphone** : Format français (10 chiffres commençant par 0)

## Technologies utilisées

- **JSF 3.0** (Jakarta Faces)
- **Bean Validation 3.0** (Jakarta Validation)
- **CDI 3.0** (Contexts and Dependency Injection)
- **Hibernate Validator 7.0** (implémentation de Bean Validation)
- **Maven** pour la gestion des dépendances

## Prérequis

- Java 11 ou supérieur
- Maven 3.6 ou supérieur
- Serveur d'application compatible Jakarta EE 9+ :
  - Apache TomEE 9.x
  - WildFly 26+
  - Payara 6+
  - GlassFish 6+

## Installation et déploiement

1. **Compiler le projet** :
```bash
mvn clean package
```

2. **Déployer** :
   - Copier le fichier `target/TP5-1.0-SNAPSHOT.war` dans le dossier de déploiement de votre serveur
   - Ou utiliser le plugin Maven pour le déploiement automatique

3. **Accéder à l'application** :
```
http://localhost:8080/TP5-1.0-SNAPSHOT/
```

## Utilisation

1. Remplir le formulaire d'inscription avec des données valides
2. Le formulaire affiche les erreurs en temps réel si les données ne respectent pas les règles
3. Après validation réussie, vous êtes redirigé vers une page de confirmation
4. Vous pouvez créer une nouvelle inscription depuis la page de succès

## Exemples de données valides

- **Nom** : Dupont
- **Prénom** : Jean
- **Email** : jean.dupont@example.com
- **Âge** : 25
- **Mot de passe** : Test123
- **Téléphone** : 0612345678

## Points d'attention

- Les validations sont effectuées côté serveur
- Les messages d'erreur sont affichés en français
- Le formulaire utilise AJAX pour une meilleure expérience utilisateur
- Les mots de passe ne sont pas affichés dans la page de succès

## Avantages de cette approche JSF

1. **Validation déclarative** : Utilisation d'annotations simples
2. **Réutilisabilité** : Les règles de validation sont dans le modèle
3. **Maintenabilité** : Séparation claire entre présentation et logique
4. **Internationalisation** : Support multi-langues intégré
5. **Composants riches** : Composants UI réutilisables
6. **Intégration** : Bonne intégration avec Jakarta EE

## Inconvénients de cette approche JSF

1. **Courbe d'apprentissage** : Plus complexe que des frameworks modernes
2. **Performance** : Cycle de vie complexe peut impacter les performances
3. **JavaScript limité** : Moins flexible pour les interfaces modernes
4. **Écosystème** : Moins actif que React, Angular ou Vue.js
5. **Débogage** : Plus difficile avec le cycle de vie JSF
6. **Verbosité** : Code XML parfois verbeux

## Licence

Ce projet est un exemple éducatif.
