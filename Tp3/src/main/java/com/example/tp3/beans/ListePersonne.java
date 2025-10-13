package com.example.tp3.beans;

import java.io.Serializable;
import java.util.Hashtable;
import java.util.Collection;

public class ListePersonne implements Serializable {
    private Hashtable<String, Personne> listePersonnes;

    public ListePersonne() {
        listePersonnes = new Hashtable<>();
    }

    public void ajouterPersonne(Personne personne) {
        listePersonnes.put(personne.getUser(), personne);
    }

    public Personne getPersonne(String user) {
        return listePersonnes.get(user);
    }

    public boolean existePersonne(String user) {
        return listePersonnes.containsKey(user);
    }

    public Collection<Personne> getToutesLesPersonnes() {
        return listePersonnes.values();
    }

    public int getNombrePersonnes() {
        return listePersonnes.size();
    }
}
