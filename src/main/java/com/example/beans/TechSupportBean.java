package com.example.beans;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

public class TechSupportBean implements Serializable {
    private String email;
    private String logiciel;
    private String systeme;
    private String description;
    private Customer customer;
    
    // Simulation d'une base de données de clients
    private static Map<String, Customer> clientsDB = new HashMap<>();
    
    static {
        // Ajout de quelques clients de test
        clientsDB.put("jean.dupont@email.com", new Customer("Jean", "Dupont", "0123456789", "jean.dupont@email.com"));
        clientsDB.put("marie.martin@email.com", new Customer("Marie", "Martin", "0987654321", "marie.martin@email.com"));
    }

    public TechSupportBean() {
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getLogiciel() {
        return logiciel;
    }

    public void setLogiciel(String logiciel) {
        this.logiciel = logiciel;
    }

    public String getSysteme() {
        return systeme;
    }

    public void setSysteme(String systeme) {
        this.systeme = systeme;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Customer getCustomer() {
        return customer;
    }

    public void setCustomer(Customer customer) {
        this.customer = customer;
    }

    /**
     * Vérifie si le client existe dans la base de données
     * @return true si le client existe, false sinon
     */
    public boolean isCustomerKnown() {
        if (email == null || email.isEmpty()) {
            return false;
        }
        return clientsDB.containsKey(email);
    }

    /**
     * Récupère les informations du client depuis la base de données
     */
    public void loadCustomerFromDB() {
        if (email != null && !email.isEmpty()) {
            customer = clientsDB.get(email);
        }
    }

    /**
     * Enregistre un nouveau client dans la base de données
     */
    public void registerNewCustomer(String prenom, String nom, String telephone) {
        customer = new Customer(prenom, nom, telephone, email);
        clientsDB.put(email, customer);
    }

    /**
     * Méthode pour obtenir tous les clients (pour test)
     */
    public static Map<String, Customer> getAllClients() {
        return clientsDB;
    }
}
