<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="models.Vehicule" %>
<% request.setAttribute("activePage", "vehicule-form"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= request.getAttribute("vehicule") != null ? "Modifier" : "Nouveau" %> Véhicule - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content" style="max-width: 720px;">
        <div class="page-header">
            <h1><%= request.getAttribute("vehicule") != null ? "Modifier" : "Nouveau" %> Véhicule</h1>
            <p>Gérer les informations du véhicule</p>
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

        <%
            Vehicule vehicule = (Vehicule) request.getAttribute("vehicule");
            boolean isEdit = vehicule != null;
        %>

        <div class="card">
            <form action="${pageContext.request.contextPath}/vehicule/save" method="POST">
                <input type="hidden" name="id" value="<%= isEdit ? vehicule.getId() : 0 %>">

                <div class="form-group">
                    <label for="marque">Marque *</label>
                    <input type="text" name="marque" id="marque" placeholder="Toyota, Peugeot, etc." required
                           value="<%= isEdit ? vehicule.getMarque() : "" %>">
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="capacite">Capacité (personnes) *</label>
                        <input type="number" name="capacite" id="capacite" min="1" max="50" required
                               value="<%= isEdit ? vehicule.getCapacite() : "" %>">
                    </div>
                    <div class="form-group">
                        <label for="typeCarburant">Type de carburant *</label>
                        <select name="typeCarburant" id="typeCarburant" required>
                            <option value="">-- Sélectionnez --</option>
                            <option value="Essence" <%= isEdit && "Essence".equals(vehicule.getTypeCarburant()) ? "selected" : "" %>>Essence</option>
                            <option value="Diesel" <%= isEdit && "Diesel".equals(vehicule.getTypeCarburant()) ? "selected" : "" %>>Diesel</option>
                            <option value="Électrique" <%= isEdit && "Électrique".equals(vehicule.getTypeCarburant()) ? "selected" : "" %>>Électrique</option>
                            <option value="Hybride" <%= isEdit && "Hybride".equals(vehicule.getTypeCarburant()) ? "selected" : "" %>>Hybride</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="vitesseMoyenne">Vitesse moyenne (km/h) *</label>
                        <input type="number" name="vitesseMoyenne" id="vitesseMoyenne" min="1" max="200" step="0.1" required
                               value="<%= isEdit ? vehicule.getVitesseMoyenne() : "" %>">
                    </div>
                    <div class="form-group">
                        <label for="tempsAttente">Temps d'attente (min) *</label>
                        <input type="number" name="tempsAttente" id="tempsAttente" min="0" max="1440" required
                               value="<%= isEdit ? vehicule.getTempsAttente() : "" %>">
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-block btn-lg">💾 <%= isEdit ? "Modifier" : "Enregistrer" %> le véhicule</button>
            </form>
        </div>
    </div>
</body>
</html>
