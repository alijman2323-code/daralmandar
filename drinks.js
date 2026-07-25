// drinks.js
(function() {
  var drinksGrid = document.getElementById('drinks-grid')
  var supabase = window.supabaseClient

  if (!supabase || !drinksGrid) return

  var nameToTrKey = {
    'Jus de Pomme': 'jus_pomme',
    "Jus d'Orange": 'jus_orange',
    'Jus de Banane': 'jus_banane',
    'Jus De Fruit De Saison': 'jus_saison',
    "Jus d'avocat": 'jus_avocat',
    'Fanta - Orange (33Cl) Canette': 'fanta_orange',
    'Fanta - Citron (33Cl) Canette': 'fanta_citron',
    "Pom's - Pomme (33Cl) Canette": 'poms',
    'Sprite - Classique (33Cl) Canette': 'sprite',
    'Coca Cola - Classique (33Cl) Canette': 'coca',
    'Hawaï - Tropical (33Cl) Canette': 'hawai',
    'Café Espresso': 'cafe_espresso',
    'Café Américaine': 'cafe_americaine',
    'Café au Lait': 'cafe_lait',
    'Thé à la Menthe': 'the_menthe',
    'Thé aux Herbes': 'the_herbes',
    'Thé Noir Lipton': 'the_lipton',
    'Verveine': 'verveine',
    'Cappuccino': 'cappuccino',
    'Chocolat Chaud': 'chocolat'
  }

  function esc(s) { var d = document.createElement('div'); d.textContent = s; return d.innerHTML; }

  function renderDrinks(items) {
    if (!items || items.length === 0) return
    drinksGrid.innerHTML = ''

    items.forEach(function(item) {
      var cat = (item.category || '').toLowerCase()
      var imgUrl = esc(item.image_url || 'https://placehold.co/400x250?text=No+Image')
      var price = parseFloat(item.price).toFixed(2)
      var trKey = nameToTrKey[item.name] || null
      var nameTrAttr = trKey ? ' data-tr="drink_' + trKey + '_name"' : ''
      var descTrAttr = trKey ? ' data-tr="drink_' + trKey + '_desc"' : ''

      var card = document.createElement('div')
      card.className = 'drink-card rounded-2xl overflow-hidden bg-white'
      card.setAttribute('data-drink-category', cat)
      card.innerHTML =
        '<div class="relative h-52">' +
          '<img src="' + imgUrl + '" alt="' + esc(item.name||'') + '" class="w-full h-full object-cover" loading="lazy" decoding="async" onerror="this.src=\'https://placehold.co/400x250?text=No+Image\'">' +
          '<div class="shimmer-line"></div>' +
        '</div>' +
        '<div class="p-5">' +
          '<h3 class="font-display text-lg font-bold text-navy"' + nameTrAttr + '>' + esc(item.name || '') + '</h3>' +
          '<div class="flex items-start justify-between gap-3 mt-2">' +
            '<p class="text-charcoal/70 text-sm mt-2"' + descTrAttr + '>' + esc(item.description || '') + '</p>' +
            '<span class="text-gold font-bold text-sm whitespace-nowrap">' + price + ' MAD</span>' +
          '</div>' +
        '</div>'

      var siblings = drinksGrid.querySelectorAll('.drink-card[data-drink-category="' + cat + '"]')
      if (siblings.length > 0) {
        drinksGrid.insertBefore(card, siblings[siblings.length - 1].nextSibling)
      } else {
        drinksGrid.appendChild(card)
      }
    })
  }

  supabase
    .from('menu_items')
    .select('*')
    .in('category', ['fraiches', 'chaudes'])
    .order('created_at', { ascending: true })
    .then(function(result) {
      if (result.error) throw result.error
      renderDrinks(result.data)
      if (typeof switchLang === 'function') switchLang(currentLang)
    })
    .catch(function(err) {
      console.error('Drinks load error:', err.message || err)
    })
})()
