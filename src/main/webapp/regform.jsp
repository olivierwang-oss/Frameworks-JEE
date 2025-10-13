<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Enregistrement du client</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h1 {
            text-align: center;
        }
        form {
            width: 400px;
            margin: 0 auto;
        }
        table {
            width: 100%;
        }
        td {
            padding: 5px;
        }
        input[type="text"] {
            width: 100%;
            padding: 5px;
        }
        input[type="submit"] {
            margin-top: 10px;
            padding: 8px 20px;
        }
    </style>
</head>
<body>
    <h1>Enregistrement du client</h1>
    
    <form method="post" action="register.jsp">
        <p>Informations requises :</p>
        <table>
            <tr>
                <td>Prenom</td>
                <td><input type="text" name="prenom" required></td>
            </tr>
            <tr>
                <td>Nom</td>
                <td><input type="text" name="nom" required></td>
            </tr>
            <tr>
                <td>Telephone</td>
                <td><input type="text" name="telephone" required></td>
            </tr>
        </table>
        
        <input type="hidden" name="email" value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
        <input type="hidden" name="logiciel" value="<%= request.getParameter("logiciel") != null ? request.getParameter("logiciel") : "" %>">
        <input type="hidden" name="systeme" value="<%= request.getParameter("systeme") != null ? request.getParameter("systeme") : "" %>">
        <input type="hidden" name="description" value="<%= request.getParameter("description") != null ? request.getParameter("description") : "" %>">
        
        <input type="submit" value="Soumettre la requete">
    </form>
</body>
</html>
