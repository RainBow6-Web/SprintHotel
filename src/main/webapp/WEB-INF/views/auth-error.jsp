<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accès Refusé - HotelApp</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="error-page">
        <div class="error-box">
            <div class="error-box-header">
                <div class="error-icon">🔒</div>
                <h1><%= request.getAttribute("errorTitle") != null ? request.getAttribute("errorTitle") : "Accès Refusé" %></h1>
                <p style="font-size: 14px; opacity: 0.9; margin-top: 8px;"><%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "Authentification requise" %></p>
            </div>

            <div class="error-box-body">
                <div class="alert alert-danger" style="margin-bottom: 20px;">
                    <p><%= request.getAttribute("errorDetail") != null ? request.getAttribute("errorDetail") : "Vous devez fournir un token valide." %></p>
                </div>

                <% if (request.getAttribute("providedToken") != null && !((String)request.getAttribute("providedToken")).isEmpty()) { %>
                <div style="background: var(--dark-50); border: 1px solid var(--dark-200); border-radius: var(--radius); padding: 16px; margin-bottom: 20px;">
                    <label style="display: block; font-size: 12px; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 8px;">Token fourni</label>
                    <code style="display: block; background: var(--dark-900); color: var(--dark-300); padding: 12px; border-radius: 6px; font-size: 12px; word-break: break-all;"><%= request.getAttribute("providedToken") %></code>
                </div>
                <% } %>

                <div style="margin-bottom: 24px;">
                    <h3 style="font-size: 16px; margin-bottom: 12px;">Comment obtenir un token valide ?</h3>
                    <ol style="padding-left: 20px; color: var(--text-secondary); font-size: 14px; line-height: 2;">
                        <li>Accédez à <code style="background: var(--dark-100); padding: 2px 6px; border-radius: 4px; font-size: 12px;">/tokens/create</code> pour générer un nouveau token</li>
                        <li>Copiez le token retourné dans la réponse JSON</li>
                        <li>Ajoutez le token dans <code style="background: var(--dark-100); padding: 2px 6px; border-radius: 4px; font-size: 12px;">application.properties</code></li>
                    </ol>
                </div>

                <div class="actions" style="gap: 12px;">
                    <a href="${pageContext.request.contextPath}/tokens/create" class="btn btn-primary">Générer un Token</a>
                    <a href="${pageContext.request.contextPath}/accueil" class="btn btn-secondary">Retour à l'accueil</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
