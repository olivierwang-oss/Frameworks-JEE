package com.example.tp5.model;

import jakarta.validation.constraints.*;
import java.io.Serializable;

/**
 * Classe représentant un utilisateur avec validation des données
 */
public class User implements Serializable {
    
    @NotEmpty(message = "Le nom est obligatoire")
    @Size(min = 2, max = 50, message = "Le nom doit contenir entre 2 et 50 caractères")
    private String nom;
    
    @NotEmpty(message = "Le prénom est obligatoire")
    @Size(min = 2, max = 50, message = "Le prénom doit contenir entre 2 et 50 caractères")
    private String prenom;
    
    @NotEmpty(message = "L'email est obligatoire")
    @Email(message = "L'email doit être valide")
    private String email;
    
    @NotNull(message = "L'âge est obligatoire")
    @Min(value = 18, message = "Vous devez avoir au moins 18 ans")
    @Max(value = 100, message = "L'âge ne peut pas dépasser 100 ans")
    private Long age;
    
    @NotEmpty(message = "Le mot de passe est obligatoire")
    @Size(min = 6, message = "Le mot de passe doit contenir au moins 6 caractères")
    @Pattern(regexp = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).*$", 
             message = "Le mot de passe doit contenir au moins une majuscule, une minuscule et un chiffre")
    private String motDePasse;
    
    @NotEmpty(message = "Le téléphone est obligatoire")
    @Pattern(regexp = "^0[1-9][0-9]{8}$", 
             message = "Le numéro de téléphone doit être au format français (10 chiffres commençant par 0)")
    private String telephone;
    
    // Constructeurs
    public User() {
    }
    
    public User(String nom, String prenom, String email, Long age, String motDePasse, String telephone) {
        this.nom = nom;
        this.prenom = prenom;
        this.email = email;
        this.age = age;
        this.motDePasse = motDePasse;
        this.telephone = telephone;
    }
    
    // Getters et Setters
    public String getNom() {
        return nom;
    }
    
    public void setNom(String nom) {
        this.nom = nom;
    }
    
    public String getPrenom() {
        return prenom;
    }
    
    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public Long getAge() {
        return age;
    }
    
    public void setAge(Long age) {
        this.age = age;
    }
    
    public String getMotDePasse() {
        return motDePasse;
    }
    
    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }
    
    public String getTelephone() {
        return telephone;
    }
    
    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }
    
    @Override
    public String toString() {
        return "User{" +
                "nom='" + nom + '\'' +
                ", prenom='" + prenom + '\'' +
                ", email='" + email + '\'' +
                ", age=" + age +
                ", telephone='" + telephone + '\'' +
                '}';
    }
}
