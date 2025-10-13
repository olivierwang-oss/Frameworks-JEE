<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:useBean id="techSupport" class="com.example.beans.TechSupportBean" scope="session" />

<!DOCTYPE html>
<html>
<head>
    <title>Confirmation de la requête</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .banner {
            background-color: #4CAF50;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .content {
            width: 600px;
            margin: 0 auto;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .info-box {
            background-color: #f9f9f9;
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 5px;
            margin-top: 20px;
        }
        .info-row {
            margin: 10px 0;
        }
        .info-label {
            font-weight: bold;
            color: #555;
        }
        .success-message {
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="content">
        <%-- Inclusion de la bannière avec le nom du client --%>
        <jsp:include page="banner.jsp" />
        
        <h1>Confirmation de votre requête de support technique</h1>
        
        <div class="success-message">
            <strong>Merci !</strong> Votre requête a été enregistrée avec succès.
        </div>
        
        <div class="info-box">
            <h2>Détails de votre requête :</h2>
            
            <div class="info-row">
                <span class="info-label">Email :</span>
                <%= techSupport.getEmail() %>
            </div>
            
            <%
                if (techSupport.getCustomer() != null) {
            %>
                <div class="info-row">
                    <span class="info-label">Nom complet :</span>
                    <%= techSupport.getCustomer().getPrenom() %> <%= techSupport.getCustomer().getNom() %>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Téléphone :</span>
                    <%= techSupport.getCustomer().getTelephone() %>
                </div>
            <%
                }
            %>
            
            <div class="info-row">
                <span class="info-label">Logiciel :</span>
                <%= techSupport.getLogiciel() %>
            </div>
            
            <div class="info-row">
                <span class="info-label">Système d'exploitation :</span>
                <%= techSupport.getSysteme() %>
            </div>
            
            <div class="info-row">
                <span class="info-label">Description du problème :</span><br>
                <div style="margin-top: 10px; padding: 10px; background-color: white; border: 1px solid #ddd; border-radius: 3px;">
                    <%= techSupport.getDescription() %>
                </div>
            </div>
        </div>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="techsupp.jsp" style="text-decoration: none; background-color: #008CBA; color: white; padding: 10px 20px; border-radius: 5px;">
                Nouvelle requête
            </a>
        </div>
    </div>
</body>
</html>
