<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Add User — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container py-4" style="max-width:500px">
  <h3 class="mb-4">Add User</h3>
  <div class="card">
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/users">
        <input type="hidden" name="action" value="add">
        <div class="mb-3">
          <label class="form-label">Username *</label>
          <input type="text" name="username" class="form-control" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Password *</label>
          <input type="password" name="password" class="form-control" required minlength="6">
        </div>
        <div class="mb-3">
          <label class="form-label">Role *</label>
          <select name="role" class="form-select" required>
            <option value="STAFF">STAFF</option>
            <option value="ADMIN">ADMIN</option>
          </select>
        </div>
        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-primary">Create User</button>
          <a href="${pageContext.request.contextPath}/users" class="btn btn-secondary">Cancel</a>
        </div>
      </form>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
