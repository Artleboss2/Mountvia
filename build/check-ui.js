// Static UI wiring check for the standalone Rust edition.
// Every element id used by renderer/app.js must exist in renderer/index.html, every renderer
// API action must exist in the Rust bridge, and the documented version must match the build.
const fs = require('fs');
const path = require('path');

const root = path.join(__dirname, '..');
const html = fs.readFileSync(path.join(root, 'renderer', 'index.html'), 'utf8');
const js = fs.readFileSync(path.join(root, 'renderer', 'app.js'), 'utf8');
const css = fs.readFileSync(path.join(root, 'renderer', 'style.css'), 'utf8');
const rustMain = fs.readFileSync(path.join(root, 'src', 'main.rs'), 'utf8');
const config = fs.readFileSync(path.join(root, 'src', 'config.rs'), 'utf8');
const cargo = fs.readFileSync(path.join(root, 'Cargo.toml'), 'utf8');
const readme = fs.readFileSync(path.join(root, 'README.md'), 'utf8');

const htmlIds = new Set([...html.matchAll(/\sid="([^"]+)"/g)].map((m) => m[1]));
const used = new Set([...js.matchAll(/\$\('([^']+)'\)/g)].map((m) => m[1]));
const missing = [...used].filter((id) => !htmlIds.has(id));

console.log('ids in html        :', htmlIds.size);
console.log('ids used by app.js :', used.size);
console.log('missing in html    :', missing.length ? missing.join(', ') : '(none)');

const bridgeMatch = /var names = \[([\s\S]*?)\];/.exec(rustMain);
const bridgeNames = new Set(bridgeMatch ? [...bridgeMatch[1].matchAll(/'([^']+)'/g)].map((m) => m[1]) : []);
const calledNames = new Set([...js.matchAll(/chamar(?:Api)?\(\s*(?:[^,]+,\s*)?'([^']+)'/g)].map((m) => m[1]));
for (const name of [...js.matchAll(/api\.([A-Za-z0-9_]+)\(/g)].map((m) => m[1])) {
  if (name !== 'aoErro' && name !== 'aoMudarEstado') calledNames.add(name);
}
const missingBridge = [...calledNames].filter((name) => !bridgeNames.has(name));

const versionMatch = /const APP_VERSION: &str = "([^"]+)";/.exec(config);
const version = versionMatch ? versionMatch[1] : '';
const cargoVersion = /^version = "([^"]+)"/m.exec(cargo)?.[1] || '';
const htmlVersion = /id="versaoApp">v([^<]+)</.exec(html)?.[1] || '';
const badgeVersion = /version-([0-9.]+)/.exec(readme)?.[1] || '';

const checks = {
  'CSP has no unsafe-inline': /style-src 'self'/.test(html) && !/unsafe-inline/.test(html),
  'CSP blocks plugins/forms': /object-src 'none'/.test(html) && /base-uri 'none'/.test(html) && /form-action 'none'/.test(html),
  'no inline style attributes': !/\sstyle=/.test(html + js),
  'activity uses progress element': js.includes('<progress class="barra-prog"') && css.includes('.barra-prog'),
  'IPC calls have timeout and catch': /IPC_TIMEOUTS/.test(js) && /chamarApi\(/.test(js) && /setTimeout\(/.test(js) && /catch \(e\)/.test(js),
  'renderer API names exist in Rust bridge': bridgeNames.size > 20 && missingBridge.length === 0,
  'version matches in Cargo, config, HTML and README': !!version && version === cargoVersion && version === htmlVersion && version === badgeVersion,
  'theme and update source UI wired': ['temasCores', 'optTemaCor', 'optUpdateRepo', 'linkTema', 'favIcone'].every((id) => htmlIds.has(id)),
  'pool card exists for Rust-only accounts': htmlIds.has('cartaoPool') && bridgeNames.has('poolAtivar'),
  'no tray promise in autostart label': !/minimized to the tray/.test(html),
  'import extra space documented': /no extra Telegram space|use no extra Telegram space/.test(readme) && /no extra Telegram space/.test(html),
};
let bad = 0;
for (const [k, v] of Object.entries(checks)) { console.log((v ? 'ok   ' : 'FAIL ') + k); if (!v) bad++; }
if (missingBridge.length) console.log('missing in Rust bridge:', missingBridge.join(', '));
if (version !== cargoVersion) console.log('version mismatch: config', version, 'cargo', cargoVersion);
if (version !== htmlVersion) console.log('version mismatch: config', version, 'html', htmlVersion);
if (version !== badgeVersion) console.log('version mismatch: config', version, 'readme', badgeVersion);
process.exit(missing.length || missingBridge.length || bad ? 1 : 0);
