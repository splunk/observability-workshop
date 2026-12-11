(function () {
  'use strict';

  function setCartCount(count) {
    var el = document.getElementById('cart-count');
    if (el) { el.textContent = count; }
  }

  function addToCart(productId) {
    var qty = parseInt(document.getElementById('qty').value, 10) || 1;
    var message = document.getElementById('cart-message');
    message.textContent = 'Adding...';
    return fetch('/api/cart/add', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ productId: productId, qty: qty })
    }).then(function (res) {
      return res.json().then(function (body) {
        if (!res.ok) { throw new Error(body.message || 'Could not add to cart'); }
        setCartCount(body.count);
        message.textContent = 'Added to cart';
        message.className = 'message added';
      });
    }).catch(function (err) {
      message.textContent = err.message;
      message.className = 'message error';
    });
  }

  function renderRecommendations(list, items) {
    // The Robot Vacuum page (203) uses a legacy widget API that no longer exists, which raises a
    // JavaScript error the browser agent reports.
    if (document.querySelector('main.product').dataset.productId === '203') {
      window.legacyWidgets.carousel(list, items);
      return;
    }
    items.forEach(function (p) {
      var li = document.createElement('li');
      var a = document.createElement('a');
      a.href = '/product?id=' + p.id;
      a.className = 'recommendation-link';
      a.textContent = p.name;
      li.appendChild(a);
      list.appendChild(li);
    });
  }

  function loadRecommendations(main) {
    var list = document.getElementById('recommendations');
    var url = '/api/recommendations?category=' + encodeURIComponent(main.dataset.category) +
      '&exclude=' + main.dataset.productId;
    fetch(url).then(function (res) { return res.json(); })
      .then(function (items) { renderRecommendations(list, items); });
  }

  document.addEventListener('DOMContentLoaded', function () {
    var main = document.querySelector('main.product');
    if (!main) { return; }
    document.getElementById('add-to-cart').addEventListener('click', function () {
      addToCart(parseInt(main.dataset.productId, 10));
    });
    loadRecommendations(main);
  });
})();
