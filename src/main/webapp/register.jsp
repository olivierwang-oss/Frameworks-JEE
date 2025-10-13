<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:useBean id="techSupport" class="com.example.beans.TechSupportBean" scope="session" />

<%
    // Récupération des paramètres du formulaire d'enregistrement
    String prenom = request.getParameter("prenom");
    String nom = request.getParameter("nom");
    String telephone = request.getParameter("telephone");
    String email = request.getParameter("email");
    String logiciel = request.getParameter("logiciel");
    String systeme = request.getParameter("systeme");
    String description = request.getParameter("description");
    
    // Mise à jour du bean avec toutes les informations
    if (email != null) {
        techSupport.setEmail(email);
    }
    if (logiciel != null) {
        techSupport.setLogiciel(logiciel);
    }
    if (systeme != null) {
        techSupport.setSysteme(systeme);
    }
    if (description != null) {
        techSupport.setDescription(description);
    }
    
    // Enregistrement du nouveau client
    if (prenom != null && nom != null && telephone != null) {
        techSupport.registerNewCustomer(prenom, nom, telephone);
    }
    
    // Redirection vers la page de confirmation
    response.sendRedirect("response.jsp");
%>
