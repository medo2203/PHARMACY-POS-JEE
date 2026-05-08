<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="${empty medicine ? 'Add Medicine' : 'Edit Medicine'} — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container py-4" style="max-width:700px">
  <h3 class="mb-4">${empty medicine ? 'Add Medicine' : 'Edit Medicine'}</h3>
  <div class="card">
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/medicines">
        <input type="hidden" name="action" value="${empty medicine ? 'add' : 'update'}">
        <c:if test="${not empty medicine}">
          <input type="hidden" name="id" value="${medicine.id}">
        </c:if>
        <div class="mb-3">
          <label class="form-label">Name *</label>
          <input type="text" name="name" class="form-control" required value="${medicine.name}">
        </div>
        <div class="mb-3">
          <label class="form-label">Description</label>
          <textarea name="description" class="form-control" rows="3">${medicine.description}</textarea>
        </div>
        <div class="row g-3 mb-3">
          <div class="col-md-4">
            <label class="form-label">Price *</label>
            <input type="number" step="0.01" min="0" name="price" class="form-control" required value="${medicine.price}">
          </div>
          <div class="col-md-4">
            <label class="form-label">Quantity *</label>
            <input type="number" min="0" name="quantity" class="form-control" required value="${medicine.quantity}">
          </div>
          <div class="col-md-4">
            <label class="form-label">Min Stock *</label>
            <input type="number" min="0" name="minStock" class="form-control" required value="${medicine.minStock}">
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">Expiry Date</label>
          <input type="date" name="expiryDate" class="form-control" value="${medicine.expiryDate}">
        </div>
        <div class="row g-3 mb-3">
          <div class="col-md-6">
            <label class="form-label">Category *</label>
            <select name="categoryId" class="form-select" required>
              <option value="">-- Select --</option>
              <c:forEach var="cat" items="${categories}">
                <option value="${cat.id}" ${medicine.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
              </c:forEach>
            </select>
          </div>
          <div class="col-md-6">
            <label class="form-label">Supplier *</label>
            <select name="supplierId" class="form-select" required>
              <option value="">-- Select --</option>
              <c:forEach var="sup" items="${suppliers}">
                <option value="${sup.id}" ${medicine.supplierId == sup.id ? 'selected' : ''}>${sup.name}</option>
              </c:forEach>
            </select>
          </div>
        </div>
        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-primary">${empty medicine ? 'Add Medicine' : 'Update Medicine'}</button>
          <a href="${pageContext.request.contextPath}/medicines" class="btn btn-secondary">Cancel</a>
        </div>
      </form>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
