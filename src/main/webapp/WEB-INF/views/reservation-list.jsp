<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="models.Reservation" %>
<% request.setAttribute("activePage", "reservations"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Réservations - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h1>Liste des Réservations</h1>
            <p>Consulter toutes les réservations enregistrées</p>
        </div>

        <!-- Messages -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger">
                ⚠️ <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (request.getAttribute("filterDate") != null) { %>
            <div class="alert alert-info">
                🔍 Filtre actif : Date d'arrivée = <strong><%= request.getAttribute("filterDate") %></strong>
                <a href="<%= request.getContextPath() %>/reservations" class="btn btn-secondary btn-sm" style="margin-left: 12px;">Effacer</a>
            </div>
        <% } %>

        <!-- Filtre -->
        <div class="card">
            <form action="reservations/filter" method="get" class="filter-bar">
                <label for="dateArrivee">🗓️ Filtrer par date :</label>
                <input type="date" id="dateArrivee" name="dateArrivee"
                       value="<%= request.getAttribute("filterDate") != null ? request.getAttribute("filterDate") : "" %>">
                <button type="submit" class="btn btn-primary">🔍 Filtrer</button>
            </form>
        </div>

        <!-- Tableau -->
        <div class="card">
            <%
                List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
                if (reservations != null && !reservations.isEmpty()) {
            %>
            <div class="action-bar">
                <span class="badge badge-info" style="font-size: 14px; padding: 8px 16px;">📊 Total : <%= reservations.size() %> réservation(s)</span>
                <a href="${pageContext.request.contextPath}/reservation/form" class="btn btn-success btn-sm">➕ Nouvelle réservation</a>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Réf. Client</th>
                            <th>Hôtel</th>
                            <th>Date d'arrivée</th>
                            <th>Heure</th>
                            <th>Personnes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Reservation r : reservations) { %>
                        <tr>
                            <td><span class="badge badge-primary">#<%= r.getId() %></span></td>
                            <td><strong><%= r.getRefClient() %></strong></td>
                            <td><%= r.getHotelNom() %></td>
                            <td><%= r.getDateArrivee() %></td>
                            <td><%= r.getHeureArrivee() %></td>
                            <td><%= r.getNombrePersonnes() %> 👤</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <div class="empty-icon">📭</div>
                <p>Aucune réservation trouvée.</p>
                <a href="${pageContext.request.contextPath}/reservation/form" class="btn btn-primary">➕ Créer une réservation</a>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
