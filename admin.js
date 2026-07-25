(function () {
  var db = window._db;
  if (!db) { console.error('Supabase client not found.'); return; }

  /* ── DOM ──────────────────────────────────────────── */
  var loginSection  = document.getElementById('login-section');
  var dashboard     = document.getElementById('admin-dashboard');
  var loginForm     = document.getElementById('login-form');
  var emailInput    = document.getElementById('email');
  var passwordInput = document.getElementById('password');
  var errorMsg      = document.getElementById('error-message');
  var logoutBtn     = document.getElementById('logout-btn');

  var menuForm      = document.getElementById('menu-form');
  var formTitle     = document.getElementById('form-title');
  var formSubmitBtn = document.getElementById('form-submit-btn');
  var cancelEditBtn = document.getElementById('cancel-edit-btn');
  var tableBody     = document.getElementById('menu-table-body');
  var toastEl       = document.getElementById('toast');

  var fName       = document.getElementById('f-name');
  var fPrice      = document.getElementById('f-price');
  var fCategory   = document.getElementById('f-category');
  var fDesc       = document.getElementById('f-desc');
  var fAvailable  = document.getElementById('f-available');
  var fImage      = document.getElementById('f-image');
  var fPreview    = document.getElementById('f-preview');

  var editingId    = null;
  var editingPath  = null;

  /* ── TOAST ─────────────────────────────────────────── */
  function toast(msg, type) {
    toastEl.textContent = msg;
    toastEl.className = 'toast show toast-' + (type || 'ok');
    setTimeout(function () { toastEl.className = 'toast'; }, 3500);
  }

  /* ── LOGIN ─────────────────────────────────────────── */
  loginForm.addEventListener('submit', async function (e) {
    e.preventDefault();
    errorMsg.textContent = '';

    var { data, error } = await db.auth.signInWithPassword({
      email: emailInput.value,
      password: passwordInput.value
    });

    if (error) { errorMsg.textContent = error.message; return; }

    loginSection.classList.add('hidden');
    dashboard.classList.remove('hidden');
    loadMenuItems();
  });

  /* ── LOGOUT ────────────────────────────────────────── */
  logoutBtn.addEventListener('click', async function () {
    await db.auth.signOut();
    dashboard.classList.add('hidden');
    loginSection.classList.remove('hidden');
    loginForm.reset();
    resetForm();
  });

  /* ── IMAGE PREVIEW ─────────────────────────────────── */
  fImage.addEventListener('change', function () {
    if (fImage.files[0]) {
      fPreview.src = URL.createObjectURL(fImage.files[0]);
      fPreview.classList.remove('hidden');
    } else {
      fPreview.classList.add('hidden');
    }
  });

  /* ── UPLOAD IMAGE ──────────────────────────────────── */
  async function uploadImage(file) {
    var path = 'menu/' + Date.now() + '_' + file.name;
    var { error: upErr } = await db.storage.from('menu-images').upload(path, file);
    if (upErr) throw upErr;

    var { data } = db.storage.from('menu-images').getPublicUrl(path);
    return { url: data.publicUrl, path: path };
  }

  /* ── RESET FORM ────────────────────────────────────── */
  function resetForm() {
    menuForm.reset();
    fPreview.classList.add('hidden');
    fAvailable.checked = true;
    editingId = null;
    editingPath = null;
    formTitle.textContent = 'Ajouter un plat';
    formSubmitBtn.textContent = 'Ajouter un plat';
    cancelEditBtn.classList.add('hidden');
  }

  /* ── CANCEL EDIT ───────────────────────────────────── */
  cancelEditBtn.addEventListener('click', resetForm);

  /* ── ADD / UPDATE ──────────────────────────────────── */
  menuForm.addEventListener('submit', async function (e) {
    e.preventDefault();

    var name = fName.value.trim();
    var price = parseFloat(fPrice.value);
    var category = fCategory.value;
    var description = fDesc.value.trim();
    var available = fAvailable.checked;
    var file = fImage.files[0];

    if (!name || isNaN(price) || !category) {
      toast('Veuillez remplir le nom, le prix et la catégorie.', 'err');
      return;
    }

    var image_url = '';
    var image_path = '';

    try {
      /* Upload image if a new file is selected */
      if (file) {
        var uploaded = await uploadImage(file);
        image_url = uploaded.url;
        image_path = uploaded.path;
      }

      if (editingId) {
        /* UPDATE existing item */
        var updateData = {
          name: name,
          description: description,
          price: price,
          category: category,
          available: available
        };
        if (file) {
          /* Remove old image if replacing */
          if (editingPath) {
            await db.storage.from('menu-images').remove([editingPath]).catch(function () {});
          }
          updateData.image_url = image_url;
          updateData.image_path = image_path;
        }

        var { error } = await db.from('menu_items').update(updateData).eq('id', editingId);
        if (error) throw error;
        toast('Article mis à jour avec succès !');
      } else {
        /* INSERT new item */
        var { error } = await db.from('menu_items').insert({
          name: name,
          description: description,
          price: price,
          category: category,
          available: available,
          image_url: image_url,
          image_path: image_path
        });
        if (error) throw error;
        toast('Article ajouté avec succès !');
      }

      resetForm();
      loadMenuItems();
    } catch (err) {
      toast(err.message || 'Une erreur s\'est produite.', 'err');
    }
  });

  /* ── LOAD ITEMS ────────────────────────────────────── */
  async function loadMenuItems() {
    tableBody.innerHTML = '<tr><td colspan="7" class="empty-msg">Chargement...</td></tr>';

    var { data, error } = await db
      .from('menu_items')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) {
      tableBody.innerHTML = '<tr><td colspan="7" class="empty-msg">Erreur : ' + esc(error.message) + '</td></tr>';
      return;
    }

    if (!data || data.length === 0) {
      tableBody.innerHTML = '<tr><td colspan="7" class="empty-msg">Aucun article trouvé.</td></tr>';
      return;
    }

    var html = '';
    for (var i = 0; i < data.length; i++) {
      var item = data[i];
      var img = item.image_url || 'https://placehold.co/96x96?text=No+Image';
      var desc = (item.description || '').length > 40
        ? item.description.substring(0, 40) + '...'
        : (item.description || '-');
      var avail = item.available === false
        ? '<span class="t-avail no">Non</span>'
        : '<span class="t-avail yes">Oui</span>';

      html += '<tr>'
        + '<td><img src="' + esc(img) + '" class="t-img" onerror="this.src=\'https://placehold.co/96x96?text=No+Image\'"></td>'
        + '<td class="t-name">' + esc(item.name) + '</td>'
        + '<td><span class="t-cat">' + esc(item.category || '') + '</span></td>'
        + '<td class="t-price">' + parseFloat(item.price).toFixed(2) + ' MAD</td>'
        + '<td class="t-desc hide-mob">' + esc(desc) + '</td>'
        + '<td class="hide-mob">' + avail + '</td>'
        + '<td>'
        +   '<button class="btn-edit" data-id="' + item.id + '">Modifier</button>'
        +   '<button class="btn-del" data-id="' + item.id + '" data-path="' + esc(item.image_path || '') + '" data-name="' + esc(item.name) + '">Supprimer</button>'
        + '</td>'
        + '</tr>';
    }
    tableBody.innerHTML = html;
  }

  /* ── EDIT ITEM ─────────────────────────────────────── */
  tableBody.addEventListener('click', function (e) {
    var btn = e.target.closest('.btn-edit');
    if (!btn) return;

    var id = btn.dataset.id;
    var row = btn.closest('tr');
    var cells = row.querySelectorAll('td');

    /* Find the item from the most recent fetch */
    db.from('menu_items').select('*').eq('id', id).single()
      .then(function (res) {
        if (res.error || !res.data) { toast('Impossible de charger l\'article.', 'err'); return; }
        var item = res.data;

        fName.value = item.name || '';
        fPrice.value = item.price || '';
        fCategory.value = item.category || '';
        fDesc.value = item.description || '';
        fAvailable.checked = item.available !== false;

        if (item.image_url) {
          fPreview.src = item.image_url;
          fPreview.classList.remove('hidden');
        } else {
          fPreview.classList.add('hidden');
        }

        editingId = item.id;
        editingPath = item.image_path || null;

        formTitle.textContent = 'Modifier le plat';
        formSubmitBtn.textContent = 'Enregistrer';
        cancelEditBtn.classList.remove('hidden');
        window.scrollTo({ top: 0, behavior: 'smooth' });
      });
  });

  /* ── DELETE ITEM ───────────────────────────────────── */
  tableBody.addEventListener('click', async function (e) {
    var btn = e.target.closest('.btn-del');
    if (!btn) return;

    if (!confirm('Supprimer "' + btn.dataset.name + '" ?')) return;

    var id = btn.dataset.id;
    var path = btn.dataset.path;

    try {
      /* Remove image from storage */
      if (path) {
        await db.storage.from('menu-images').remove([path]).catch(function () {});
      }

      var { error } = await db.from('menu_items').delete().eq('id', id);
      if (error) throw error;

      toast('Article supprimé.');
      loadMenuItems();
    } catch (err) {
      toast(err.message || 'Échec de la suppression.', 'err');
    }
  });

  /* ── HELPERS ───────────────────────────────────────── */
  function esc(str) {
    var d = document.createElement('div');
    d.textContent = str;
    return d.innerHTML;
  }
})();
