package com.example.tp5.bean;

import com.example.tp5.model.User;
import jakarta.enterprise.context.SessionScoped;
import jakarta.inject.Named;
import java.io.Serializable;

/**
 * Managed Bean pour gérer l'inscription d'un utilisateur
 */
@Named("userBean")
@SessionScoped
public class UserBean implements Serializable {
    
    private User user = new User();
    private boolean registered = false;
    
    public UserBean() {
    }
    
    /**
     * Méthode appelée lors de la soumission du formulaire
     */
    public String register() {
        // Simulation de l'enregistrement
        System.out.println("Enregistrement de l'utilisateur : " + user);
        registered = true;
        return "success";
    }
    
    /**
     * Réinitialiser le formulaire
     */
    public String reset() {
        user = new User();
        registered = false;
        return "index";
    }
    
    // Getters et Setters
    public User getUser() {
        return user;
    }
    
    public void setUser(User user) {
        this.user = user;
    }
    
    public boolean isRegistered() {
        return registered;
    }
    
    public void setRegistered(boolean registered) {
        this.registered = registered;
    }
}
