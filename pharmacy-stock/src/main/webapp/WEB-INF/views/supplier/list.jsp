<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Suppliers — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Suppliers</h3>
    <a href="${pageContext.request.contextPath}/suppliers?action=new" class="btn btn-primary">
      <i class="bi bi-plus-circle"></i> Add Supplier
    </a>
  </div>
  <form class="mb-3 d-flex" method="get" action="${pageContext.request.contextPath}/suppliers">
    <input class="form-control me-2" type="search" name="q" placeholder="Search suppliers..." value="${q}">
    <button class="btn btn-outline-secondary" type="submit"><i class="bi bi-search"></i></button>
    <c:if test="${not empty q}">
      <a class="btn btn-outline-danger ms-2" href="${pageContext.request.contextPath}/suppliers">Clear</a>
    </c:if>
  </form>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>#</th><th>Name</th><th>Phone</th><th>Email</th><th>Address</th><th>Actions</th></tr>
        </thead>
        <tbody>
          <c:forEach var="s" items="${suppliers}" varStatus="st">
            <tr>
              <td>${st.count}</td>
              <td>${s.name}</td>
              <td>${s.phone}</td>
              <td>${s.email}</td>
              <td>${s.address}</td>
              <td>
                <a href="${pageContext.request.contextPath}/suppliers?action=edit&id=${s.id}" class="btn btn-sm btn-warning">Edit</a>
                <a href="${pageContext.request.contextPath}/suppliers?action=delete&id=${s.id}"
                   class="btn btn-sm btn-danger"
                   onclick="return confirm('Delete this supplier?')">Delete</a>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty suppliers}">
            <tr><td colspan="6" class="text-center text-muted">No suppliers found.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
