<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.tp3.beans.ListePersonne" %>
<%@ page import="com.example.tp3.beans.Personne" %>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des users</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
        }
        th, td {
            border: 1px solid black;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <h2 style="text-align: center;">Liste des users enregistrés</h2>
    
    <% 
        ListePersonne listePersonne = (ListePersonne) request.getAttribute("listePersonne");
        if (listePersonne != null && listePersonne.getNombrePersonnes() > 0) {
    %>
    
    <table>
        <thead>
            <tr>
                <th>User</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Téléphone</th>
            </tr>
        </thead>
        <tbody>
            <% 
                for (Personne personne : listePersonne.getToutesLesPersonnes()) {
            %>
            <tr>
                <td><%= personne.getUser() %></td>
                <td><%= personne.getNom() %></td>
                <td><%= personne.getPrenom() %></td>
                <td><%= personne.getTelephone() %></td>
            </tr>
            <% 
                }
            %>
        </tbody>
    </table>
    
    <% 
        } else {
    %>
        <p style="text-align: center;">Aucun user enregistré pour le moment.</p>
    <% 
        }
    %>
    
    <br/>
    <div style="text-align: center;">
        <a href="index.jsp">Ajouter un nouveau user</a>
    </div>
</body>
</html>
