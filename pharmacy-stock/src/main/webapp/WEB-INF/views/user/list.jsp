<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Users — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3>Users</h3>
    <a href="${pageContext.request.contextPath}/users?action=new" class="btn btn-primary">
      <i class="bi bi-person-plus"></i> Add User
    </a>
  </div>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>#</th><th>Username</th><th>Role</th><th>Created</th><th>Actions</th></tr>
        </thead>
        <tbody>
          <c:forEach var="u" items="${users}" varStatus="s">
            <tr>
              <td>${s.count}</td>
              <td>${u.username}</td>
              <td>
                <c:choose>
                  <c:when test="${u.role == 'ADMIN'}"><span class="badge bg-purple" style="background:#6f42c1">ADMIN</span></c:when>
                  <c:otherwise><span class="badge bg-secondary">STAFF</span></c:otherwise>
                </c:choose>
              </td>
              <td>${u.createdAt}</td>
              <td>
                <button type="button" class="btn btn-sm btn-outline-primary"
                  data-bs-toggle="modal" data-bs-target="#pwdModal${u.id}">
                  Change Password
                </button>
                <c:if test="${u.id != sessionScope.loggedUser.id}">
                  <a href="${pageContext.request.contextPath}/users?action=delete&id=${u.id}"
                     class="btn btn-sm btn-danger"
                     onclick="return confirm('Delete this user?')">Delete</a>
                </c:if>
              </td>
            </tr>

            <%-- Change Password Modal --%>
            <div class="modal fade" id="pwdModal${u.id}" tabindex="-1">
              <div class="modal-dialog">
                <div class="modal-content">
                  <form method="post" action="${pageContext.request.contextPath}/users">
                    <input type="hidden" name="action" value="changePassword">
                    <input type="hidden" name="id" value="${u.id}">
                    <div class="modal-header">
                      <h5 class="modal-title">Change Password — ${u.username}</h5>
                      <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                      <div class="mb-3">
                        <label class="form-label">New Password *</label>
                        <input type="password" name="newPassword" class="form-control" required minlength="6">
                      </div>
                    </div>
                    <div class="modal-footer">
                      <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                      <button type="submit" class="btn btn-primary">Update</button>
                    </div>
                  </form>
                </div>
              </div>
            </div>
          </c:forEach>
          <c:if test="${empty users}">
            <tr><td colspan="5" class="text-center text-muted">No users found.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
