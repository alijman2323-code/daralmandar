var SUPABASE_URL = 'https://tmuuwafaedgnfsczhbpc.supabase.co'
var SUPABASE_ANON_KEY = 'sb_publishable_nJDrfiMZX11O1uq6rZcHxg_wnRS6H8A'

window.supabaseClient = window.supabase
  ? window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
  : null
