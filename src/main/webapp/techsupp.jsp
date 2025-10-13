<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:useBean id="techSupport" class="com.example.beans.TechSupportBean" scope="session" />

<%
    // Si la requête est soumise
    if (request.getMethod().equalsIgnoreCase("POST")) {
        String email = request.getParameter("email");
        String logiciel = request.getParameter("logiciel");
        String systeme = request.getParameter("systeme");
        String description = request.getParameter("description");
        
        // Stocker les informations dans le bean
        techSupport.setEmail(email);
        techSupport.setLogiciel(logiciel);
        techSupport.setSysteme(systeme);
        techSupport.setDescription(description);
        
        // Vérifier si le client est connu
        if (techSupport.isCustomerKnown()) {
            // Client connu, charger ses informations et rediriger vers response
            techSupport.loadCustomerFromDB();
            response.sendRedirect("response.jsp");
        } else {
            // Client inconnu, rediriger vers le formulaire d'enregistrement
            response.sendRedirect("regform.jsp?email=" + email + 
                                "&logiciel=" + logiciel + 
                                "&systeme=" + systeme + 
                                "&description=" + description);
        }
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Site de maintenance</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h1 {
            text-align: center;
        }
        form {
            width: 500px;
            margin: 0 auto;
        }
        table {
            width: 100%;
        }
        td {
            padding: 5px;
        }
        input[type="text"], select, textarea {
            width: 100%;
            padding: 5px;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        input[type="submit"] {
            margin-top: 10px;
            padding: 8px 20px;
        }
    </style>
</head>
<body>
    <h1>Demande du support technique</h1>
    
    <form method="post" action="techsupp.jsp">
        <table>
            <tr>
                <td>Email</td>
                <td><input type="text" name="email" required></td>
            </tr>
            <tr>
                <td>logiciel</td>
                <td>
                    <select name="logiciel" required>
                        <option value="Microsoft Word">Microsoft Word</option>
                        <option value="Microsoft Excel">Microsoft Excel</option>
                        <option value="Microsoft PowerPoint">Microsoft PowerPoint</option>
                        <option value="Adobe Photoshop">Adobe Photoshop</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Système d'exploitation</td>
                <td>
                    <select name="systeme" required>
                        <option value="Windows XP">Windows XP</option>
                        <option value="Windows 7">Windows 7</option>
                        <option value="Windows 10">Windows 10</option>
                        <option value="Windows 11">Windows 11</option>
                        <option value="Mac OS">Mac OS</option>
                        <option value="Linux">Linux</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td colspan="2">Description du problème</td>
            </tr>
            <tr>
                <td colspan="2">
                    <textarea name="description" required></textarea>
                </td>
            </tr>
        </table>
        
        <input type="submit" value="Soumettre la requete">
    </form>
</body>
</html>
