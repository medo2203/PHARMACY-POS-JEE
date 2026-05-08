<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Medicines — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Medicines</h3>
    <a href="${pageContext.request.contextPath}/medicines?action=new" class="btn btn-primary">
      <i class="bi bi-plus-circle"></i> Add Medicine
    </a>
  </div>
  <form class="mb-3 d-flex" method="get" action="${pageContext.request.contextPath}/medicines">
    <input class="form-control me-2" type="search" name="q" placeholder="Search by name, description, category..." value="${q}">
    <button class="btn btn-outline-secondary" type="submit"><i class="bi bi-search"></i></button>
    <c:if test="${not empty q}">
      <a class="btn btn-outline-danger ms-2" href="${pageContext.request.contextPath}/medicines">Clear</a>
    </c:if>
  </form>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr>
            <th>#</th><th>Name</th><th>Category</th><th>Supplier</th>
            <th>Price</th><th>Quantity</th><th>Expiry</th><th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="m" items="${medicines}" varStatus="s">
            <tr>
              <td>${s.count}</td>
              <td>${m.name}</td>
              <td>${m.categoryName}</td>
              <td>${m.supplierName}</td>
              <td>${m.price}</td>
              <td>
                <c:choose>
                  <c:when test="${m.quantity <= m.minStock}">
                    <span class="badge bg-danger">${m.quantity}</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-success">${m.quantity}</span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>${m.expiryDate}</td>
              <td>
                <a href="${pageContext.request.contextPath}/medicines?action=edit&id=${m.id}" class="btn btn-sm btn-warning">Edit</a>
                <a href="${pageContext.request.contextPath}/medicines?action=delete&id=${m.id}"
                   class="btn btn-sm btn-danger"
                   onclick="return confirm('Delete this medicine?')">Delete</a>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty medicines}">
            <tr><td colspan="8" class="text-center text-muted">No medicines found.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
