# Build a multi-page feel (clean URLs) with a single codebase using client-side routing.
# Works on GitHub Pages via index.html + 404.html (same content). Routes: /, /outcomes, /process, /work, /faq, /contact.
# Each route shows a dedicated view (not just scroll). Professional tone + modern animations preserved.

import os, zipfile, datetime

root = "/mnt/data/pro-site-multipage-spa"
os.makedirs(root, exist_ok=True)
zip_path = "/mnt/data/pro-site-multipage-spa.zip"

base_html = """<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title>Launch Tomorrow — Professional Websites in 24 Hours</title>
<meta name="description" content="Professional website + custom domain delivered in 24 hours. Clear messaging, modern design, and motion that supports conversion. Invoice only after approval.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<style>
:root{
  --bg:#070a14; --bg2:#0e1730; --fg:#eef3ff; --muted:#9fb0d2;
  --brand:#7c5cff; --accent:#22d3ee; --line:rgba(255,255,255,.12);
  --glass:rgba(255,255,255,.06); --radius:18px; --shadow:0 30px 80px rgba(0,0,0,.5);
}
*{box-sizing:border-box}
html,body{margin:0;padding:0;background:radial-gradient(1200px 600px at 10% -10%,rgba(124,92,255,.14),transparent),radial-gradient(1200px 600px at 110% 10%,rgba(34,211,238,.14),transparent),var(--bg);color:var(--fg);font-family:Inter,system-ui,-apple-system,Segoe UI,Roboto,Arial}
a{color:var(--accent);text-decoration:none}
img{max-width:100%;display:block}
.container{width:min(1150px,92vw);margin:0 auto}
/* NAV */
nav.top{position:sticky;top:0;z-index:100;background:rgba(7,10,20,.55);backdrop-filter:blur(14px);border-bottom:1px solid var(--line)}
nav .wrap{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:14px 0}
.brand{font-weight:800;letter-spacing:.4px}
.nav-links{display:flex;gap:8px;align-items:center}
.nav-links a{padding:10px 14px;border-radius:12px;transition:background .2s}
.nav-links a:hover{background:var(--glass)}
/* BUTTONS */
.btn{display:inline-flex;align-items:center;gap:10px;padding:14px 18px;border-radius:16px;border:1px solid var(--line);cursor:pointer;transition:transform .18s,box-shadow .18s,background .18s}
.btn.primary{background:linear-gradient(135deg,var(--brand),var(--accent));color:#fff;box-shadow:var(--shadow)}
.btn.secondary{background:rgba(255,255,255,.06);color:var(--fg)}
.btn:hover{transform:translateY(-2px)}
.magnet{position:relative;isolation:isolate;overflow:hidden}
.magnet::after{content:"";position:absolute;inset:-20%;background:radial-gradient(600px 200px at var(--mx,50%) var(--my,50%),rgba(255,255,255,.12),transparent 40%);z-index:-1;transition:opacity .2s;opacity:.6}
/* HERO */
.hero{position:relative;min-height:88svh;display:grid;place-items:center;overflow:hidden}
.hero-inner{padding:120px 0;text-align:center}
.badge{display:inline-flex;gap:8px;align-items:center;padding:6px 12px;border-radius:999px;border:1px solid var(--line);background:rgba(124,92,255,.15);color:#d9d1ff;font-size:12px}
h1.hero-title{font-size:clamp(40px,7.2vw,92px);line-height:1.06;margin:14px 0;background:linear-gradient(135deg,#ffffff,#c7d2fe 35%,#67e8f9 75%);-webkit-background-clip:text;background-clip:text;color:transparent}
.hero-sub{font-size:clamp(16px,2.1vw,20px);color:var(--muted);max-width:880px;margin:0 auto 24px}
.cta{display:flex;gap:12px;justify-content:center;flex-wrap:wrap}
.note{margin-top:10px;color:#cfe1ff}
/* SECTIONS */
.section{padding:96px 0;border-top:1px solid var(--line)}
.section h2{font-size:clamp(28px,4vw,44px);margin:0 0 8px}
.lead{color:var(--muted);max-width:860px}
.alt{background:linear-gradient(180deg,rgba(255,255,255,.03),rgba(255,255,255,.01))}
/* LAYOUT */
.grid{display:grid;gap:20px}
.cards{grid-template-columns:repeat(auto-fit,minmax(260px,1fr))}
.card{background:linear-gradient(180deg,rgba(255,255,255,.06),rgba(255,255,255,.03));border:1px solid var(--line);border-radius:var(--radius);padding:22px;position:relative;overflow:hidden;box-shadow:var(--shadow);transform-style:preserve-3d}
.card::after{content:"";position:absolute;inset:-1px;border-radius:var(--radius);padding:1px;background:linear-gradient(135deg,rgba(124,92,255,.45),rgba(34,211,238,.3));-webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude}
.card h3{margin:6px 0 10px}
.card p{margin:0;color:var(--muted)}
/* TIMELINE */
.timeline{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:18px;margin-top:18px}
.step{background:var(--bg2);border:1px solid var(--line);border-radius:16px;padding:18px;position:relative}
.step::before{content:attr(data-step);position:absolute;top:-10px;left:-10px;background:linear-gradient(135deg,var(--brand),var(--accent));color:#fff;border-radius:999px;padding:8px 10px;font-size:12px;box-shadow:var(--shadow)}
/* SHOWCASE */
.gallery{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:18px}
.tile{position:relative;border-radius:18px;overflow:hidden;border:1px solid var(--line);background:rgba(255,255,255,.04);box-shadow:var(--shadow);transition:transform .2s}
.tile img{width:100%;height:200px;object-fit:cover;opacity:.92;filter:saturate(1.12) contrast(1.05)}
.tile .meta{position:absolute;left:10px;bottom:10px;background:rgba(0,0,0,.35);backdrop-filter:blur(4px);padding:8px 10px;border-radius:12px;font-size:12px}
.tile:hover{transform:translateY(-6px)}
/* FAQ */
.accordion{display:grid;gap:12px}
.item{background:var(--bg2);border:1px solid var(--line);border-radius:14px;overflow:hidden}
.trigger{width:100%;text-align:left;background:transparent;border:0;color:var(--fg);padding:16px;font-size:16px;display:flex;justify-content:space-between;align-items:center;cursor:pointer}
.content{padding:0 16px 16px;display:none;color:var(--muted)}
.item.open .content{display:block}
/* FORM */
.field{display:grid;gap:6px;margin:10px 0}
.field input,.field textarea{background:#0c142a;border:1px solid var(--line);border-radius:12px;padding:12px 14px;color:var(--fg)}
.field input:focus,.field textarea:focus{outline:2px solid rgba(124,92,255,.4)}
/* FOOTER */
footer{border-top:1px solid var(--line);padding:36px 0 60px;color:#c8d6f3}
/* REVEAL */
.reveal{opacity:0;transform:translateY(22px) scale(.98);transition:opacity .7s, transform .7s cubic-bezier(.2,.7,.2,1)}
.reveal.in{opacity:1;transform:none}
/* ROUTER */
.view{display:none}
.view.active{display:block}
@media (max-width:760px){ nav .nav-links{display:none} }
</style>
</head>
<body>
<nav class="top">
  <div class="container wrap">
    <a class="brand" href="/">Launch<span style="color:var(--accent)">Tomorrow</span></a>
    <div class="nav-links">
      <a href="/outcomes">Outcomes</a>
      <a href="/process">Process</a>
      <a href="/work">Work</a>
      <a href="/faq">FAQ</a>
      <a href="/contact">Contact</a>
    </div>
    <a class="btn secondary magnet" href="/contact">Get Quote</a>
  </div>
</nav>

<!-- HOME -->
<main id="home" class="view active">
  <header class="hero">
    <div class="hero-inner container">
      <span class="badge reveal">Website + Custom Domain • Delivered in 24 hours</span>
      <h1 class="hero-title reveal">Professional websites that drive enquiries.</h1>
      <p class="hero-sub reveal">Clear messaging, modern design, and motion that supports conversion — launched on your own domain, typically within 24 hours. Transparent pricing. Invoice only after you approve the result.</p>
      <div class="cta">
        <a class="btn primary magnet reveal" href="/contact">Start your 24‑hour build</a>
        <a class="btn secondary magnet reveal" href="/outcomes">See what you get</a>
      </div>
      <p class="note">You will receive a website of the same quality and finish as this demonstration.</p>
    </div>
  </header>
</main>

<!-- OUTCOMES -->
<section id="outcomes" class="view section alt">
  <div class="container">
    <h2 class="reveal">Outcomes we optimise for</h2>
    <p class="lead reveal">Everything we design is there to reduce friction and make contact the obvious next step.</p>
    <div class="grid cards">
      <div class="card reveal"><h3>Clarity that informs decisions</h3><p>Services, areas served, and value written in plain language with decisive calls‑to‑action.</p></div>
      <div class="card reveal"><h3>Mobile‑first performance</h3><p>Responsive layout, efficient assets, and subtle motion keep the experience smooth on every device.</p></div>
      <div class="card reveal"><h3>Trust where it matters</h3><p>Proof points—credentials, photos, assurances—placed at moments of decision.</p></div>
      <div class="card reveal"><h3>Custom domain & SSL</h3><p>Your site launches on your own domain with SSL, giving credibility from day one.</p></div>
    </div>
  </div>
</section>

<!-- PROCESS -->
<section id="process" class="view section">
  <div class="container">
    <h2 class="reveal">Process built for speed</h2>
    <p class="lead reveal">A focused briefing, a rapid build, and a clear sign‑off. You stay informed at every step.</p>
    <div class="timeline">
      <div class="step reveal" data-step="1"><strong>Brief (15 minutes)</strong><br>Share services, area, contact details, and any assets. We confirm scope: website + domain.</div>
      <div class="step reveal" data-step="2"><strong>Design & copy (6–12h)</strong><br>Clean layout with professional copy, visuals, and micro‑interactions that guide attention.</div>
      <div class="step reveal" data-step="3"><strong>Domain connection</strong><br>Your custom domain and SSL are configured. You receive a live preview for review.</div>
      <div class="step reveal" data-step="4"><strong>Launch (≈24h)</strong><br>Once approved, the site goes live. The invoice is issued after approval.</div>
    </div>
  </div>
</section>

<!-- WORK -->
<section id="work" class="view section alt">
  <div class="container">
    <h2 class="reveal">Design language & styles</h2>
    <p class="lead reveal">Refined typography, balanced spacing, and subtle depth. The direction adapts to your brand.</p>
    <div class="gallery">
      <div class="tile reveal"><img src="https://picsum.photos/seed/style11/900/600" alt="Minimal, structured"/><div class="meta">Minimal, structured</div></div>
      <div class="tile reveal"><img src="https://picsum.photos/seed/style12/900/600" alt="Neon glass"/><div class="meta">Neon glass</div></div>
      <div class="tile reveal"><img src="https://picsum.photos/seed/style13/900/600" alt="Editorial clean"/><div class="meta">Editorial clean</div></div>
      <div class="tile reveal"><img src="https://picsum.photos/seed/style14/900/600" alt="Bold gradient"/><div class="meta">Bold gradient</div></div>
      <div class="tile reveal"><img src="https://picsum.photos/seed/style15/900/600" alt="Dark professional"/><div class="meta">Dark professional</div></div>
      <div class="tile reveal"><img src="https://picsum.photos/seed/style16/900/600" alt="Local services"/><div class="meta">Local services</div></div>
    </div>
  </div>
</section>

<!-- FAQ -->
<section id="faq" class="view section">
  <div class="container">
    <h2 class="reveal">Frequently asked</h2>
    <div class="accordion" id="faqAcc">
      <div class="item reveal"><button class="trigger"><span>What is included in the service?</span><span>+</span></button><div class="content">A professionally designed website and connection of your custom domain (with SSL). The emphasis is on clarity, speed, and conversion‑ready calls‑to‑action.</div></div>
      <div class="item reveal"><button class="trigger"><span>How does 24‑hour delivery work?</span><span>+</span></button><div class="content">After a concise brief, design and build begin the same day. You receive a live preview for approval, and launch typically occurs within 24 hours.</div></div>
      <div class="item reveal"><button class="trigger"><span>When do I pay?</span><span>+</span></button><div class="content">Only after you approve the final website. We issue the invoice post‑approval.</div></div>
      <div class="item reveal"><button class="trigger"><span>What do you need from me?</span><span>+</span></button><div class="content">Business name, services, service area, contact details, and any assets (logo, photos). If you have preferred copy or examples, we align to them.</div></div>
    </div>
  </div>
</section>

<!-- CONTACT -->
<section id="contact" class="view section alt">
  <div class="container">
    <h2 class="reveal">Start your 24‑hour build</h2>
    <p class="lead reveal">Share a few details. We will respond quickly to confirm your slot.</p>
    <form id="contactForm" class="reveal" onsubmit="return handleSubmit(event)">
      <div class="grid" style="grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px">
        <div class="field"><label>Full name</label><input required placeholder="Jane Doe"></div>
        <div class="field"><label>Email</label><input type="email" required placeholder="jane@example.com"></div>
        <div class="field"><label>Phone / WhatsApp</label><input placeholder="+44 7xxx xxx xxx"></div>
        <div class="field"><label>Business / Niche</label><input placeholder="Plumber in Liverpool"></div>
      </div>
      <div class="field"><label>Project details</label><textarea rows="5" required placeholder="Services, service area, domain (if you have one)"></textarea></div>
      <div class="cta">
        <button class="btn primary magnet">Reserve 24‑hour build</button>
        <a class="btn secondary magnet" target="_blank" rel="noopener" href="https://wa.me/447000000000">WhatsApp</a>
      </div>
      <p class="lead" style="margin-top:10px">Scope is simple: <strong>website + custom domain</strong>. Nothing unnecessary.</p>
    </form>
  </div>
</section>

<footer class="container">
  <div>© <span id="year"></span> LaunchTomorrow — Website + Custom Domain. Invoice after approval.</div>
</footer>

<script>
// YEAR
document.getElementById('year').textContent = new Date().getFullYear();

// ACCORDION
document.getElementById('faqAcc').addEventListener('click',(e)=>{
  const t=e.target.closest('.trigger'); if(!t) return;
  t.parentElement.classList.toggle('open');
});

// MAGNETIC BUTTONS
document.querySelectorAll('.magnet').forEach(btn=>{
  btn.addEventListener('mousemove', (e)=>{
    const r = btn.getBoundingClientRect();
    const mx = (e.clientX - r.left)/r.width*100;
    const my = (e.clientY - r.top)/r.height*100;
    btn.style.setProperty('--mx', mx+'%');
    btn.style.setProperty('--my', my+'%');
    btn.style.transform = 'translateY(-2px)';
  });
  btn.addEventListener('mouseleave', ()=>{ btn.style.transform=''; });
});

// TILT
document.addEventListener('mousemove',(e)=>{
  document.querySelectorAll('.card,.tile').forEach((card)=>{
    const r=card.getBoundingClientRect();
    const cx=e.clientX-r.left, cy=e.clientY-r.top;
    const rx=((cy/r.height)-.5)*-5, ry=((cx/r.width)-.5)*5;
    card.style.transform = 'perspective(900px) rotateX('+rx+'deg) rotateY('+ry+'deg)';
  });
});

// ROUTER (clean URLs). On GitHub Pages, 404.html serves this same app; routing by path works.
const routes = ['/', '/outcomes', '/process', '/work', '/faq', '/contact'];
function show(route){
  document.querySelectorAll('.view').forEach(v=>v.classList.remove('active'));
  const id = route === '/' ? 'home' : route.replace('/','');
  const el = document.getElementById(id);
  if(el){ el.classList.add('active'); window.scrollTo({top:0, behavior:'instant'}); }
}
function navigate(path){
  if(!routes.includes(path)) path = '/';
  history.pushState({}, '', path);
  show(path);
}
document.addEventListener('click', (e)=>{
  const a = e.target.closest('a[href]');
  if(!a) return;
  const url = new URL(a.href, location.origin);
  if(url.origin === location.origin && routes.includes(url.pathname)){
    e.preventDefault();
    navigate(url.pathname);
  }
});
window.addEventListener('popstate', ()=>show(location.pathname));
// Initial render (supports 404.html direct hits)
show(location.pathname);

// FORM
function handleSubmit(e){ e.preventDefault(); alert('Thank you — we will reply shortly.'); return false; }
</script>
</body>
</html>
"""

# Write index.html and 404.html (same content for GitHub Pages SPA)
for name in ("index.html","404.html"):
    with open(os.path.join(root, name), "w", encoding="utf-8") as f:
        f.write(base_html)

# README
readme = f"""MULTI-PAGE FEEL (SINGLE CODEBASE) — Launch Tomorrow
Generated: {datetime.datetime.utcnow().isoformat()}Z

Files:
- index.html  → main SPA with router
- 404.html    → identical; lets GitHub Pages serve clean URLs like /process directly

How it works:
- Navigation uses clean paths: /, /outcomes, /process, /work, /faq, /contact
- Router shows one view at a time (not scrolling). Each looks/feels like its own page.
- On GitHub Pages, visiting /process loads 404.html which contains the same app; the router reads the path and shows the correct view. No more 404.

Deploy:
1) Upload index.html and 404.html to the ROOT of your repo.
2) Settings → Pages → Deploy from a branch → main / (root) → Save.
3) Open https://<username>.github.io/<repo>/ and click to navigate.
"""

with open(os.path.join(root, "README.txt"), "w", encoding="utf-8") as f:
    f.write(readme)

# Zip
with zipfile.ZipFile(zip_path, 'w', zipfile.ZIP_DEFLATED) as z:
    for filename in ("index.html","404.html","README.txt"):
        z.write(os.path.join(root, filename), arcname=filename)

zip_path
