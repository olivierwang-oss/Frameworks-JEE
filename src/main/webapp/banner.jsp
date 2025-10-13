<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:useBean id="techSupport" class="com.example.beans.TechSupportBean" scope="session" />

<%
    if (techSupport.getCustomer() != null) {
        String prenom = techSupport.getCustomer().getPrenom();
        String nom = techSupport.getCustomer().getNom();
%>
        <div style="background-color: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
            <h2>Bienvenue <%= prenom %> <%= nom %> !</h2>
        </div>
<%
    }
%>
