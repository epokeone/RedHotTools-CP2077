local M = {}

local function value(v)
    if v == nil or v == '' then return 'N/A' end
    return tostring(v)
end
M.value = value
function M.chunkDecimal(v)
    local s = value(v):gsub('[uUlL]+$', '')
    if s:match('^%d+$') then return s end
    return value(v)
end

function M.chunkHex(v)
    local dec = M.chunkDecimal(v)
    if not dec:match('^%d+$') then return 'N/A' end
    local digits = '0123456789ABCDEF'
    local out = ''
    repeat
        local carry, nextDec = 0, ''
        for i = 1, #dec do
            local n = carry * 10 + tonumber(dec:sub(i, i))
            local q = math.floor(n / 16)
            carry = n % 16
            if #nextDec > 0 or q > 0 then nextDec = nextDec .. q end
        end
        out = digits:sub(carry + 1, carry + 1) .. out
        dec = nextDec == '' and '0' or nextDec
    until dec == '0'
    return '0x' .. out
end
local arrayMeta = {}
local function array(t) return setmetatable(t, arrayMeta) end
local function escape(s)
    return value(s):gsub('[%z\1-\31\\"]', function(c)
        if c == '\\' then return '\\\\' end
        if c == '"' then return '\\"' end
        if c == '\n' then return '\\n' end
        if c == '\r' then return '\\r' end
        if c == '\t' then return '\\t' end
        return ('\\u%04X'):format(c:byte())
    end)
end
local function encode(v)
    if type(v) == 'table' then
        local isArray = (#v > 0 or getmetatable(v) == arrayMeta)
        local parts = {}
        if isArray then for _, item in ipairs(v) do parts[#parts+1] = encode(item) end
        else for k, item in pairs(v) do parts[#parts+1] = '"'..escape(k)..'":'..encode(item) end end
        return (isArray and '[' or '{')..table.concat(parts, ',')..(isArray and ']' or '}')
    end
    if type(v) == 'number' then return tostring(v) end
    if type(v) == 'boolean' then return tostring(v) end
    return '"'..escape(v)..'"'
end
M.json = encode

function M.document(npc, rows)
    local components = array({})
    for _, c in ipairs(rows or {}) do
        components[#components+1] = {
            index = c.index, name = value(c.name), class = value(c.className),
            meshPath = value(c.meshPath), meshAppearance = value(c.meshAppearance),
            chunkMaskDecimal = M.chunkDecimal(c.chunkMask), chunkMaskHex = M.chunkHex(c.chunkMask),
            category = c.category, state = value(c.state),
            materials = value(c.materials), localTransform = value(c.localTransform),
            associatedResources = value(c.associatedResources),
        }
    end
    return {schemaVersion=1,gameVersion='2.51',modBuild='10',entity={
        name=value(npc.name),class=value(npc.className),entityID=value(npc.entityID),
        recordID=value(npc.recordID),appearance=value(npc.appearance),
        entityTemplatePath=value(npc.entityTemplatePath),componentCount=npc.componentCount or 0,
    },components=components}
end

local function csvCell(v)
    local s = value(v)
    return '"'..s:gsub('"','""')..'"'
end
function M.csv(rows)
    local lines = {'Index,ComponentName,ComponentClass,Category,MeshPath,MeshAppearance,ChunkMaskDecimal,ChunkMaskHex'}
    for _, c in ipairs(rows or {}) do
        lines[#lines+1] = table.concat({csvCell(c.index),csvCell(c.name),csvCell(c.className),csvCell(c.category),csvCell(c.meshPath),csvCell(c.meshAppearance),csvCell(M.chunkDecimal(c.chunkMask)),csvCell(M.chunkHex(c.chunkMask))}, ',')
    end
    return table.concat(lines, '\n')..'\n'
end
function M.meshList(rows)
    local seen, paths = {}, {}
    for _, c in ipairs(rows or {}) do
        local p = c.meshPath
        if p and p ~= '' and p ~= 'N/A' and not seen[p:lower()] then seen[p:lower()] = true; paths[#paths+1] = p end
    end
    table.sort(paths)
    return table.concat(paths, '\n')..(#paths > 0 and '\n' or '')
end
function M.txt(npc, rows)
    local lines = {'Name: '..value(npc.name),'RecordID: '..value(npc.recordID),'Appearance: '..value(npc.appearance),'Components: '..tostring(#rows)}
    for _, c in ipairs(rows) do lines[#lines+1] = table.concat({value(c.index),value(c.name),value(c.className),value(c.meshPath),value(c.meshAppearance),M.chunkDecimal(c.chunkMask)},' | ') end
    return table.concat(lines,'\n')..'\n'
end
function M.wolvenkit(npc, rows)
    local resources, seen, instances = array({}), {}, array({})
    for _, c in ipairs(rows) do
        local p = c.meshPath
        if p and p ~= 'N/A' and p ~= '' and not seen[p:lower()] then seen[p:lower()] = true; resources[#resources+1] = p end
        instances[#instances+1] = {index=c.index,name=value(c.name),category=c.category,meshPath=value(p),meshAppearance=value(c.meshAppearance),chunkMaskDecimal=M.chunkDecimal(c.chunkMask),materials=value(c.materials)}
    end
    return {schemaVersion=1,purpose='WolvenKit resource discovery manifest; not a native import format',entityTemplatePath=value(npc.entityTemplatePath),appearance=value(npc.appearance),resources=resources,components=instances}
end
return M
