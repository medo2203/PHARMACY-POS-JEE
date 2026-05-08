<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
      <i class="bi bi-capsule"></i> PharmacyStock
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/medicines"><i class="bi bi-bag-heart"></i> Medicines</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/suppliers"><i class="bi bi-truck"></i> Suppliers</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/stock"><i class="bi bi-boxes"></i> Stock</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/pos"><i class="bi bi-cart3"></i> POS</a>
        </li>
        <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/users"><i class="bi bi-people"></i> Users</a>
        </li>
        </c:if>
      </ul>
      <ul class="navbar-nav ms-auto align-items-center">
        <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
        <li class="nav-item me-3">
          <span class="navbar-text text-white-50"><i class="bi bi-circle-fill text-success"></i> ${applicationScope.activeUsers} online</span>
        </li>
        </c:if>
        <li class="nav-item me-2">
          <span class="navbar-text text-white"><i class="bi bi-person-circle"></i> ${sessionScope.loggedUser.username}</span>
        </li>
        <li class="nav-item">
          <a class="btn btn-outline-light btn-sm" href="${pageContext.request.contextPath}/login?action=logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
