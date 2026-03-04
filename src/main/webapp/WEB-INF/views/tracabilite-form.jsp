<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("activePage", "tracabilite"); %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Traçabilité Véhicules - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content" style="max-width: 720px;">
        <div class="page-header">
            <h1>Traçabilité des Véhicules</h1>
            <p>Sélectionnez une date pour consulter les déplacements</p>
        </div>

        <div class="card">
            <form action="${pageContext.request.contextPath}/tracabilite/resultat" method="POST">
                <div class="form-group">
                    <label for="date">Date *</label>
                    <input type="date" name="date" id="date" required>
                </div>

                <button type="submit" class="btn btn-primary btn-block btn-lg">📋 Soumettre</button>
            </form>
        </div>
    </div>
</body>
</html>
