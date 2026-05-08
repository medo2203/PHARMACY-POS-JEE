<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Stock — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Stock Levels</h3>
    <a href="${pageContext.request.contextPath}/stock?action=history" class="btn btn-outline-primary">
      <i class="bi bi-clock-history"></i> Movement History
    </a>
  </div>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>#</th><th>Name</th><th>Category</th><th>Stock</th><th>Min Stock</th><th>Status</th><th>Actions</th></tr>
        </thead>
        <tbody>
          <c:forEach var="m" items="${medicines}" varStatus="s">
            <tr>
              <td>${s.count}</td>
              <td>${m.name}</td>
              <td>${m.categoryName}</td>
              <td>${m.quantity}</td>
              <td>${m.minStock}</td>
              <td>
                <c:choose>
                  <c:when test="${m.quantity <= m.minStock}">
                    <span class="badge bg-danger">LOW STOCK</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-success">OK</span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>
                <a href="${pageContext.request.contextPath}/stock?action=history&medicineId=${m.id}" class="btn btn-sm btn-secondary">History</a>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty medicines}">
            <tr><td colspan="7" class="text-center text-muted">No medicines found.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
