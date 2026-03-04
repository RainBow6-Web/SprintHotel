<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="models.Vehicule" %>
<% request.setAttribute("activePage", "vehicules"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Véhicules - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h1>Liste des Véhicules</h1>
            <p>Gérer la flotte de véhicules disponibles</p>
        </div>

        <!-- Messages -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger">
                ⚠️ <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success">
                ✅ <%= request.getAttribute("success") %>
            </div>
        <% } %>

        <!-- Tableau -->
        <div class="card">
            <%
                List<Vehicule> vehicules = (List<Vehicule>) request.getAttribute("vehicules");
                if (vehicules != null && !vehicules.isEmpty()) {
            %>
            <div class="action-bar">
                <span class="badge badge-info" style="font-size: 14px; padding: 8px 16px;">📊 Total : <%= vehicules.size() %> véhicule(s)</span>
                <a href="<%= request.getContextPath() %>/vehicule/form" class="btn btn-success btn-sm">➕ Nouveau véhicule</a>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Marque</th>
                            <th>Capacité</th>
                            <th>Carburant</th>
                            <th>Vitesse Moy.</th>
                            <th>Temps Attente</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Vehicule v : vehicules) { %>
                        <tr>
                            <td><span class="badge badge-primary">#<%= v.getId() %></span></td>
                            <td><strong><%= v.getMarque() %></strong></td>
                            <td><%= v.getCapacite() %> 👤</td>
                            <td><%= v.getTypeCarburant() %></td>
                            <td><%= v.getVitesseMoyenne() %> km/h</td>
                            <td><%= v.getTempsAttente() %> min</td>
                            <td class="actions">
                                <a href="<%= request.getContextPath() %>/vehicule/edit?id=<%= v.getId() %>" class="btn btn-primary btn-sm">✏️ Modifier</a>
                                <a href="<%= request.getContextPath() %>/vehicule/delete?id=<%= v.getId() %>"
                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce véhicule ?')"
                                   class="btn btn-danger btn-sm">🗑️ Supprimer</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <div class="empty-icon">🚗</div>
                <p>Aucun véhicule trouvé.</p>
                <a href="<%= request.getContextPath() %>/vehicule/form" class="btn btn-primary">➕ Créer un véhicule</a>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
