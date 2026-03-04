<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h1>Tableau de bord</h1>
            <p>Bienvenue dans le système de gestion hôtelière</p>
        </div>

        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-label">Réservations</div>
                <div class="stat-value"><%= request.getAttribute("nbReservations") != null ? request.getAttribute("nbReservations") : "—" %></div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Véhicules</div>
                <div class="stat-value"><%= request.getAttribute("nbVehicules") != null ? request.getAttribute("nbVehicules") : "—" %></div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Hôtels</div>
                <div class="stat-value"><%= request.getAttribute("nbHotels") != null ? request.getAttribute("nbHotels") : "—" %></div>
            </div>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 24px;">
            <div class="card">
                <h2 style="font-size: 18px; margin-bottom: 12px;">📋 Réservations</h2>
                <p style="color: var(--text-secondary); font-size: 14px; margin-bottom: 20px;">Consulter et gérer les réservations clients</p>
                <a href="${pageContext.request.contextPath}/reservations" class="btn btn-primary">Voir les réservations</a>
            </div>

            <div class="card">
                <h2 style="font-size: 18px; margin-bottom: 12px;">🚗 Véhicules</h2>
                <p style="color: var(--text-secondary); font-size: 14px; margin-bottom: 20px;">Gérer la flotte de véhicules disponibles</p>
                <a href="${pageContext.request.contextPath}/vehicules" class="btn btn-primary">Voir les véhicules</a>
            </div>

            <div class="card">
                <h2 style="font-size: 18px; margin-bottom: 12px;">🚐 Traçabilité</h2>
                <p style="color: var(--text-secondary); font-size: 14px; margin-bottom: 20px;">Suivre les déplacements des véhicules</p>
                <a href="${pageContext.request.contextPath}/tracabilite" class="btn btn-primary">Traçabilité</a>
            </div>
        </div>
    </div>
</body>
</html>
