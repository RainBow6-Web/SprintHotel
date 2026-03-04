package controllers;

import src.Controller;
import src.GetMapping;
import src.ModelView;

import dao.ReservationDAO;
import dao.VehiculeDAO;
import dao.HotelDAO;

@Controller
public class HomeController {

    private ReservationDAO reservationDAO = new ReservationDAO();
    private VehiculeDAO vehiculeDAO = new VehiculeDAO();
    private HotelDAO hotelDAO = new HotelDAO();

    /**
     * Page d'accueil / Tableau de bord
     */
    @GetMapping("/accueil")
    public ModelView accueil() {
        ModelView mv = new ModelView("/WEB-INF/views/accueil.jsp");
        mv.addItem("activePage", "accueil");
        try {
            mv.addItem("nbReservations", reservationDAO.findAll().size());
        } catch (Exception e) {
            mv.addItem("nbReservations", 0);
        }
        try {
            mv.addItem("nbVehicules", vehiculeDAO.findAll().size());
        } catch (Exception e) {
            mv.addItem("nbVehicules", 0);
        }
        try {
            mv.addItem("nbHotels", hotelDAO.findAll().size());
        } catch (Exception e) {
            mv.addItem("nbHotels", 0);
        }
        return mv;
    }
}
