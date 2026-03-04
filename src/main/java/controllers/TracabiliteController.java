package controllers;

import src.Controller;
import src.GetMapping;
import src.PostMapping;
import src.ModelView;
import src.RequestParam;

import dao.ReservationDAO;
import dao.ReservationVehiculeDAO;
import dao.VehiculeDAO;
import dao.DistanceDAO;
import models.Reservation;
import models.ReservationVehicule;
import models.Vehicule;
import models.Distance;
import models.TrajetInfo;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

@Controller
public class TracabiliteController {

    private ReservationDAO reservationDAO = new ReservationDAO();
    private ReservationVehiculeDAO reservationVehiculeDAO = new ReservationVehiculeDAO();
    private VehiculeDAO vehiculeDAO = new VehiculeDAO();
    private DistanceDAO distanceDAO = new DistanceDAO();

    /**
     * Page 1 — Affiche le formulaire de saisie de date
     */
    @GetMapping("/tracabilite")
    public ModelView showForm() {
        ModelView mv = new ModelView("/WEB-INF/views/tracabilite-form.jsp");
        mv.addItem("activePage", "tracabilite");
        return mv;
    }

    /**
     * Page 2 — Affiche les résultats de traçabilité pour la date saisie.
     *
     * Pour chaque réservation à cette date :
     *  - Récupère le véhicule assigné
     *  - Récupère la distance Aéroport -> Hôtel
     *  - Calcule la distance aller-retour (x2)
     *  - Calcule la durée du trajet (distance / vitesse moyenne)
     *  - Calcule les heures de chaque étape
     */
    @PostMapping("/tracabilite/resultat")
    public ModelView showResultat(@RequestParam("date") String date) {
        ModelView mv = new ModelView("/WEB-INF/views/tracabilite-resultat.jsp");
        mv.addItem("activePage", "tracabilite");
        mv.addItem("date", date);

        try {
            Date dateSql = Date.valueOf(date);
            List<Reservation> reservations = reservationDAO.findByDateArrivee(dateSql);
            List<TrajetInfo> trajets = new ArrayList<>();

            for (Reservation r : reservations) {
                TrajetInfo trajet = new TrajetInfo();

                // Infos réservation
                trajet.setReservationId(r.getId());
                trajet.setRefClient(r.getRefClient());
                trajet.setDateArrivee(r.getDateArrivee());
                trajet.setHeureArrivee(r.getHeureArrivee());
                trajet.setNombrePersonnes(r.getNombrePersonnes());
                trajet.setHotelNom(r.getHotelNom());

                // Véhicule assigné
                ReservationVehicule rv = reservationVehiculeDAO.findByReservationId(r.getId());
                if (rv != null) {
                    Vehicule v = vehiculeDAO.findById(rv.getIdVehicule());
                    if (v != null) {
                        trajet.setVehiculeId(v.getId());
                        trajet.setVehiculeMarque(v.getMarque());
                        trajet.setVitesseMoyenne(v.getVitesseMoyenne());
                        trajet.setTempsAttente(v.getTempsAttente());

                        // Distance Aéroport -> Hôtel
                        double distAller = distanceDAO.getKm("Aéroport", r.getHotelNom());
                        trajet.setDistanceAller(distAller);
                        trajet.setDistanceAllerRetour(distAller * 2);

                        // Durée aller en minutes : (distAller / vitesse) * 60
                        double vitesse = v.getVitesseMoyenne().doubleValue();
                        double dureeAllerMin = 0;
                        if (vitesse > 0) {
                            dureeAllerMin = (distAller / vitesse) * 60;
                        }
                        double dureeRetourMin = dureeAllerMin; // même distance

                        // Durée SANS attente = aller + retour
                        double dureeSansAttente = dureeAllerMin + dureeRetourMin;
                        trajet.setDureeSansAttenteMin(dureeSansAttente);

                        // Durée AVEC attente = aller + tempsAttente + retour
                        double dureeAvecAttente = dureeAllerMin + v.getTempsAttente() + dureeRetourMin;
                        trajet.setDureeTrajetMinutes(dureeAvecAttente);

                        // Calcul des heures
                        long heureArriveeMs = r.getHeureArrivee().getTime();

                        // 1) Départ aéroport = heure arrivée client
                        trajet.setHeureDepartAeroport(r.getHeureArrivee());

                        // 2) Arrivée hôtel = départ + durée aller
                        long arriveeHotelMs = heureArriveeMs + (long)(dureeAllerMin * 60 * 1000);
                        trajet.setHeureArriveeHotel(new Time(arriveeHotelMs));

                        // --- AVEC attente ---
                        // 3a) Départ retour = arrivée hôtel + temps attente
                        long departRetourMs = arriveeHotelMs + (long)(v.getTempsAttente()) * 60 * 1000;
                        trajet.setHeureDepartRetour(new Time(departRetourMs));
                        // 4a) Retour aéroport = départ retour + durée retour
                        long retourAeroportMs = departRetourMs + (long)(dureeRetourMin * 60 * 1000);
                        trajet.setHeureRetourAeroport(new Time(retourAeroportMs));

                        // --- SANS attente ---
                        // 3b) Départ retour immédiat = arrivée hôtel
                        trajet.setHeureDepartRetourSansAttente(new Time(arriveeHotelMs));
                        // 4b) Retour aéroport = arrivée hôtel + durée retour
                        long retourSansAttenteMs = arriveeHotelMs + (long)(dureeRetourMin * 60 * 1000);
                        trajet.setHeureRetourAeroportSansAttente(new Time(retourSansAttenteMs));
                    }
                }

                trajets.add(trajet);
            }

            mv.addItem("trajets", trajets);
            mv.addItem("nbTrajets", trajets.size());

        } catch (Exception e) {
            mv.addItem("error", "Erreur lors du chargement des données : " + e.getMessage());
        }

        return mv;
    }
}
