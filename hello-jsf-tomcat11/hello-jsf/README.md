# hello-jsf (Tomcat 11 + JSF 4 + CDI)

Projet squelette pour démarrer rapidement une appli JSF (Jakarta Faces 4) sur Tomcat 11 avec CDI (Weld).

## Prérequis
- Java 17+
- Maven 3.8+
- Tomcat 11.x (Servlet 6)

## Build
```bash
mvn clean package
```
Le WAR se trouve dans `target/hello-jsf-1.0.0.war`.

## Lancement dans IntelliJ IDEA Ultimate
1. **Run → Edit Configurations… → + → Tomcat Server → Local**.
2. Dans **Server**, pointez vers votre dossier Tomcat.
3. Dans **Deployment**, ajoutez l’artefact **`hello-jsf:war exploded`**.
4. **Application context** : `/hello-jsf` (par ex.).
5. Lancez ▶︎ puis ouvrez `http://localhost:8080/hello-jsf/index.xhtml`.

## Structure
```
src/
  main/
    java/com/example/HelloBean.java
    webapp/
      index.xhtml
      WEB-INF/
        web.xml
        beans.xml
```

## Débogage rapide
- 404 sur `.xhtml` → vérifier le mapping `*.xhtml` et le context path.
- `ClassNotFoundException: FacesServlet` → la dépendance `jakarta.faces` doit être empaquetée (Mojarra).
- EL ne résout pas `#{helloBean}` → CDI non démarré (vérifier `weld-servlet-core` et `beans.xml`).
- Éviter de mélanger `javax.*` et `jakarta.*`.
