-- Arasaka Gratis single-file loader
local URL="https://raw.githubusercontent.com/SAFRAN0V/arasaka-runtime/main/ArasakaBoot.lua"
local ok,src=pcall(function()return game:HttpGet(URL)end)
if not ok or type(src)~="string"or #src==0 then warn("[ARASAKA] Falha ao baixar ArasakaBoot.lua");return end
local fn,err=(loadstring or load)(src,"@ArasakaBoot.lua")
if not fn then warn("[ARASAKA] Erro de compilacao: "..tostring(err));return end
local ran,e=xpcall(fn,debug.traceback)
if not ran then warn("[ARASAKA] Erro ao executar: "..tostring(e))end
