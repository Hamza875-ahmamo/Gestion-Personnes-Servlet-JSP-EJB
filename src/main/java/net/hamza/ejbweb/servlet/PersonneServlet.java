package net.hamza.ejbweb.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import net.hamza.ejbweb.model.Personne;
import net.hamza.ejbweb.service.PersonneService;

import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/personnes")
public class PersonneServlet extends HttpServlet {

    @EJB
    private PersonneService personneService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("create".equals(action)) {
            req.getRequestDispatcher("/create.jsp").forward(req, resp);

        } else if ("edit".equals(action)) {
            UUID id = UUID.fromString(req.getParameter("id"));
            Personne personne = personneService.getPersonneById(id);
            req.setAttribute("personne", personne);
            req.getRequestDispatcher("/edit.jsp").forward(req, resp);

        } else if ("delete".equals(action)) {
            UUID id = UUID.fromString(req.getParameter("id"));
            personneService.deletePersonne(id);
            resp.sendRedirect(req.getContextPath() + "/personnes");

        } else {
            List<Personne> personnes = personneService.getAllPersonnes();
            req.setAttribute("personnes", personnes);
            req.getRequestDispatcher("/list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("update".equals(action)) {
            UUID id = UUID.fromString(req.getParameter("id"));
            String nom = req.getParameter("nom");
            String prenom = req.getParameter("prenom");
            int age = Integer.parseInt(req.getParameter("age"));

            Personne personne = personneService.getPersonneById(id);
            personne.setNom(nom);
            personne.setPrenom(prenom);
            personne.setAge(age);

            personneService.updatePersonne(personne);
            resp.sendRedirect(req.getContextPath() + "/personnes");

        } else {
            String nom = req.getParameter("nom");
            String prenom = req.getParameter("prenom");
            int age = Integer.parseInt(req.getParameter("age"));

            Personne personne = new Personne(age, nom, prenom);
            personneService.createPersonne(personne);

            resp.sendRedirect(req.getContextPath() + "/personnes");
        }
    }
}
