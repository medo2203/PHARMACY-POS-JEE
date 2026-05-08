<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="${empty supplier ? 'Add Supplier' : 'Edit Supplier'} — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container py-4" style="max-width:600px">
  <h3 class="mb-4">${empty supplier ? 'Add Supplier' : 'Edit Supplier'}</h3>
  <div class="card">
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/suppliers">
        <input type="hidden" name="action" value="${empty supplier ? 'add' : 'update'}">
        <c:if test="${not empty supplier}">
          <input type="hidden" name="id" value="${supplier.id}">
        </c:if>
        <div class="mb-3">
          <label class="form-label">Name *</label>
          <input type="text" name="name" class="form-control" required value="${supplier.name}">
        </div>
        <div class="mb-3">
          <label class="form-label">Phone</label>
          <input type="text" name="phone" class="form-control" value="${supplier.phone}">
        </div>
        <div class="mb-3">
          <label class="form-label">Email</label>
          <input type="email" name="email" class="form-control" value="${supplier.email}">
        </div>
        <div class="mb-3">
          <label class="form-label">Address</label>
          <textarea name="address" class="form-control" rows="2">${supplier.address}</textarea>
        </div>
        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-primary">${empty supplier ? 'Add Supplier' : 'Update Supplier'}</button>
          <a href="${pageContext.request.contextPath}/suppliers" class="btn btn-secondary">Cancel</a>
        </div>
      </form>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
