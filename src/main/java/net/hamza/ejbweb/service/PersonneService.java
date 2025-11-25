package net.hamza.ejbweb.service;

import jakarta.annotation.PostConstruct;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import net.hamza.ejbweb.model.Personne;

import java.util.List;
import java.util.UUID;

    @Stateless
    public class PersonneService {

        @PersistenceContext(unitName = "default")
    private EntityManager em;

    @PostConstruct
    public void init() {
        em.createNativeQuery("SELECT 1").getSingleResult();

        if (getAllPersonnes().isEmpty()) {
            createPersonne(new Personne(25, "Doe", "John"));
            createPersonne(new Personne(30, "Smith", "Jane"));
            createPersonne(new Personne(28, "Dupont", "Alice"));
        }
    }

    public void createPersonne(Personne personne) {
        em.persist(personne);
    }

    public List<Personne> getAllPersonnes() {
        TypedQuery<Personne> query = em.createQuery("SELECT p FROM Personne p", Personne.class);
        return query.getResultList();
    }

    public Personne getPersonneById(UUID id) {
        return em.find(Personne.class, id);
    }

    public void updatePersonne(Personne personne) {
        em.merge(personne);
    }

    public void deletePersonne(UUID id) {
        Personne personne = getPersonneById(id);
        if (personne != null) {
            em.remove(personne);
        }
    }
}