<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Exercice 1 - Factoriel de 0 à 9</title>
</head>
<body>
    <h1>Factoriel des nombres de 0 à 9</h1>
    <%!
        // Méthode pour calculer le factoriel
        public long factoriel(int n) {
            if (n <= 1) {
                return 1;
            }
            long resultat = 1;
            for (int i = 2; i <= n; i++) {
                resultat *= i;
            }
            return resultat;
        }
    %>
    <ul>
        <% for (int i = 0; i <= 9; i++) { %>
            <li><%= i %> ! = <%= factoriel(i) %></li>
        <% } %>
    </ul>
</body>
</html>
