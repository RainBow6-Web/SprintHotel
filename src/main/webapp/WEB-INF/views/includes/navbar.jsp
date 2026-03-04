<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String uri = request.getRequestURI();
    String activePage = (String) request.getAttribute("activePage");
    if (activePage == null) activePage = "";
%>
<nav class="navbar">
    <a href="<%= ctx %>/accueil" class="navbar-brand">
        <span class="brand-icon">H</span>
        HotelApp
    </a>
    <ul class="navbar-nav" id="navbarMenu">
        <li><a href="<%= ctx %>/accueil" class="<%= "accueil".equals(activePage) ? "active" : "" %>"><span class="nav-icon">🏠</span> Accueil</a></li>
        <li><a href="<%= ctx %>/reservations" class="<%= "reservations".equals(activePage) ? "active" : "" %>"><span class="nav-icon">📋</span> Réservations</a></li>
        <li><a href="<%= ctx %>/reservation/form" class="<%= "reservation-form".equals(activePage) ? "active" : "" %>"><span class="nav-icon">➕</span> Nouvelle Réservation</a></li>
        <li><a href="<%= ctx %>/vehicules" class="<%= "vehicules".equals(activePage) ? "active" : "" %>"><span class="nav-icon">🚗</span> Véhicules</a></li>
        <li><a href="<%= ctx %>/vehicule/form" class="<%= "vehicule-form".equals(activePage) ? "active" : "" %>"><span class="nav-icon">🔧</span> Nouveau Véhicule</a></li>
        <li><a href="<%= ctx %>/tracabilite" class="<%= "tracabilite".equals(activePage) ? "active" : "" %>"><span class="nav-icon">🚐</span> Traçabilité</a></li>
    </ul>
    <button class="navbar-toggle" onclick="document.getElementById('navbarMenu').classList.toggle('open')">
        <span></span><span></span><span></span>
    </button>
</nav>
