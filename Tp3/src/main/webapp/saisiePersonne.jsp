<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Saisie des informations</title>
</head>
<body>
    <h2>Saisissez les renseignements de la personne</h2>
    <form action="controleur" method="post">
        <input type="hidden" name="user" value="<%= request.getAttribute("user") %>" />
        
        <label for="nom">User :</label>
        <span><%= request.getAttribute("user") %></span>
        <br/><br/>
        
        <label for="nom">Nom :</label>
        <input type="text" id="nom" name="nom" required />
        <br/><br/>
        
        <label for="prenom">Prénom :</label>
        <input type="text" id="prenom" name="prenom" required />
        <br/><br/>
        
        <label for="telephone">Téléphone :</label>
        <input type="text" id="telephone" name="telephone" required />
        <br/><br/>
        
        <input type="submit" value="Valider" />
    </form>
</body>
</html>
