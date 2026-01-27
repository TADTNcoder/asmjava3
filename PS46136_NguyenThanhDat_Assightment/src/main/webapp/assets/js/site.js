/* =====================================================================
   ABC News - site.js (ES5 compatible, no namespace)
   ===================================================================== */
'use strict';

/* Helpers */
function $(sel, root) { return (root || document).querySelector(sel); }
function $all(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
function on(el, ev, fn) { if (el) el.addEventListener(ev, fn); }

/* 0) Boot log */
document.addEventListener('DOMContentLoaded', function () {
  var page = (document.body && document.body.dataset) ? document.body.dataset.page : '';
  if (page) console.log('[ABC News] Page:', page, 'loaded');
});

/* 1) Header menu active */
document.addEventListener('DOMContentLoaded', function () {
  var current = document.body && document.body.dataset ? document.body.dataset.page : '';
  $all('.menu [data-page]').forEach(function (a) {
    if (a.dataset && a.dataset.page === current) {
      a.classList.add('active');
    }
  });
});

/* 2) Sidebar newsletter */
function subscribeNews() {
  var emailEl = $('#sidebarSubEmail');
  if (!emailEl) return;
  var val = (emailEl.value || '').trim();
  if (!val) {
    alert('Vui lòng nhập email hợp lệ!');
    return;
  }
  alert('Đã đăng ký nhận tin với email: ' + val + ' (mock)');
  emailEl.value = '';
}

/* 3) Auth/Login */
document.addEventListener('DOMContentLoaded', function () {
  if (!(document.body && document.body.dataset && document.body.dataset.page === 'login')) return;

  var form   = $('#loginForm');
  var userEl = $('#username');
  var pwd    = $('#password');
  var toggle = $('#togglePwd');
  var btn    = $('#btnSubmit');
  if (!form) return;

  on(toggle, 'click', function () {
    if (!pwd) return;
    var isPw = pwd.type === 'password';
    pwd.type = isPw ? 'text' : 'password';
    if (toggle) toggle.textContent = isPw ? '🙈' : '👁';
  });

  on(form, 'submit', function (e) {
    var u = userEl ? (userEl.value || '').trim() : '';
    var p = pwd ? (pwd.value || '').trim() : '';
    if (!u || !p) {
      e.preventDefault();
      alert('Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu.');
      return;
    }
    if (btn) { btn.disabled = true; btn.textContent = 'Đang đăng nhập...'; }
  });
});

/* 4) Modal utilities */
function showModal(id) {
  var m = document.getElementById(id);
  if (!m) return;
  m.style.display = 'block';
  // Close on backdrop
  m.addEventListener('click', function (e) {
    if (e.target === m) hideModal(id);
  });
  // Close on ESC
  document.addEventListener('keydown', function escHandler(ev) {
    if (ev.key === 'Escape' || ev.keyCode === 27) {
      hideModal(id);
      document.removeEventListener('keydown', escHandler);
    }
  });
}
function hideModal(id) {
  var m = document.getElementById(id);
  if (m) m.style.display = 'none';
}

/* 5) Admin/News */
function openNewsForm(id) {
  var t = $('#newsFormTitle');
  if (t) t.textContent = id ? ('Sửa bài #' + id) : 'Thêm bài';
  showModal('newsForm');
}
function closeNewsForm() { hideModal('newsForm'); }
function saveNews() { hideModal('newsForm'); alert('Lưu bài viết (mock)'); }
function deleteNews(id) { if (confirm('Xoá bài #' + id + '?')) alert('Đã xoá'); }

/* 6) Admin/Categories */
function openCategoryForm() { var t = $('#catFormTitle'); if (t) t.textContent = 'Thêm loại tin'; showModal('catForm'); }
function editCategory(id) { var t = $('#catFormTitle'); if (t) t.textContent = 'Sửa loại tin #' + id; showModal('catForm'); }
function closeCategoryForm() { hideModal('catForm'); }
function addCategory() { hideModal('catForm'); alert('Thêm/Sửa loại tin (mock)'); }
function deleteCategory(id) { if (confirm('Xoá loại tin #' + id + '?')) alert('Đã xoá'); }

/* 7) Admin/Users */
function openUserForm() { var t = $('#userFormTitle'); if (t) t.textContent = 'Thêm người dùng'; showModal('userForm'); }
function editUser(id) { var t = $('#userFormTitle'); if (t) t.textContent = 'Sửa người dùng #' + id; showModal('userForm'); }
function closeUserForm() { hideModal('userForm'); }
function saveUser() { hideModal('userForm'); alert('Đã lưu người dùng (mock)'); }
function lockUser(id) { if (confirm('Khoá user #' + id + '?')) alert('Đã khoá'); }

/* 8) Admin/Newsletter */
function openSubForm() { showModal('subForm'); }
function closeSubForm() { hideModal('subForm'); }
function saveSub() {
  var emailEl = $('#subEmail');
  var email = emailEl ? emailEl.value : '';
  hideModal('subForm');
  alert('Đã thêm subscriber: ' + email + ' (mock)');
}
function removeSub(email) { if (confirm('Xoá subscriber ' + email + '?')) alert('Đã huỷ: ' + email); }

/* 9) Dashboard card click */
document.addEventListener('DOMContentLoaded', function () {
  $all('.dash-card[data-action]').forEach(function (card) {
    on(card, 'click', function () {
      var href = card.getAttribute('data-action');
      if (href) window.location.href = href;
    });
  });
});
