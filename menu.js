// menu.js
(function() {
  var foodGrid = document.getElementById('food-grid')
  var loading  = document.getElementById('loading')
  var errorMsg = document.getElementById('error-msg')
  var supabase = window.supabaseClient

  if (!supabase || !foodGrid) {
    if (errorMsg) errorMsg.textContent = 'Supabase is not configured yet.'
    return
  }

  var nameToTrKey = {
    'Tajine De Kebab Merdour': 'tagine_kebab',
    'Tajine De Couscous Royal Marocaine': 'tagine_royal',
    'Tajine De Poulet Aux Citron': 'tagine_poulet_citron',
    'Tajine De Viande Hachée': 'tagine_vh',
    'Tajine De Viande Aux Légumes': 'tagine_viande_legumes',
    'Tajine De Poulet Au Légumes': 'tagine_poulet_legumes',
    'Tajine De Tfaya': 'tagine_tfaya',
    'Salade Almandar': 'salade_almandar',
    'Salade Riche': 'salade_riche',
    'Salade Marocaine': 'salade_morocaine',
    'Salade Variée': 'salade_variee',
    'Soupe Marocaine (Harira)': 'soupe_harira',
    'Pastilla Poulet': 'pastilla_chicken',
    'Pastilla Poisson': 'pastilla_poisson',
    'Omelette Nature': 'omlette_nature',
    'Omelette Fromage': 'omlette_fromage',
    'Omelette Au Riz': 'omlette_riz',
    'Omelette Viande Hachée': 'omlette_vh',
    'Tacos Dinde': 'tacos_dinde',
    'Tacos Viande Hachée': 'tacos_vh',
    'Tacos Cordon Bleu': 'tacos_cordon',
    'Tacos Poulet': 'tacos_poulet',
    'Tacos Nugget': 'tacos_nugette',
    'Tacos Mixte': 'tacos_mixte',
    'Poulet Roti 1/4': 'poulet_quart',
    'Poulet Roti 1/2': 'poulet_demi',
    'Poulet Roti Entier': 'poulet_entier',
    'Poulet Au Charbon 1/4': 'poulet_charbon_q',
    'Poulet Au Charbon 1/2': 'poulet_charbon_d',
    'Poulet Au Charbon Entier': 'poulet_charbon_e',
    'Burritos Mix': 'burritos_mix',
    'Burritos Fruit De Mer': 'burritos_fruitmer',
    'Hamburger Viande Hachée': 'burger_vh',
    'Chicken Burger': 'burger_chicken',
    'Camel Burger': 'camel_burger',
    'Lasagne Bolognaise + Soupe': 'lasagne_bolo',
    'Friture Calamar': 'poisson_calamar',
    'Tajine Pil Pil': 'poisson_pilpil',
    'Brochette de Viande Hachée': 'brochette_vh',
    'Brochettes Mixtes': 'brochette_mixte',
    'Brochette de Dinde': 'brochette_dinde',
    'Brochette de Viande': 'brochette_viande',
    'Shawarma Dinde': 'shawarma_dinde',
    'Shawarma Mixte': 'shawarma_mixte',
    'Shawarma Plat': 'shawarma_plat',
    'Panini Dinde': 'panini_dinde',
    'Panini Viande Hachée': 'panini_vh',
    'Panini Mixte': 'panini_mixte',
    'Panini Fruit De Mer': 'panini_fruitmer',
    'Pizza Margherita': 'pizza_margarita',
    'Pizza Thon': 'pizza_thon',
    'Pizza Fruit De Mer': 'pizza_fruitmer',
    'Pizza Bolognaise': 'pizza_bolognaise',
    'Pizza 4 Saisons': 'pizza_4saisons',
    'Pizza Poulet': 'pizza_poulet',
    'Tacos Végétarien': 'veg_tacos',
    'Panini Végétarien': 'veg_panini',
    'Burritos Végétarien': 'veg_burritos',
    'Omelette Végétarienne': 'veg_omlette',
    'Tajine Marocain Végétarien': 'veg_tagine_marocain',
    'Tajine Couscous Végétarien': 'veg_tagine_couscous',
    'Pizza Végétarienne': 'veg_pizza',
    'Pastilla Végétarienne': 'veg_pastilla'
  }

  function getBadgeColor(category) {
    var colors = {
      tagines:'#c9a84c', pastilla:'#e8a87c', salades:'#41b3a3', tacos:'#c38d9e',
      poulet:'#e27d60', burgers:'#85cdca', pizzas:'#d96459', brochettes:'#cf9a3b',
      shawarmas:'#659dbd', paninis:'#daadbc', burritos:'#bc986a', soupes:'#8fb996',
      omelettes:'#f6cd61', lasagnes:'#fe5f55', poissons:'#46b1c9', vegetarien:'#6aab73',
      boissons:'#3da4ab', fraiches:'#76c1a3', chaudes:'#a0785a'
    }
    return (category && colors[category.toLowerCase()]) || '#c9a84c'
  }

  function esc(s) { var d = document.createElement('div'); d.textContent = s; return d.innerHTML; }

  function renderMenuItems(items) {
    if (!items || items.length === 0) return
    foodGrid.innerHTML = ''
    items.forEach(function(item) {
      var card = document.createElement('div')
      card.className = 'food-card rounded-2xl overflow-hidden bg-white'
      card.setAttribute('data-category', item.category || 'all')
      var imgUrl = esc(item.image_url || 'https://placehold.co/400x250?text=No+Image')
      var price = parseFloat(item.price).toFixed(2)
      var cat = esc(item.category || 'Menu')
      var trKey = nameToTrKey[item.name] || null
      var nameTrAttr = trKey ? ' data-tr="card_' + trKey + '_name"' : ''
      var descTrAttr = trKey ? ' data-tr="card_' + trKey + '_desc"' : ''
      card.innerHTML =
        '<div class="relative h-52">' +
          '<img src="' + imgUrl + '" alt="' + esc(item.name||'') + '" class="w-full h-full object-cover" loading="lazy" decoding="async" onerror="this.src=\'https://placehold.co/400x250?text=No+Image\'">' +
          '<div class="shimmer-line"></div>' +
          '<span style="position:absolute;top:12px;left:12px;z-index:2;padding:4px 14px;border-radius:20px;font-size:11px;font-weight:700;color:#fff;text-transform:capitalize;background:' + getBadgeColor(item.category) + ';box-shadow:0 2px 8px rgba(0,0,0,.2);" data-tr="card_category_' + (item.category || '') + '">' + cat + '</span>' +
        '</div>' +
        '<div class="p-5">' +
          '<span class="text-[11px] font-semibold text-gold uppercase tracking-wider">' + cat + '</span>' +
          '<h3 class="font-display text-lg font-bold text-navy mt-1"' + nameTrAttr + '>' + esc(item.name || '') + '</h3>' +
          '<div class="flex items-start justify-between gap-3 mt-2">' +
            '<p class="text-charcoal/70 text-sm flex-1"' + descTrAttr + '>' + esc(item.description || '') + '</p>' +
            '<span class="text-gold font-bold text-sm whitespace-nowrap">' + price + ' MAD</span>' +
          '</div>' +
        '</div>'
      var catKey = (item.category || '').toLowerCase()
      var siblings = foodGrid.querySelectorAll('.food-card[data-category="' + catKey + '"]')
      if (siblings.length > 0) {
        foodGrid.insertBefore(card, siblings[siblings.length - 1].nextSibling)
      } else {
        foodGrid.appendChild(card)
      }
    })
  }

  function fetchMenuItems() {
    if (loading) loading.style.display = 'flex'
    if (errorMsg) errorMsg.style.display = 'none'

    supabase
      .from('menu_items')
      .select('*')
      .not('category', 'in', '("fraiches","chaudes")')
      .order('created_at', { ascending: true })
      .then(function(result) {
        if (result.error) throw result.error
        renderMenuItems(result.data)
        if (typeof switchLang === 'function') switchLang(currentLang)
      })
      .catch(function(err) {
        console.error('Supabase error:', err.message || err)
        if (errorMsg) errorMsg.style.display = 'block'
      })
      .finally(function() {
        if (loading) loading.style.display = 'none'
      })
  }

  fetchMenuItems()
})()
