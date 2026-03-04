package models;

import java.sql.Date;
import java.sql.Time;
import java.math.BigDecimal;

/**
 * Objet de transfert pour la traçabilité des trajets véhicules.
 * Contient les informations calculées pour un trajet aller-retour.
 */
public class TrajetInfo {
    // Réservation
    private int reservationId;
    private String refClient;
    private Date dateArrivee;
    private Time heureArrivee;
    private int nombrePersonnes;

    // Hôtel
    private String hotelNom;

    // Véhicule
    private int vehiculeId;
    private String vehiculeMarque;
    private BigDecimal vitesseMoyenne;   // km/h
    private int tempsAttente;            // minutes

    // Distance & trajet calculés
    private double distanceAller;        // km (Aéroport -> Hôtel)
    private double distanceAllerRetour;  // km (aller + retour)
    private double dureeTrajetMinutes;   // durée totale AVEC attente
    private double dureeSansAttenteMin;  // durée totale SANS attente (aller + retour seulement)
    private Time heureDepartAeroport;    // heure départ de l'aéroport (= heure arrivée du client)
    private Time heureArriveeHotel;      // heure arrivée à l'hôtel
    // AVEC attente
    private Time heureDepartRetour;      // heure départ retour = arrivée hôtel + tempsAttente
    private Time heureRetourAeroport;    // heure retour à l'aéroport (avec attente)
    // SANS attente
    private Time heureDepartRetourSansAttente;   // départ retour immédiat = arrivée hôtel
    private Time heureRetourAeroportSansAttente;  // retour aéroport sans attente

    // Constructeur
    public TrajetInfo() {}

    // Getters / Setters
    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public String getRefClient() { return refClient; }
    public void setRefClient(String refClient) { this.refClient = refClient; }

    public Date getDateArrivee() { return dateArrivee; }
    public void setDateArrivee(Date dateArrivee) { this.dateArrivee = dateArrivee; }

    public Time getHeureArrivee() { return heureArrivee; }
    public void setHeureArrivee(Time heureArrivee) { this.heureArrivee = heureArrivee; }

    public int getNombrePersonnes() { return nombrePersonnes; }
    public void setNombrePersonnes(int nombrePersonnes) { this.nombrePersonnes = nombrePersonnes; }

    public String getHotelNom() { return hotelNom; }
    public void setHotelNom(String hotelNom) { this.hotelNom = hotelNom; }

    public int getVehiculeId() { return vehiculeId; }
    public void setVehiculeId(int vehiculeId) { this.vehiculeId = vehiculeId; }

    public String getVehiculeMarque() { return vehiculeMarque; }
    public void setVehiculeMarque(String vehiculeMarque) { this.vehiculeMarque = vehiculeMarque; }

    public BigDecimal getVitesseMoyenne() { return vitesseMoyenne; }
    public void setVitesseMoyenne(BigDecimal vitesseMoyenne) { this.vitesseMoyenne = vitesseMoyenne; }

    public int getTempsAttente() { return tempsAttente; }
    public void setTempsAttente(int tempsAttente) { this.tempsAttente = tempsAttente; }

    public double getDistanceAller() { return distanceAller; }
    public void setDistanceAller(double distanceAller) { this.distanceAller = distanceAller; }

    public double getDistanceAllerRetour() { return distanceAllerRetour; }
    public void setDistanceAllerRetour(double distanceAllerRetour) { this.distanceAllerRetour = distanceAllerRetour; }

    public double getDureeTrajetMinutes() { return dureeTrajetMinutes; }
    public void setDureeTrajetMinutes(double dureeTrajetMinutes) { this.dureeTrajetMinutes = dureeTrajetMinutes; }

    public Time getHeureDepartAeroport() { return heureDepartAeroport; }
    public void setHeureDepartAeroport(Time heureDepartAeroport) { this.heureDepartAeroport = heureDepartAeroport; }

    public Time getHeureArriveeHotel() { return heureArriveeHotel; }
    public void setHeureArriveeHotel(Time heureArriveeHotel) { this.heureArriveeHotel = heureArriveeHotel; }

    public Time getHeureDepartRetour() { return heureDepartRetour; }
    public void setHeureDepartRetour(Time heureDepartRetour) { this.heureDepartRetour = heureDepartRetour; }

    public Time getHeureRetourAeroport() { return heureRetourAeroport; }
    public void setHeureRetourAeroport(Time heureRetourAeroport) { this.heureRetourAeroport = heureRetourAeroport; }

    public double getDureeSansAttenteMin() { return dureeSansAttenteMin; }
    public void setDureeSansAttenteMin(double dureeSansAttenteMin) { this.dureeSansAttenteMin = dureeSansAttenteMin; }

    public Time getHeureDepartRetourSansAttente() { return heureDepartRetourSansAttente; }
    public void setHeureDepartRetourSansAttente(Time t) { this.heureDepartRetourSansAttente = t; }

    public Time getHeureRetourAeroportSansAttente() { return heureRetourAeroportSansAttente; }
    public void setHeureRetourAeroportSansAttente(Time t) { this.heureRetourAeroportSansAttente = t; }

    /**
     * Formate la durée AVEC attente en "Xh YYmin"
     */
    public String getDureeFormatee() {
        return formatMinutes(dureeTrajetMinutes);
    }

    /**
     * Formate la durée SANS attente en "Xh YYmin"
     */
    public String getDureeSansAttenteFormatee() {
        return formatMinutes(dureeSansAttenteMin);
    }

    private String formatMinutes(double minutes) {
        int totalMin = (int) Math.round(minutes);
        int h = totalMin / 60;
        int m = totalMin % 60;
        if (h > 0) {
            return h + "h " + String.format("%02d", m) + "min";
        }
        return m + " min";
    }
}
