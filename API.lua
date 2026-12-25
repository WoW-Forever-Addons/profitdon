local _, ns = ...
---------------------------------------------------------------------------
-- (Daniel 23.12.2026: "eine zweite Liste, die dann neben Questdons Liste aufgeht ... mit einem Shift-Links-Klick, wenn das
-- AH geöffnet ist, oder Profitdon, das Teil dann direkt suche") what other Don addons may ask of Profitdon. Questdon's
-- recipe list (Questdon/RecipeList.lua) is the only user. Every function is checked by the caller before it is called.
--   ProfitdonAPI.version            1
--   ProfitdonAPI.IsOpen()           Profitdon's window or the auction house is open
--   ProfitdonAPI.SearchItem(id)     the item (or a name) on the page Kaufen; the exact item is picked once the results are
--                                   there. AH shut: the page with the text and the last known price. false: no name yet
--   ProfitdonAPI.TrackRuns(spell)   how many crafts of a tracked recipe the shopping list counts with (1 without an own count)
--   ProfitdonAPI.OnTrackRuns(fn)    fn(spell) whenever that count changes
---------------------------------------------------------------------------
local API = { version = 1 }
ProfitdonAPI = API
local A = ns.AHBrowse
local listeners = {}

local function AHOpen() return ns.ScanState ~= nil and ns.ScanState.open and true or false end
function API.IsOpen()
  return AHOpen() or (ns.WindowTab and ns.WindowTab() ~= nil) or false
end

local function Age(sec)
  sec = math.max(0, tonumber(sec) or 0)
  if sec < 3600 then return ("%d min"):format(math.floor(sec / 60)) end
  if sec < 86400 then return ("%d h"):format(math.floor(sec / 3600)) end
  return ("%d T"):format(math.floor(sec / 86400))
end
local function LastPrice(id)
  local lo, _, _, _, age = ns.Prices.AH(id)
  lo = lo and (ns.Prices.Low(id) or lo)
  if not lo then return "Auktionshaus zu, kein Preis bekannt." end
  return ("Auktionshaus zu. Letzter Preis: %s je Stück%s."):format(ns.Money(lo), age and (" (vor " .. Age(age) .. ")") or "")
end

function API.SearchItem(item)
  if not ns.db then return false end
  local id = ns.Num(item)
  local name = id and ns.ItemInfo(id) or not id and item or nil
  if type(name) ~= "string" or name == "" then return false end
  if not (ns.WindowTab and ns.WindowTab()) then ns.ToggleWindow(true, "ah") end
  ns.AHFind(name)
  A.want = id and AHOpen() and { id = id, text = name } or nil
  if not AHOpen() then
    A.msg = id and LastPrice(id) or A.msg
    if ns.Refresh then ns.Refresh() end
  end
  return true
end
-- the results are in: the item itself of all the names that hold its name ("Linen Cloth", "Bolt of Linen Cloth")
local function PickWanted()
  local w = A.want
  if not w then return end
  if A.text ~= w.text then A.want = nil return end -- something else searched meanwhile
  if A.state ~= "done" or ns.browseOwner ~= "page" then return end
  for _, r in ipairs(A.results or {}) do
    if r.id == w.id then
      A.want = nil
      ns.AHPick(r)
      if ns.Refresh then ns.Refresh() end
      return
    end
  end
  if A.full then A.want = nil end
end
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", PickWanted) -- (after AHPage.lua's own: this file loads later)
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_ADDED", PickWanted)
ns.On("AUCTION_HOUSE_CLOSED", function() A.want = nil end)

function API.TrackRuns(spell)
  local t = ns.db and ns.db.trackRuns
  return math.max(1, type(t) == "table" and ns.Num(t[spell]) or 1)
end
function API.OnTrackRuns(fn) if type(fn) == "function" then listeners[#listeners + 1] = fn end end
function ns.TrackRunsChanged(spell) for _, fn in ipairs(listeners) do pcall(fn, spell) end end
