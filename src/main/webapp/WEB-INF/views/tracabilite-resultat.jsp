<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="models.TrajetInfo" %>
<% request.setAttribute("activePage", "tracabilite"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Résultat Traçabilité - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .timeline-card {
            background: var(--bg-card);
            border-radius: var(--radius-xl);
            box-shadow: var(--shadow);
            border: 1px solid var(--dark-200);
            padding: 28px;
            margin-bottom: 20px;
            animation: fadeIn 0.5s ease-out;
        }
        .timeline-card:hover {
            box-shadow: var(--shadow-md);
        }
        .trajet-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 2px solid var(--dark-100);
        }
        .trajet-header-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .trajet-header-left h3 {
            font-size: 18px;
            font-weight: 700;
        }
        .trajet-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }
        .trajet-info-item {
            background: var(--dark-50);
            padding: 14px 16px;
            border-radius: var(--radius);
            border: 1px solid var(--dark-100);
        }
        .trajet-info-item .label {
            font-size: 11px;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.06em;
            font-weight: 600;
        }
        .trajet-info-item .value {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-primary);
            margin-top: 4px;
        }
        .trajet-info-item .value.highlight {
            color: var(--primary);
        }
        .timeline {
            display: flex;
            align-items: stretch;
            position: relative;
            padding: 20px 0;
        }
        .timeline-step {
            flex: 1;
            text-align: center;
            position: relative;
        }
        .timeline-step::before {
            content: '';
            position: absolute;
            top: 20px;
            left: 0;
            right: 0;
            height: 3px;
            background: var(--dark-200);
            z-index: 0;
        }
        .timeline-step:first-child::before {
            left: 50%;
        }
        .timeline-step:last-child::before {
            right: 50%;
        }
        .timeline-dot {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            position: relative;
            z-index: 1;
            margin-bottom: 8px;
        }
        .dot-depart { background: linear-gradient(135deg, var(--primary), var(--primary-dark)); color: #fff; }
        .dot-hotel { background: linear-gradient(135deg, var(--emerald), var(--emerald-dark)); color: #fff; }
        .dot-attente { background: linear-gradient(135deg, var(--accent), var(--accent-dark)); color: #fff; }
        .dot-retour { background: linear-gradient(135deg, #8b5cf6, #7c3aed); color: #fff; }
        .timeline-time {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-primary);
        }
        .timeline-label {
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 2px;
        }
        .timeline-dist {
            font-size: 11px;
            color: var(--text-secondary);
            margin-top: 4px;
            font-weight: 500;
        }
        .no-vehicule {
            color: var(--text-muted);
            font-style: italic;
            padding: 12px;
            background: var(--dark-50);
            border-radius: var(--radius);
        }
        .scenario-tabs {
            display: flex;
            gap: 0;
            margin-bottom: 0;
        }
        .scenario-tab {
            flex: 1;
            padding: 12px 20px;
            text-align: center;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            border: 2px solid var(--dark-200);
            border-bottom: none;
            background: var(--dark-50);
            color: var(--text-muted);
            border-radius: var(--radius) var(--radius) 0 0;
            transition: all 0.2s ease;
            user-select: none;
        }
        .scenario-tab.active {
            background: var(--bg-card);
            color: var(--primary);
            border-color: var(--primary);
            border-bottom: 2px solid var(--bg-card);
            margin-bottom: -2px;
            position: relative;
            z-index: 1;
        }
        .scenario-tab:hover:not(.active) {
            background: var(--dark-100);
            color: var(--text-secondary);
        }
        .scenario-content {
            display: none;
            border: 2px solid var(--primary);
            border-radius: 0 0 var(--radius-lg) var(--radius-lg);
            padding: 24px;
            background: var(--bg-card);
        }
        .scenario-content.active {
            display: block;
        }
        .scenario-badge-sans {
            background: rgba(16, 185, 129, 0.1);
            color: var(--emerald-dark);
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            margin-left: 8px;
        }
        .scenario-badge-avec {
            background: rgba(245, 158, 11, 0.1);
            color: var(--accent-dark);
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            margin-left: 8px;
        }
        @media (max-width: 768px) {
            .timeline {
                flex-direction: column;
                gap: 16px;
            }
            .timeline-step::before {
                display: none;
            }
            .timeline-step {
                display: flex;
                align-items: center;
                gap: 12px;
                text-align: left;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content">
        <div class="page-header">
            <h1>Traçabilité des Véhicules</h1>
            <p>Résultats pour la date du <strong>${date}</strong></p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger">
                ⚠️ <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <%
            List<TrajetInfo> trajets = (List<TrajetInfo>) request.getAttribute("trajets");
            if (trajets != null && !trajets.isEmpty()) {
        %>

        <div class="action-bar">
            <span class="badge badge-info" style="font-size: 14px; padding: 8px 16px;">
                📊 <%= trajets.size() %> réservation(s) trouvée(s) pour le ${date}
            </span>
            <a href="${pageContext.request.contextPath}/tracabilite" class="btn btn-secondary btn-sm">⬅ Nouvelle recherche</a>
        </div>

        <% for (TrajetInfo t : trajets) { %>
        <div class="timeline-card">
            <div class="trajet-header">
                <div class="trajet-header-left">
                    <span class="badge badge-primary" style="font-size: 14px; padding: 6px 14px;">#<%= t.getReservationId() %></span>
                    <h3>Client <%= t.getRefClient() %> → <%= t.getHotelNom() %></h3>
                </div>
                <span class="badge badge-info"><%= t.getNombrePersonnes() %> 👤</span>
            </div>

            <% if (t.getVehiculeMarque() != null) { %>
            <div class="trajet-info-grid">
                <div class="trajet-info-item">
                    <div class="label">Véhicule</div>
                    <div class="value"><%= t.getVehiculeMarque() %></div>
                </div>
                <div class="trajet-info-item">
                    <div class="label">Vitesse moyenne</div>
                    <div class="value"><%= t.getVitesseMoyenne() %> km/h</div>
                </div>
                <div class="trajet-info-item">
                    <div class="label">Distance aller</div>
                    <div class="value"><%= t.getDistanceAller() %> km</div>
                </div>
                <div class="trajet-info-item">
                    <div class="label">Distance aller-retour</div>
                    <div class="value highlight"><%= t.getDistanceAllerRetour() %> km</div>
                </div>
            </div>

            <!-- Onglets Sans / Avec attente -->
            <div class="scenario-tabs">
                <div class="scenario-tab active" onclick="switchTab(this, 'sans-<%= t.getReservationId() %>', 'avec-<%= t.getReservationId() %>')">
                    🚀 Sans temps d'attente <span class="scenario-badge-sans"><%= t.getDureeSansAttenteFormatee() %></span>
                </div>
                <div class="scenario-tab" onclick="switchTab(this, 'avec-<%= t.getReservationId() %>', 'sans-<%= t.getReservationId() %>')">
                    ⏳ Avec temps d'attente (<%= t.getTempsAttente() %> min) <span class="scenario-badge-avec"><%= t.getDureeFormatee() %></span>
                </div>
            </div>

            <!-- SANS ATTENTE -->
            <div id="sans-<%= t.getReservationId() %>" class="scenario-content active">
                <div class="trajet-info-grid" style="margin-bottom: 16px;">
                    <div class="trajet-info-item">
                        <div class="label">Durée totale (sans attente)</div>
                        <div class="value highlight"><%= t.getDureeSansAttenteFormatee() %></div>
                    </div>
                    <div class="trajet-info-item">
                        <div class="label">Retour Aéroport à</div>
                        <div class="value"><%= t.getHeureRetourAeroportSansAttente() %></div>
                    </div>
                </div>
                <div class="timeline">
                    <div class="timeline-step">
                        <div class="timeline-dot dot-depart">✈️</div><br>
                        <div class="timeline-time"><%= t.getHeureDepartAeroport() %></div>
                        <div class="timeline-label">Départ Aéroport</div>
                        <div class="timeline-dist"><%= t.getDistanceAller() %> km →</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-hotel">🏨</div><br>
                        <div class="timeline-time"><%= t.getHeureArriveeHotel() %></div>
                        <div class="timeline-label">Arrivée <%= t.getHotelNom() %></div>
                        <div class="timeline-dist">Dépose & repart</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-attente">🔄</div><br>
                        <div class="timeline-time"><%= t.getHeureDepartRetourSansAttente() %></div>
                        <div class="timeline-label">Retour immédiat</div>
                        <div class="timeline-dist">← <%= t.getDistanceAller() %> km</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-retour">✈️</div><br>
                        <div class="timeline-time"><%= t.getHeureRetourAeroportSansAttente() %></div>
                        <div class="timeline-label">Retour Aéroport</div>
                    </div>
                </div>
            </div>

            <!-- AVEC ATTENTE -->
            <div id="avec-<%= t.getReservationId() %>" class="scenario-content">
                <div class="trajet-info-grid" style="margin-bottom: 16px;">
                    <div class="trajet-info-item">
                        <div class="label">Durée totale (avec attente)</div>
                        <div class="value highlight"><%= t.getDureeFormatee() %></div>
                    </div>
                    <div class="trajet-info-item">
                        <div class="label">Temps d'attente à l'hôtel</div>
                        <div class="value"><%= t.getTempsAttente() %> min</div>
                    </div>
                    <div class="trajet-info-item">
                        <div class="label">Retour Aéroport à</div>
                        <div class="value"><%= t.getHeureRetourAeroport() %></div>
                    </div>
                </div>
                <div class="timeline">
                    <div class="timeline-step">
                        <div class="timeline-dot dot-depart">✈️</div><br>
                        <div class="timeline-time"><%= t.getHeureDepartAeroport() %></div>
                        <div class="timeline-label">Départ Aéroport</div>
                        <div class="timeline-dist"><%= t.getDistanceAller() %> km →</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-hotel">🏨</div><br>
                        <div class="timeline-time"><%= t.getHeureArriveeHotel() %></div>
                        <div class="timeline-label">Arrivée <%= t.getHotelNom() %></div>
                        <div class="timeline-dist">⏳ Attente <%= t.getTempsAttente() %> min</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-attente">🔄</div><br>
                        <div class="timeline-time"><%= t.getHeureDepartRetour() %></div>
                        <div class="timeline-label">Départ retour</div>
                        <div class="timeline-dist">← <%= t.getDistanceAller() %> km</div>
                    </div>
                    <div class="timeline-step">
                        <div class="timeline-dot dot-retour">✈️</div><br>
                        <div class="timeline-time"><%= t.getHeureRetourAeroport() %></div>
                        <div class="timeline-label">Retour Aéroport</div>
                    </div>
                </div>
            </div>
            <% } else { %>
            <div class="no-vehicule">
                ⚠️ Aucun véhicule assigné à cette réservation — Heure d'arrivée : <%= t.getHeureArrivee() %>
            </div>
            <% } %>
        </div>
        <% } %>

        <% } else { %>
        <div class="card">
            <div class="empty-state">
                <div class="empty-icon">📭</div>
                <p>Aucune réservation trouvée pour la date du <strong>${date}</strong>.</p>
                <a href="${pageContext.request.contextPath}/tracabilite" class="btn btn-primary">⬅ Essayer une autre date</a>
            </div>
        </div>
        <% } %>
    </div>

    <script>
    function switchTab(clickedTab, showId, hideId) {
        // Toggle tab styles
        var tabs = clickedTab.parentElement.querySelectorAll('.scenario-tab');
        tabs.forEach(function(tab) { tab.classList.remove('active'); });
        clickedTab.classList.add('active');
        // Toggle content
        document.getElementById(showId).classList.add('active');
        document.getElementById(hideId).classList.remove('active');
    }
    </script>
</body>
</html>
