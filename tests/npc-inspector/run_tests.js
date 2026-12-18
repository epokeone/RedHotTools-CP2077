const fs = require('fs');
const path = require('path');
const luaparse = require('luaparse');
const { lua, lauxlib, lualib, to_luastring, to_jsstring } = require('fengari');
const root = path.resolve(__dirname, '../..');
const modulePath = path.join(root, 'support/cet/libs/NPCInspectorTools.lua');
const mainPath = path.join(root, 'support/cet/modules/world/main.lua');
for (const p of [modulePath, mainPath]) {
  // CET accepts the ULL literal used by the unmodified Build06 world module.
  luaparse.parse(fs.readFileSync(p, 'utf8').replace(/\b(\d+)ULL\b/g, '$1'), { luaVersion: '5.3' });
  console.log('Syntax OK:', path.relative(root, p));
}
const code = 'local Tools=(function()\n' + fs.readFileSync(modulePath, 'utf8') + '\nend)()\n' + fs.readFileSync(path.join(__dirname, 'test_npc.lua'), 'utf8');
const L = lauxlib.luaL_newstate();
lualib.luaL_openlibs(L);
if (lauxlib.luaL_dostring(L, to_luastring(code)) !== lua.LUA_OK) {
  throw new Error(to_jsstring(lua.lua_tostring(L, -1)));
}
const samples = ['NPC_EXAMPLE.json', 'NPC_EXAMPLE.csv', 'NPC_MESH_LIST.txt'];
const sampleDir = path.join(root, 'docs/examples');
for (let i = 0; i < samples.length; i++) {
  const content = to_jsstring(lua.lua_tostring(L, i - samples.length));
  fs.writeFileSync(path.join(sampleDir, samples[i]), content, 'utf8');
  console.log('Generated:', samples[i]);
}
const exported = JSON.parse(fs.readFileSync(path.join(sampleDir, samples[0]), 'utf8'));
if (exported.npc.entityID !== '18446744073709551615' || exported.components[0].chunkMaskDecimal !== '18446744073709551615' || exported.components[2].meshPath !== 'N/A') throw new Error('JSON integrity');
if (!fs.readFileSync(path.join(sampleDir, samples[1]), 'utf8').includes('"Tête, ""éclair"""')) throw new Error('CSV escaping');
if (fs.readFileSync(path.join(sampleDir, samples[2]), 'utf8').trim().split('\n').length !== 1) throw new Error('Mesh deduplication');
console.log('Simulated Lua tests OK');
