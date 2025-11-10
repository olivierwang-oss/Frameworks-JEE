# 🔧 CORRECTION DE L'ERREUR "userBean est résolu en null"

Date : 3 novembre 2025

## ❌ L'ERREUR

```
/index.xhtml @138,95 value="#{userBean.user.nom}": 
La cible est inaccessible, l'identifiant [userBean] est résolu en null
```

## 🔍 EXPLICATION

Cette erreur signifie que **JSF ne trouve pas le Managed Bean** `userBean` dans le contexte de l'application.

### Causes possibles :

1. **Incompatibilité entre Jakarta EE 9+ et Tomcat simple**
   - Tomcat ne supporte que javax.* (Java EE 8)
   - Les nouvelles versions utilisent jakarta.* (Jakarta EE 9+)
   
2. **Annotations CDI non supportées**
   - `@Named` nécessite un conteneur CDI complet
   - Tomcat seul n'a pas CDI
   
3. **Bean non enregistré**
   - Les annotations ne sont pas reconnues
   - Le bean n'est pas créé par le conteneur

## ✅ SOLUTIONS APPLIQUÉES

### 1. Changement des dépendances Maven

**AVANT (Jakarta EE 9+ - ne marche pas sur Tomcat) :**
```xml
<dependency>
    <groupId>org.glassfish</groupId>
    <artifactId>jakarta.faces</artifactId>
    <version>3.0.3</version>
</dependency>
```

**APRÈS (Java EE 8 - compatible Tomcat) :**
```xml
<dependency>
    <groupId>org.glassfish</groupId>
    <artifactId>javax.faces</artifactId>
    <version>2.3.9</version>
</dependency>
```

### 2. Changement des imports dans UserBean.java

**AVANT :**
```java
import jakarta.enterprise.context.SessionScoped;
import jakarta.inject.Named;

@Named("userBean")
@SessionScoped
```

**APRÈS :**
```java
import javax.faces.bean.ManagedBean;
import javax.faces.bean.SessionScoped;

@ManagedBean(name = "userBean")
@SessionScoped
```

### 3. Changement des imports dans User.java

**AVANT :**
```java
import jakarta.validation.constraints.*;
```

**APRÈS :**
```java
import javax.validation.constraints.*;
```

### 4. Mise à jour du web.xml

**AVANT :**
```xml
<servlet-class>jakarta.faces.webapp.FacesServlet</servlet-class>
<param-name>jakarta.faces.PROJECT_STAGE</param-name>
```

**APRÈS :**
```xml
<servlet-class>javax.faces.webapp.FacesServlet</servlet-class>
<param-name>javax.faces.PROJECT_STAGE</param-name>
```

## 📝 ÉTAPES POUR CORRIGER

1. **Nettoyer et recompiler le projet :**
```bash
mvn clean install
```

2. **Supprimer l'ancien déploiement** (dossier webapps de Tomcat)

3. **Redéployer** le nouveau WAR

4. **Redémarrer Tomcat**

5. **Tester** l'application sur http://localhost:8080/TP5-1.0-SNAPSHOT/

## 🎯 POURQUOI CELA FONCTIONNE MAINTENANT

| Aspect | Avant | Après |
|--------|-------|-------|
| Package | jakarta.* | javax.* |
| Version JSF | 3.0 (Jakarta EE 9) | 2.3 (Java EE 8) |
| Annotations | @Named (CDI) | @ManagedBean (JSF) |
| Serveur requis | TomEE/Payara/WildFly | Tomcat simple |
| Validation | jakarta.validation | javax.validation |

## 🖥️ SERVEURS COMPATIBLES

### ✅ Avec la configuration APRÈS (javax.*) :
- **Apache Tomcat 9.x** ✅ (recommandé)
- **Apache Tomcat 10.0.x** ❌ (utilise jakarta.*)
- **TomEE 8.x** ✅
- **Jetty 9.4.x** ✅

### ✅ Avec la configuration AVANT (jakarta.*) :
- **Apache TomEE 9.x** ✅
- **Apache Tomcat 10.1.x** ✅
- **WildFly 26+** ✅
- **Payara 6+** ✅
- **GlassFish 6+** ✅

## 🔄 SI VOUS VOULEZ UTILISER JAKARTA EE 9+

Si vous avez **TomEE 9+** ou **WildFly**, vous pouvez revenir aux dépendances jakarta.*

Changez dans pom.xml :
```xml
<!-- Revenir à Jakarta EE 9+ -->
<dependency>
    <groupId>org.glassfish</groupId>
    <artifactId>jakarta.faces</artifactId>
    <version>3.0.3</version>
</dependency>
```

Et dans les imports Java :
```java
import jakarta.faces.bean.ManagedBean;
import jakarta.validation.constraints.*;
```

## 🐛 DÉBOGAGE SUPPLÉMENTAIRE

### Vérifier que le bean est bien créé :

1. **Activer les logs JSF** dans web.xml :
```xml
<context-param>
    <param-name>javax.faces.PROJECT_STAGE</param-name>
    <param-value>Development</param-value>
</context-param>
```

2. **Vérifier les logs Tomcat** (catalina.out) pour voir si le bean est scanné

3. **Tester avec une page simple** :
```xhtml
<h:outputText value="#{userBean != null ? 'Bean trouvé!' : 'Bean NULL'}" />
```

### Si l'erreur persiste :

1. **Vérifier que beans.xml existe** dans WEB-INF/
2. **Vérifier que les classes sont bien compilées** dans target/classes/
3. **Nettoyer le cache** : 
   - Supprimer target/
   - Supprimer .m2/repository/com/example/TP5/
4. **Vérifier la structure** des packages

## 📦 STRUCTURE FINALE DU PROJET

```
src/main/
├── java/
│   └── com/example/tp5/
│       ├── bean/
│       │   └── UserBean.java        ← @ManagedBean (javax)
│       └── model/
│           └── User.java            ← @NotEmpty (javax.validation)
├── resources/
│   └── messages_fr.properties
└── webapp/
    ├── WEB-INF/
    │   ├── web.xml                  ← javax.faces
    │   ├── faces-config.xml         ← version 2.3
    │   └── beans.xml
    ├── index.xhtml                  ← #{userBean.user.nom}
    └── success.xhtml
```

## ✅ CHECKLIST DE VÉRIFICATION

- [ ] pom.xml utilise `javax.faces` version 2.3.9
- [ ] UserBean.java utilise `@ManagedBean` de `javax.faces.bean`
- [ ] User.java utilise les imports `javax.validation.constraints.*`
- [ ] web.xml utilise `javax.faces.webapp.FacesServlet`
- [ ] faces-config.xml est en version 2.3
- [ ] Le projet est recompilé (`mvn clean install`)
- [ ] Tomcat est redémarré
- [ ] L'ancien WAR est supprimé du webapps/

## 🎓 LEÇON APPRISE

**Différence Jakarta EE vs Java EE :**

| Java EE 8 (ancien) | Jakarta EE 9+ (nouveau) |
|-------------------|------------------------|
| javax.* | jakarta.* |
| Tomcat 9 | Tomcat 10+ |
| JSF 2.3 | JSF 3.0+ |
| Plus compatible | Plus moderne |

**Pour un projet étudiant sur Tomcat 9 : utilisez javax.*** ✅

---

**Fichier créé le :** 3 novembre 2025
**Dernière mise à jour :** 3 novembre 2025
