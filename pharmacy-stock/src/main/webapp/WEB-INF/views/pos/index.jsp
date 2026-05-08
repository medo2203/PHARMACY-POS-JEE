<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/header.jsp">
    <jsp:param name="title" value="POS — PharmacyStock"/>
  </jsp:include>
  <style>
    .medicine-card { cursor: pointer; transition: transform .15s, box-shadow .15s; }
    .medicine-card:hover { transform: translateY(-3px); box-shadow: 0 4px 14px rgba(0,0,0,.15); }
    .medicine-card.out-of-stock { opacity: .45; pointer-events: none; }
    #cart-panel { position: sticky; top: 72px; }
    .cart-item-row td { vertical-align: middle; }
    #cart-empty { display: none; }
  </style>
</head>
<body>
<jsp:include page="../layout/navbar.jsp"/>

<div class="container-fluid py-3">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h4><i class="bi bi-cart3"></i> Point of Sale</h4>
    <a href="${pageContext.request.contextPath}/pos?action=history" class="btn btn-outline-secondary btn-sm">
      <i class="bi bi-clock-history"></i> Sales History
    </a>
  </div>

  <c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
      <i class="bi bi-exclamation-triangle"></i> ${error}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="row g-3">
    <%-- LEFT: Medicine catalogue --%>
    <div class="col-lg-8">
      <div class="mb-3">
        <input type="text" id="searchInput" class="form-control form-control-lg"
               placeholder="&#128269; Search medicine...">
      </div>
      <div class="row g-2" id="medicineGrid">
        <c:forEach var="m" items="${medicines}">
          <div class="col-6 col-md-4 col-xl-3 medicine-item"
               data-name="${m.name}"
               data-id="${m.id}"
               data-name-val="${m.name}"
               data-price="${m.price}"
               data-stock="${m.quantity}">
            <div class="card medicine-card h-100 ${m.quantity == 0 ? 'out-of-stock border-secondary' : 'border-primary'}"
                 onclick="addToCart(this)">
              <div class="card-body p-2 text-center">
                <div class="fs-2 mb-1">
                  <c:choose>
                    <c:when test="${m.quantity == 0}">&#128683;</c:when>
                    <c:when test="${m.quantity <= m.minStock}">&#9888;&#65039;</c:when>
                    <c:otherwise>&#128138;</c:otherwise>
                  </c:choose>
                </div>
                <div class="fw-semibold small">${m.name}</div>
                <div class="text-primary fw-bold">${m.price} MAD</div>
                <div class="text-muted" style="font-size:.75rem">stock: ${m.quantity}</div>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>

    <%-- RIGHT: Cart panel --%>
    <div class="col-lg-4">
      <div id="cart-panel" class="card shadow-sm">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
          <span><i class="bi bi-receipt"></i> Cart</span>
          <button class="btn btn-sm btn-outline-light" onclick="clearCart()">Clear</button>
        </div>
        <div class="card-body p-0">
          <table class="table table-sm mb-0" id="cartTable">
            <thead class="table-light">
              <tr><th>Item</th><th>Qty</th><th>Total</th><th></th></tr>
            </thead>
            <tbody id="cartBody">
              <tr id="cart-empty"><td colspan="4" class="text-center text-muted py-4">Cart is empty</td></tr>
            </tbody>
          </table>
        </div>
        <div class="card-footer">
          <div class="d-flex justify-content-between fs-5 fw-bold mb-3">
            <span>Total</span>
            <span id="cartTotal">0.00 MAD</span>
          </div>
          <form id="checkoutForm" method="post" action="${pageContext.request.contextPath}/pos">
            <div id="hiddenFields"></div>
            <button type="button" class="btn btn-success w-100 btn-lg" onclick="submitSale()">
              <i class="bi bi-check-circle"></i> Process Sale
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // cart: { medicineId: { name, price, qty, stock } }
  const cart = {};

  function addToCart(el) {
    const p = el.closest('.medicine-item');
    const id = p.dataset.id;
    const name = p.dataset.nameVal;
    const price = parseFloat(p.dataset.price);
    const stock = parseInt(p.dataset.stock);
    if (cart[id]) {
      if (cart[id].qty >= stock) { alert('Max stock reached for ' + name); return; }
      cart[id].qty++;
    } else {
      cart[id] = { name, price, qty: 1, stock };
    }
    renderCart();
  }

  function changeQty(id, delta) {
    if (!cart[id]) return;
    cart[id].qty += delta;
    if (cart[id].qty <= 0) delete cart[id];
    else if (cart[id].qty > cart[id].stock) cart[id].qty = cart[id].stock;
    renderCart();
  }

  function clearCart() { Object.keys(cart).forEach(k => delete cart[k]); renderCart(); }

  function renderCart() {
    const tbody = document.getElementById('cartBody');
    const emptyRow = document.getElementById('cart-empty');
    tbody.innerHTML = '';
    let total = 0;
    const ids = Object.keys(cart);
    if (ids.length === 0) {
      tbody.appendChild(emptyRow);
      document.getElementById('cartTotal').textContent = '0.00 MAD';
      return;
    }
    ids.forEach(id => {
      const item = cart[id];
      const line = (item.price * item.qty).toFixed(2);
      total += parseFloat(line);
      const tr = document.createElement('tr');
      tr.className = 'cart-item-row';
      tr.innerHTML =
        '<td class="small">' + item.name + '</td>' +
        '<td style="width:110px">' +
          '<div class="input-group input-group-sm">' +
            '<button class="btn btn-outline-secondary" type="button" onclick="changeQty(' + id + ',-1)">&#8722;</button>' +
            '<input type="text" class="form-control text-center px-0" value="' + item.qty + '" readonly style="max-width:38px">' +
            '<button class="btn btn-outline-secondary" type="button" onclick="changeQty(' + id + ',1)">+</button>' +
          '</div>' +
        '</td>' +
        '<td class="small fw-semibold">' + line + '</td>' +
        '<td><button class="btn btn-sm btn-link text-danger p-0" onclick="changeQty(' + id + ',-999)">\u00D7</button></td>';
      tbody.appendChild(tr);
    });
    document.getElementById('cartTotal').textContent = total.toFixed(2) + ' MAD';
  }

  function submitSale() {
    const ids = Object.keys(cart);
    if (ids.length === 0) { alert('Cart is empty!'); return; }
    const form = document.getElementById('checkoutForm');
    const container = document.getElementById('hiddenFields');
    container.innerHTML = '';
    ids.forEach(id => {
      const mInput = document.createElement('input');
      mInput.type = 'hidden'; mInput.name = 'medicineId'; mInput.value = id;
      const qInput = document.createElement('input');
      qInput.type = 'hidden'; qInput.name = 'quantity'; qInput.value = cart[id].qty;
      container.appendChild(mInput);
      container.appendChild(qInput);
    });
    form.submit();
  }

  // Live search filter
  document.getElementById('searchInput').addEventListener('input', function () {
    const q = this.value.toLowerCase().trim();
    document.querySelectorAll('.medicine-item').forEach(el => {
      el.style.display = el.dataset.name.toLowerCase().includes(q) ? '' : 'none';
    });
  });
</script>
</body>
</html>
