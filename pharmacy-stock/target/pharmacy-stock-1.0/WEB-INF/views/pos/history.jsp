<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Sales History — PharmacyStock"/>
  </jsp:include>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>
<div class="container-fluid py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h4><i class="bi bi-clock-history"></i> Sales History</h4>
    <a href="${pageContext.request.contextPath}/pos" class="btn btn-primary btn-sm">
      <i class="bi bi-cart3"></i> New Sale
    </a>
  </div>
  <div class="card">
    <div class="card-body p-0">
      <table class="table table-hover mb-0">
        <thead class="table-dark">
          <tr><th>#</th><th>Date</th><th>Cashier</th><th class="text-end">Total</th><th></th></tr>
        </thead>
        <tbody>
          <c:forEach var="s" items="${sales}">
            <tr>
              <td>${s.id}</td>
              <td>${s.soldAt}</td>
              <td>${s.cashierName}</td>
              <td class="text-end fw-semibold"><fmt:formatNumber value="${s.totalAmount}" minFractionDigits="2"/> MAD</td>
              <td>
                <a href="${pageContext.request.contextPath}/pos?action=receipt&saleId=${s.id}"
                   class="btn btn-sm btn-outline-primary">
                  <i class="bi bi-receipt"></i> Receipt
                </a>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty sales}">
            <tr><td colspan="5" class="text-center text-muted py-4">No sales recorded yet.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
