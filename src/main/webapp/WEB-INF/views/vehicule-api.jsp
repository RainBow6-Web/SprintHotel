<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Véhicules API - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="main-content" style="max-width: 900px;">
        <div class="page-header">
            <h1>Véhicules (API protégée)</h1>
            <p>Interroger l'API REST des véhicules avec un token d'authentification</p>
        </div>

        <div class="card">
            <div class="filter-bar" style="margin-bottom: 24px;">
                <label for="token">Token :</label>
                <input type="text" id="token" style="flex: 1;" placeholder="Entrez votre token API...">
                <button class="btn btn-primary" onclick="loadVehicules()">Charger</button>
            </div>
            <div id="message" class="alert alert-danger" style="display: none;"></div>
            <div class="table-wrapper">
                <table id="vehiculeTable" style="display:none;">
                    <thead>
                        <tr>
                            <th>Marque</th>
                            <th>Capacité</th>
                            <th>Type carburant</th>
                            <th>Vitesse moyenne</th>
                            <th>Temps attente</th>
                        </tr>
                    </thead>
                    <tbody></tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        function loadVehicules() {
            var msgEl = document.getElementById('message');
            msgEl.style.display = 'none';
            msgEl.textContent = '';
            var token = document.getElementById('token').value;
            fetch('<%= request.getContextPath() %>/api/vehicules?token=' + encodeURIComponent(token))
                .then(function(resp) { return resp.json(); })
                .then(function(data) {
                    if (!data.success) {
                        document.getElementById('vehiculeTable').style.display = 'none';
                        msgEl.textContent = data.message || 'Erreur';
                        msgEl.style.display = 'flex';
                    } else {
                        msgEl.style.display = 'none';
                        var tbody = document.querySelector('#vehiculeTable tbody');
                        tbody.innerHTML = '';
                        data.vehicules.forEach(function(v) {
                            var row = '<tr>' +
                                '<td><strong>' + v.marque + '</strong></td>' +
                                '<td>' + v.capacite + ' 👤</td>' +
                                '<td>' + v.typeCarburant + '</td>' +
                                '<td>' + v.vitesseMoyenne + ' km/h</td>' +
                                '<td>' + v.tempsAttente + ' min</td>' +
                                '</tr>';
                            tbody.innerHTML += row;
                        });
                        document.getElementById('vehiculeTable').style.display = '';
                    }
                })
                .catch(function(err) {
                    msgEl.textContent = 'Erreur de communication';
                    msgEl.style.display = 'flex';
                });
        }
    </script>
</body>
</html>
