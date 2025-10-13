<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Exercice 2 - Calcul du Factoriel</title>
</head>
<body>
    <h1>Calcul du Factoriel</h1>
    
    <%!
        // Méthode pour calculer le factoriel
        public long factoriel(int n) {
            if (n < 0) {
                return -1; // Erreur pour les nombres négatifs
            }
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
    
    <form method="post" action="exercice2.jsp">
        <label for="nombre">Entrez un nombre : </label>
        <input type="number" id="nombre" name="nombre" min="0" required>
        <input type="submit" value="Calculer">
    </form>
    
    <%
        String nombreStr = request.getParameter("nombre");
        if (nombreStr != null && !nombreStr.isEmpty()) {
            try {
                int nombre = Integer.parseInt(nombreStr);
                if (nombre < 0) {
                    out.println("<p style='color: red;'>Erreur : Veuillez entrer un nombre positif.</p>");
                } else if (nombre > 20) {
                    out.println("<p style='color: orange;'>Attention : Le nombre est trop grand, risque de dépassement.</p>");
                } else {
                    long resultat = factoriel(nombre);
                    out.println("<h2>Résultat :</h2>");
                    out.println("<p>" + nombre + " ! = " + resultat + "</p>");
                }
            } catch (NumberFormatException e) {
                out.println("<p style='color: red;'>Erreur : Veuillez entrer un nombre valide.</p>");
            }
        }
    %>
</body>
</html>
