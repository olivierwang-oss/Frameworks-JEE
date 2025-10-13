package com.example.tp3.servlet;

import com.example.tp3.beans.ListePersonne;
import com.example.tp3.beans.Personne;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "ControleurServlet", value = "/controleur")
public class ControleurServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Initialiser la liste des personnes dans la session si elle n'existe pas
        ListePersonne listePersonne = (ListePersonne) session.getAttribute("listePersonne");
        if (listePersonne == null) {
            listePersonne = new ListePersonne();
            session.setAttribute("listePersonne", listePersonne);
        }
        
        // Récupérer le paramètre user
        String user = request.getParameter("user");
        
        if (user != null && !user.trim().isEmpty()) {
            // Vérifier si le user existe déjà
            if (listePersonne.existePersonne(user)) {
                // User connu : rediriger vers la liste des users
                request.setAttribute("listePersonne", listePersonne);
                request.getRequestDispatcher("/listeUsers.jsp").forward(request, response);
            } else {
                // User inconnu : récupérer les autres paramètres
                String nom = request.getParameter("nom");
                String prenom = request.getParameter("prenom");
                String telephone = request.getParameter("telephone");
                
                if (nom != null && prenom != null && telephone != null) {
                    // Les informations sont complètes : créer la personne
                    Personne personne = new Personne(user, nom, prenom, telephone);
                    listePersonne.ajouterPersonne(personne);
                    
                    // Rediriger vers la liste des users
                    request.setAttribute("listePersonne", listePersonne);
                    request.getRequestDispatcher("/listeUsers.jsp").forward(request, response);
                } else {
                    // Informations manquantes : demander la saisie
                    request.setAttribute("user", user);
                    request.getRequestDispatcher("/saisiePersonne.jsp").forward(request, response);
                }
            }
        } else {
            // Pas de user : rediriger vers la page d'accueil
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        }
    }
}
