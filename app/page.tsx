import fs from 'fs';
import path from 'path';

export default function Page() {
  const md = fs.readFileSync(path.join(process.cwd(), 'public', 'glammbox-corev7.md'), 'utf8');
  return <main style={{fontFamily:'ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace', background:'#07090d', color:'#e8edf2', minHeight:'100vh', padding:'32px'}}>
    <h1 style={{fontSize:'22px', marginBottom:'12px'}}>GLAMMBOX Core v7 — corrected evaluation spec</h1>
    <p><a href="/glammbox-corev7.md" style={{color:'#8fd3ff'}}>Raw markdown link</a></p>
    <pre style={{whiteSpace:'pre-wrap', fontSize:'13px', lineHeight:'1.55'}}>{md}</pre>
  </main>;
}
