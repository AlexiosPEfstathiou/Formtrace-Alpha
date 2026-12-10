/* Boot check (added 2026-12-10 after a hang the stub gate missed): loads index.html in real Chromium with the real DOM,
   Supabase and MediaPipe stubbed, and fails if the module throws while loading or the app never leaves "Starting Formtrace".
   The stub-DOM toplevel-check cannot see code that only runs when real elements exist (that is how a TDZ ReferenceError
   - PACK_SVG read before its const line - stopped the whole app).
   Usage (from the repo root): npm i --no-save @supabase/supabase-js@2 playwright ; node tools/boot-check.cjs
   Prints BOOT CHECK OK or BOOT CHECK FAILED. */
const http=require('http'),fs=require('fs'),path=require('path');const {chromium}=require('playwright');
const root=path.resolve(__dirname,'..');
const srv=http.createServer((q,r)=>{ let f=path.join(root,decodeURIComponent(q.url.split('?')[0])); if(f.endsWith('/')) f+='index.html';
  fs.readFile(f,(e,b)=>{ if(e){ r.writeHead(404); return r.end(); } let t=b; if(f.endsWith('index.html')) t=b.toString().replace(/ integrity="sha384-uteM[^"]*"/,'');
    r.writeHead(200,{'content-type':f.endsWith('.js')?'application/javascript':f.endsWith('.html')?'text/html':'application/octet-stream'}); r.end(t); }); }).listen(0, async()=>{
  const port=srv.address().port; const b=await chromium.launch(); const p=await b.newPage(); const errs=[];
  p.on('pageerror',e=>errs.push(e.message));
  let umd; try{ umd=fs.readFileSync(require.resolve('@supabase/supabase-js/dist/umd/supabase.js',{paths:[root,process.cwd()]})); }catch(e){ console.log('BOOT CHECK FAILED: npm i --no-save @supabase/supabase-js@2 first'); process.exit(1); }
  await p.route(/cdn\.jsdelivr\.net\/npm\/@supabase/,r=>r.fulfill({contentType:'application/javascript',body:umd}));
  await p.route(/vision_bundle/,r=>r.fulfill({contentType:'application/javascript',body:'export const PoseLandmarker={},GestureRecognizer={},FilesetResolver={};'}));
  await p.route(/supabase\.co/,r=>r.fulfill({status:200,contentType:'application/json',body:'{}'}));
  await p.route(/fonts\.bunny|cdnjs\.cloudflare/,r=>r.abort());
  await p.goto(`http://localhost:${port}/`); await p.waitForTimeout(6000);
  const st=await p.evaluate(()=>{ const l=document.getElementById('app-loading'); return {loading:l&&getComputedStyle(l).display, active:(document.querySelector('.screen.active')||{}).id}; });
  await b.close(); srv.close();
  if(errs.length||st.loading!=='none'){ console.log('BOOT CHECK FAILED', JSON.stringify(st)); errs.forEach(e=>console.log('  '+e)); process.exit(1); }
  console.log('BOOT CHECK OK: no load errors, the app left the loading screen ('+st.active+')');
});
