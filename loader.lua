-- Arasaka Gratis loader: tenta espelhos e repeticoes para contornar HTTP 503.
local REPO = "SAFRAN0V/arasaka-runtime"
local FILE = "ArasakaBoot.lua"
local URLS = {
    "https://raw.githubusercontent.com/" .. REPO .. "/main/" .. FILE,
    "https://github.com/" .. REPO .. "/raw/refs/heads/main/" .. FILE,
    "https://cdn.jsdelivr.net/gh/" .. REPO .. "@main/" .. FILE,
}

local function getBody(response)
    if type(response) == "string" and #response > 0 then return response end
    if type(response) == "table" then
        local body = response.Body or response.body
        local status = tonumber(response.StatusCode or response.Status or response.status_code)
        if type(body) == "string" and #body > 0 and (not status or (status >= 200 and status < 300)) then
            return body
        end
    end
    return nil
end

local function fetch(url)
    if type(request) == "function" then
        local ok, response = pcall(function()
            return request({Url = url, Method = "GET"})
        end)
        if ok then
            local body = getBody(response)
            if body then return body end
        end
    end
    if type(http_request) == "function" then
        local ok, response = pcall(function()
            return http_request({Url = url, Method = "GET"})
        end)
        if ok then
            local body = getBody(response)
            if body then return body end
        end
    end
    if type(syn) == "table" and type(syn.request) == "function" then
        local ok, response = pcall(function()
            return syn.request({Url = url, Method = "GET"})
        end)
        if ok then
            local body = getBody(response)
            if body then return body end
        end
    end
    local ok, body = pcall(function()
        return game:HttpGet(url)
    end)
    if ok then return getBody(body) end
    return nil
end

local source
for attempt = 1, 3 do
    for _, url in ipairs(URLS) do
        source = fetch(url)
        if source then break end
    end
    if source then break end
    task.wait(attempt)
end

if not source then
    warn("[ARASAKA] GitHub/CDN retornou erro (ex.: HTTP 503) ao baixar ArasakaBoot.lua. Tente novamente em alguns segundos.")
    return
end

local compile = loadstring or load
if type(compile) ~= "function" then
    warn("[ARASAKA] Este executor nao disponibiliza loadstring/load.")
    return
end
local fn, err = compile(source, "@ArasakaBoot.lua")
if not fn then
    warn("[ARASAKA] Erro de compilacao em ArasakaBoot.lua: " .. tostring(err))
    return
end
local ok, runErr = xpcall(fn, debug.traceback)
if not ok then
    warn("[ARASAKA] Erro ao executar ArasakaBoot.lua: " .. tostring(runErr))
end
