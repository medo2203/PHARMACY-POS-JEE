<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Login — PharmacyStock"/>
  </jsp:include>
</head>
<body class="bg-light">
<div class="d-flex justify-content-center align-items-center" style="min-height:100vh">
  <div class="card shadow" style="width:380px">
    <div class="card-body p-4">
      <h4 class="card-title text-center mb-4"><i class="bi bi-capsule text-primary"></i> PharmacyStock</h4>
      <c:if test="${not empty requestScope.error}">
        <div class="alert alert-danger">${requestScope.error}</div>
      </c:if>
      <form method="post" action="${pageContext.request.contextPath}/login">
        <div class="mb-3">
          <label class="form-label">Username</label>
          <input type="text" name="username" class="form-control" required autofocus>
        </div>
        <div class="mb-3">
          <label class="form-label">Password</label>
          <input type="password" name="password" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Sign In</button>
      </form>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
