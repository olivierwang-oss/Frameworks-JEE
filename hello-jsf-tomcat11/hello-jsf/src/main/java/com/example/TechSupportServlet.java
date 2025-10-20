package com.example;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/support/TechSupportServlet")
public class TechSupportServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Récupération des paramètres du formulaire
        String prenom = request.getParameter("prenom");
        String nom = request.getParameter("nom");
        String email = request.getParameter("email");
        String telephone = request.getParameter("telephone");
        String logiciel = request.getParameter("logiciel");
        String systemeExploitation = request.getParameter("systemeExploitation");
        String descriptionProbleme = request.getParameter("descriptionProbleme");

        // Génération de la page de confirmation
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Support technique: Confirmation de la demande</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; max-width: 800px; margin: 20px auto; padding: 20px; }");
        out.println("h1 { color: #003366; border-bottom: 2px solid #003366; padding-bottom: 10px; }");
        out.println("p { margin: 10px 0; }");
        out.println(".confirmation { background-color: #f0f0f0; padding: 20px; border: 1px solid #ccc; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<h1>Support technique: Confirmation de la demande</h1>");
        out.println("<div class='confirmation'>");
        out.println("<p><strong>Prénom:</strong> " + escapeHtml(prenom) + "</p>");
        out.println("<p><strong>Nom:</strong> " + escapeHtml(nom) + "</p>");
        out.println("<p><strong>Email:</strong> " + escapeHtml(email) + "</p>");
        out.println("<p><strong>Téléphone:</strong> " + escapeHtml(telephone) + "</p>");
        out.println("<p><strong>Logiciel:</strong> " + escapeHtml(logiciel) + "</p>");
        out.println("<p><strong>Système d'exploitation:</strong> " + escapeHtml(systemeExploitation) + "</p>");
        out.println("<p><strong>Problème:</strong> " + escapeHtml(descriptionProbleme) + "</p>");
        out.println("</div>");
        out.println("<p><strong>Merci pour ces informations.</strong></p>");
        out.println("<p>Votre problème sera résolu dans les 24 heures</p>");
        out.println("</body>");
        out.println("</html>");
    }

    private String escapeHtml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }
}
