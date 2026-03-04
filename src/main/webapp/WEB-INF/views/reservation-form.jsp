<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="models.Hotel" %>
<% request.setAttribute("activePage", "reservation-form"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouvelle Réservation - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content" style="max-width: 720px;">
        <div class="page-header">
            <h1>Nouvelle Réservation</h1>
            <p>Enregistrer une nouvelle réservation client</p>
        </div>

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">
                ✅ <%= request.getAttribute("success") %>
            </div>
        <% } %>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                ❌ <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="card">
            <form action="${pageContext.request.contextPath}/reservation/save" method="POST">
                <div class="form-group">
                    <label for="hotelId">Hôtel *</label>
                    <select name="hotelId" id="hotelId" required>
                        <option value="">-- Sélectionnez un hôtel --</option>
                        <% 
                        List<Hotel> hotels = (List<Hotel>) request.getAttribute("hotels");
                        if (hotels != null) {
                            for (Hotel hotel : hotels) { 
                        %>
                            <option value="<%= hotel.getId() %>">
                                <%= hotel.getNom() %> (<%= hotel.getCode() %>)
                            </option>
                        <% 
                            }
                        } 
                        %>
                    </select>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="dateArrivee">Date d'arrivée *</label>
                        <input type="date" name="dateArrivee" id="dateArrivee" required>
                    </div>
                    <div class="form-group">
                        <label for="heureArrivee">Heure d'arrivée *</label>
                        <input type="time" name="heureArrivee" id="heureArrivee" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="nombrePersonnes">Nombre de personnes *</label>
                        <input type="number" name="nombrePersonnes" id="nombrePersonnes" min="1" required>
                    </div>
                    <div class="form-group">
                        <label for="refClient">Référence client *</label>
                        <input type="text" name="refClient" id="refClient" placeholder="REF123" required>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-block btn-lg">📝 Enregistrer la réservation</button>
            </form>
        </div>
    </div>
</body>
</html>
