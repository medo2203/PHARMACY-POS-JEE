<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Dashboard — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <h3 class="mb-4">Dashboard</h3>
  <div class="row g-3 mb-4">
    <div class="col-md-3">
      <div class="card text-white bg-primary">
        <div class="card-body">
          <div class="d-flex justify-content-between">
            <div>
              <h6 class="card-title">Total Medicines</h6>
              <h2>${totalMedicines}</h2>
            </div>
            <i class="bi bi-bag-heart fs-1 opacity-50"></i>
          </div>
        </div>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card text-white bg-success">
        <div class="card-body">
          <div class="d-flex justify-content-between">
            <div>
              <h6 class="card-title">Total Suppliers</h6>
              <h2>${totalSuppliers}</h2>
            </div>
            <i class="bi bi-truck fs-1 opacity-50"></i>
          </div>
        </div>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card text-white bg-danger">
        <div class="card-body">
          <div class="d-flex justify-content-between">
            <div>
              <h6 class="card-title">Low Stock Alerts</h6>
              <h2>${lowStockList.size()}</h2>
            </div>
            <i class="bi bi-exclamation-triangle fs-1 opacity-50"></i>
          </div>
        </div>
      </div>
    </div>
    <c:if test="${sessionScope.loggedUser.role == 'ADMIN'}">
    <div class="col-md-3">
      <div class="card text-white bg-info">
        <div class="card-body">
          <div class="d-flex justify-content-between">
            <div>
              <h6 class="card-title">Active Users</h6>
              <h2>${applicationScope.activeUsers}</h2>
            </div>
            <i class="bi bi-people fs-1 opacity-50"></i>
          </div>
        </div>
      </div>
    </div>
    </c:if>
  </div>

  <div class="row g-3">
    <div class="col-md-6">
      <div class="card">
        <div class="card-header bg-danger text-white"><i class="bi bi-exclamation-circle"></i> Low Stock Medicines</div>
        <div class="card-body p-0">
          <table class="table table-sm mb-0">
            <thead><tr><th>Name</th><th>Quantity</th><th>Min Stock</th></tr></thead>
            <tbody>
              <c:forEach var="m" items="${lowStockList}">
                <tr class="table-danger">
                  <td>${m.name}</td>
                  <td>${m.quantity}</td>
                  <td>${m.minStock}</td>
                </tr>
              </c:forEach>
              <c:if test="${empty lowStockList}">
                <tr><td colspan="3" class="text-center text-muted">No low stock items</td></tr>
              </c:if>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    <div class="col-md-6">
      <div class="card">
        <div class="card-header bg-warning"><i class="bi bi-calendar-x"></i> Expiring Soon (30 days)</div>
        <div class="card-body p-0">
          <table class="table table-sm mb-0">
            <thead><tr><th>Name</th><th>Expiry Date</th><th>Days Left</th></tr></thead>
            <tbody>
              <c:forEach var="m" items="${expiringList}">
                <%@ page import="java.time.LocalDate, java.time.temporal.ChronoUnit" %>
                <%
                    ma.pharmacy.model.Medicine med = (ma.pharmacy.model.Medicine) pageContext.getAttribute("m");
                    long daysLeft = med.getExpiryDate() != null
                        ? ChronoUnit.DAYS.between(LocalDate.now(), med.getExpiryDate()) : 999;
                    String rowClass = daysLeft < 7 ? "table-danger" : "table-warning";
                    pageContext.setAttribute("daysLeft", daysLeft);
                    pageContext.setAttribute("rowClass", rowClass);
                %>
                <tr class="${rowClass}">
                  <td>${m.name}</td>
                  <td>${m.expiryDate}</td>
                  <td>${daysLeft}</td>
                </tr>
              </c:forEach>
              <c:if test="${empty expiringList}">
                <tr><td colspan="3" class="text-center text-muted">No expiring medicines</td></tr>
              </c:if>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
