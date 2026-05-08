<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Stock Movement — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <h3 class="mb-4">Stock Movement</h3>
  <c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
  </c:if>
  <div class="card mb-4" style="max-width:600px">
    <div class="card-header">Record Movement</div>
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/stock">
        <div class="mb-3">
          <label class="form-label">Medicine *</label>
          <select name="medicineId" class="form-select" required>
            <option value="">-- Select Medicine --</option>
            <c:forEach var="m" items="${medicines}">
              <option value="${m.id}" ${selectedMedicineId == m.id ? 'selected' : ''}>${m.name} (stock: ${m.quantity})</option>
            </c:forEach>
          </select>
        </div>
        <div class="mb-3">
          <label class="form-label">Type *</label>
          <div>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="action" id="typeIn" value="in" checked>
              <label class="form-check-label text-success" for="typeIn"><strong>IN</strong></label>
            </div>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="action" id="typeOut" value="out">
              <label class="form-check-label text-danger" for="typeOut"><strong>OUT</strong></label>
            </div>
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">Quantity *</label>
          <input type="number" min="1" name="quantity" class="form-control" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Note</label>
          <input type="text" name="note" class="form-control" placeholder="Optional note...">
        </div>
        <button type="submit" class="btn btn-primary">Record</button>
        <a href="${pageContext.request.contextPath}/stock" class="btn btn-secondary ms-2">Back to Stock</a>
      </form>
    </div>
  </div>

  <h5>Movement History</h5>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>Date</th><th>Medicine</th><th>Type</th><th>Qty</th><th>User</th><th>Note</th></tr>
        </thead>
        <tbody>
          <c:forEach var="mv" items="${movements}">
            <tr>
              <td>${mv.movedAt}</td>
              <td>${mv.medicineName}</td>
              <td>
                <c:choose>
                  <c:when test="${mv.type == 'IN'}"><span class="badge bg-success">IN</span></c:when>
                  <c:otherwise><span class="badge bg-danger">OUT</span></c:otherwise>
                </c:choose>
              </td>
              <td>${mv.quantity}</td>
              <td>${mv.username}</td>
              <td>${mv.note}</td>
            </tr>
          </c:forEach>
          <c:if test="${empty movements}">
            <tr><td colspan="6" class="text-center text-muted">No movements found.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
