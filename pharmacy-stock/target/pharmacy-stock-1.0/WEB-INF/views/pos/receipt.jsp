<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="Receipt — PharmacyStock"/>
  </jsp:include>
  <style>
    @media print {
      .no-print { display: none !important; }
      .card { border: none !important; box-shadow: none !important; }
    }
  </style>
</head>
<body>
<div class="no-print"><jsp:include page="../layout/navbar.jsp"/></div>

<div class="container py-4" style="max-width:520px">
  <div class="card shadow-sm">
    <div class="card-body">
      <div class="text-center mb-4">
        <h3><i class="bi bi-capsule"></i> PharmacyStock</h3>
        <p class="text-muted mb-0">Sale Receipt</p>
        <strong class="fs-5">#${sale.id}</strong>
        <div class="text-muted small">${sale.soldAt}</div>
        <div class="text-muted small">Cashier: ${sale.cashierName}</div>
      </div>

      <hr>

      <table class="table table-sm">
        <thead>
          <tr><th>Item</th><th class="text-center">Qty</th><th class="text-end">Unit</th><th class="text-end">Total</th></tr>
        </thead>
        <tbody>
          <c:forEach var="item" items="${sale.items}">
            <tr>
              <td>${item.medicineName}</td>
              <td class="text-center">${item.quantity}</td>
              <td class="text-end"><fmt:formatNumber value="${item.unitPrice}" minFractionDigits="2"/> MAD</td>
              <td class="text-end"><fmt:formatNumber value="${item.lineTotal}" minFractionDigits="2"/> MAD</td>
            </tr>
          </c:forEach>
        </tbody>
        <tfoot>
          <tr class="table-dark">
            <th colspan="3">TOTAL</th>
            <th class="text-end"><fmt:formatNumber value="${sale.totalAmount}" minFractionDigits="2"/> MAD</th>
          </tr>
        </tfoot>
      </table>

      <hr>
      <p class="text-center text-muted small mb-0">Thank you for your purchase!</p>
    </div>
  </div>

  <div class="d-flex gap-2 mt-3 no-print">
    <button onclick="window.print()" class="btn btn-outline-secondary flex-fill">
      <i class="bi bi-printer"></i> Print
    </button>
    <a href="${pageContext.request.contextPath}/pos" class="btn btn-primary flex-fill">
      <i class="bi bi-cart3"></i> New Sale
    </a>
    <a href="${pageContext.request.contextPath}/pos?action=history" class="btn btn-outline-primary flex-fill">
      <i class="bi bi-clock-history"></i> History
    </a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
