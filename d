```html
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AUBG — Algeria Universal Studios · Hub Créatif d'Alger</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400;1,700&family=Outfit:wght@300;400;500;600&family=Noto+Naskh+Arabic:wght@400;700&display=swap');
        @import url('https://fonts.googleapis.com/css2?family=Space+Mono:wght@400;700&display=swap');

        :root {
            --gold: #C9A84C;
            --gold2: #E8CC80;
            --gold3: #8B6914;
            --cream: #FDF8EF;
            --ink: #0E0A06;
            --ink2: #1A1410;
            --ink3: #2A2018;
            --green: #1B4D35;
            --green2: #2D7A52;
            --red: #C0392B;
            --sky: #1A6B9A;
            --sky2: #2E9DD4;
            --warm: #F5EDD8;
            --nav-h: 80px;
            --dark: #0D0D0D;
            --dark-2: #1A1A1A;
            --dark-3: #252525;
            --green-light: #52B788;
        }

        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }
        html { scroll-behavior: smooth; }
        body {
            font-family: 'Outfit', sans-serif;
            background: var(--cream);
            color: var(--ink);
            overflow-x: hidden;
        }

        /* Custom Cursor from website.html */
        #cursor { width: 12px; height: 12px; background: var(--gold); border-radius: 50%; position: fixed; top:0; left:0; pointer-events: none; z-index: 9999; transform: translate(-50%,-50%); transition: width .3s, height .3s, background .3s, opacity .3s; mix-blend-mode: multiply; }
        #cursor-ring { width: 40px; height: 40px; border: 1.5px solid rgba(201,168,76,0.5); border-radius: 50%; position: fixed; top:0; left:0; pointer-events: none; z-index: 9998; transform: translate(-50%,-50%); transition: width .5s cubic-bezier(.17,.67,.3,1.33), height .5s cubic-bezier(.17,.67,.3,1.33), border-color .3s; }
        body:has(a:hover) #cursor, body:has(button:hover) #cursor { width:24px; height:24px; }
        body:has(a:hover) #cursor-ring, body:has(button:hover) #cursor-ring { width:60px; height:60px; border-color:var(--gold); }

        /* Navigation from website.html */
        #nav { position: fixed; top:0; left:0; right:0; height: var(--nav-h); z-index: 1000; transition: background .5s, box-shadow .5s; padding: 0 48px; display: flex; align-items: center; justify-content: space-between; }
        #nav.scrolled { background: rgba(14,10,6,0.96); backdrop-filter: blur(20px); box-shadow: 0 1px 0 rgba(201,168,76,0.15); }
        .nav-logo { font-family: 'Playfair Display', serif; font-size: 28px; font-weight: 900; color: white; letter-spacing: 2px; text-decoration: none; display: flex; align-items: center; gap: 10px; }
        .nav-logo span { font-size: 11px; font-weight: 300; letter-spacing: 4px; color: var(--gold); font-family: 'Outfit', sans-serif; text-transform: uppercase; display: block; line-height: 1; }
        .nav-logo-wrap { display: flex; flex-direction: column; }
        .nav-links { display: flex; align-items: center; gap: 36px; list-style: none; }
        .nav-links a { color: rgba(255,255,255,0.75); text-decoration: none; font-size: 13px; font-weight: 500; letter-spacing: 1px; transition: color .2s; position: relative; }
        .nav-links a::after { content:''; position:absolute; bottom:-4px; left:0; right:0; height:1px; background:var(--gold); transform:scaleX(0); transform-origin:left; transition:transform .3s ease; }
        .nav-links a:hover { color:white; }
        .nav-links a:hover::after { transform:scaleX(1); }
        .nav-cta { background: var(--gold); color: var(--ink) !important; padding: 10px 24px; font-weight: 600 !important; letter-spacing: 1px; transition: background .3s, transform .2s !important; }
        .nav-cta::after { display:none !important; }
        .nav-cta:hover { background: var(--gold2) !important; transform: translateY(-1px); }

        /* Hero from website.html */
        #hero { height: 100vh; min-height: 700px; position: relative; overflow: hidden; display: flex; align-items: center; justify-content: center; }
        .hero-slides { position: absolute; inset:0; }
        .hero-slide { position: absolute; inset:0; opacity: 0; transition: opacity 1.4s cubic-bezier(.4,0,.2,1); }
        .hero-slide.active { opacity: 1; }
        .hero-bg { width:100%; height:100%; position:absolute; inset:0; background: #000; } /* Placeholder for SVG */
        .hero-overlay { position: absolute; inset:0; background: linear-gradient(160deg, rgba(14,10,6,0.65) 0%, rgba(14,10,6,0.2) 45%, rgba(14,10,6,0.7) 100%); }
        .hero-content { position: relative; z-index: 10; text-align: center; padding: 0 24px; max-width: 900px; }
        .hero-eyebrow { font-size: 11px; font-weight: 500; letter-spacing: 6px; color: var(--gold); text-transform: uppercase; margin-bottom: 20px; opacity: 0; animation: fadeUp .8s .3s forwards; }
        .hero-title { font-family: 'Playfair Display', serif; font-size: clamp(52px, 9vw, 120px); font-weight: 900; color: white; line-height: 0.95; margin-bottom: 28px; opacity: 0; animation: fadeUp .9s .5s forwards; }
        .hero-title em { color: var(--gold); font-style: italic; display: block; }
        .hero-title .arabic-sub { font-family: 'Noto Naskh Arabic', serif; font-size: clamp(18px, 2.5vw, 34px); font-weight: 400; color: rgba(255,255,255,0.5); font-style: normal; display: block; margin-top: 12px; direction: rtl; }
        .hero-desc { font-size: clamp(15px,1.6vw,20px); font-weight: 300; color: rgba(255,255,255,0.72); line-height: 1.7; max-width: 560px; margin: 0 auto 36px; opacity: 0; animation: fadeUp .9s .7s forwards; }
        .hero-btns { display: flex; gap: 16px; justify-content: center; flex-wrap: wrap; opacity: 0; animation: fadeUp .9s .9s forwards; }
        .btn-primary { background: var(--gold); color: var(--ink); padding: 16px 40px; font-size: 14px; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; text-decoration: none; border: none; cursor: pointer; transition: background .3s, transform .2s, box-shadow .3s; display: inline-block; }
        .btn-primary:hover { background: var(--gold2); transform: translateY(-2px); box-shadow: 0 12px 40px rgba(201,168,76,0.35); }
        .btn-outline { background: transparent; color: white; padding: 15px 40px; font-size: 14px; font-weight: 500; letter-spacing: 2px; text-transform: uppercase; text-decoration: none; border: 1.5px solid rgba(255,255,255,0.45); cursor: pointer; transition: border-color .3s, background .3s, transform .2s; display: inline-block; }
        .btn-outline:hover { border-color: white; background: rgba(255,255,255,0.08); transform: translateY(-2px); }

        /* Maquette from aubg-maquette.html */
        .scene-wrapper { position: relative; width: 100%; max-width: 1100px; margin: 40px auto 0; perspective: 1800px; perspective-origin: 50% 30%; background: var(--dark); padding: 60px 0; }
        .building { position: relative; width: 700px; margin: 0 auto; transform-style: preserve-3d; transform: rotateX(18deg) rotateY(-12deg); transition: transform 0.8s cubic-bezier(0.23, 1, 0.32, 1); cursor: grab; }
        .building:active { cursor: grabbing; }
        .ground { position: absolute; bottom: -60px; left: -120px; right: -120px; height: 60px; background: linear-gradient(to bottom, #1C1C1C, #111); transform: rotateX(90deg); transform-origin: bottom; border: 1px solid rgba(201,168,76,0.15); }
        .ground-shadow { position: absolute; bottom: -120px; left: -60px; right: -60px; height: 60px; background: radial-gradient(ellipse 80% 100% at 50% 0%, rgba(0,0,0,0.6) 0%, transparent 100%); transform: rotateX(90deg); transform-origin: bottom; }
        .floor-stack { display: flex; flex-direction: column-reverse; align-items: stretch; gap: 0; }
        .floor { position: relative; border-top: 2px solid rgba(201,168,76,0.35); transition: all 0.3s ease; cursor: pointer; overflow: visible; }
        .floor:hover { z-index: 10; }
        .floor-face { display: flex; align-items: stretch; min-height: 90px; }
        .floor::after { content: ''; position: absolute; top: 0; right: -18px; width: 18px; height: 100%; background: linear-gradient(to bottom, rgba(0,0,0,0.7), rgba(0,0,0,0.5)); transform: skewY(-45deg); transform-origin: left top; border-right: 1px solid rgba(201,168,76,0.1); }
        .floor::before { content: ''; position: absolute; top: -14px; right: -18px; left: 0; height: 14px; background: linear-gradient(to right, rgba(201,168,76,0.15), rgba(201,168,76,0.05)); transform: skewX(-45deg); transform-origin: left bottom; border-top: 1px solid rgba(201,168,76,0.2); }
        .floor-label { width: 180px; min-width: 180px; display: flex; flex-direction: column; justify-content: center; padding: 14px 18px; border-right: 1px solid rgba(201,168,76,0.2); background: rgba(0,0,0,0.3); }
        .floor-number { font-family: 'Space Mono', monospace; font-size: 9px; letter-spacing: 3px; color: var(--gold); margin-bottom: 4px; opacity: 0.7; }
        .floor-name { font-family: 'Playfair Display', serif; font-size: 13px; font-weight: 700; color: var(--cream); line-height: 1.2; }
        .floor-sub { font-size: 10px; color: rgba(250,246,237,0.4); margin-top: 3px; font-family: 'Space Mono', monospace; letter-spacing: 1px; }
        .floor-windows { flex: 1; display: flex; align-items: center; padding: 12px 20px; gap: 10px; flex-wrap: wrap; }
        .window { width: 32px; height: 44px; border: 1px solid rgba(201,168,76,0.25); border-radius: 1px 1px 12px 12px; position: relative; overflow: hidden; flex-shrink: 0; transition: all 0.3s ease; }
        .window::before { content: ''; position: absolute; inset: 0; background: linear-gradient(135deg, rgba(74,144,184,0.4) 0%, rgba(40,80,120,0.6) 100%); transition: background 0.3s ease; }
        .window.lit::before { background: linear-gradient(135deg, rgba(201,168,76,0.5) 0%, rgba(232,204,128,0.7) 100%); box-shadow: 0 0 8px rgba(201,168,76,0.4); }
        .window::after { content: ''; position: absolute; top: 0; left: 50%; width: 1px; height: 100%; background: rgba(201,168,76,0.2); }
        .floor-icon { font-size: 28px; margin-left: auto; opacity: 0.7; transition: opacity 0.3s; padding-right: 16px; }
        .floor:hover .floor-icon { opacity: 1; }
        .floor:hover .window::before { background: linear-gradient(135deg, rgba(201,168,76,0.3) 0%, rgba(232,204,128,0.5) 100%); }
        .floor-0 { background: linear-gradient(to right, #1A1A0D, #141410); }
        .floor-1 { background: linear-gradient(to right, #0D1A14, #0A1510); }
        .floor-2 { background: linear-gradient(to right, #1A0D0D, #150A0A); }
        .floor-3 { background: linear-gradient(to right, #0D0D1A, #0A0A15); }
        .floor-4 { background: linear-gradient(to right, #1A140D, #15100A); }
        .floor-5 { background: linear-gradient(to right, #0D1A1A, #0A1515); }
        .floor-6 { background: linear-gradient(to right, #1A1A1A, #111); }
        .floor-7 { background: linear-gradient(to right, #141A0D, #101508); }
        .floor-8 { background: linear-gradient(to right, #1A0D1A, #150A15); }
        .roof { position: relative; background: linear-gradient(135deg, var(--dark-3), var(--dark-2)); border-top: 3px solid var(--gold); display: flex; align-items: center; justify-content: center; padding: 20px; gap: 20px; }
        .roof::after { content: ''; position: absolute; top: -3px; right: -22px; width: 22px; height: calc(100% + 3px); background: linear-gradient(to right, rgba(0,0,0,0.8), rgba(0,0,0,0.4)); transform: skewY(-45deg); transform-origin: left top; border-right: 1px solid rgba(201,168,76,0.2); border-top: 1px solid rgba(201,168,76,0.3); }
        .roof::before { content: ''; position: absolute; top: -18px; right: -22px; left: 0; height: 18px; background: linear-gradient(to right, var(--gold-dark), rgba(139,105,20,0.3)); transform: skewX(-45deg); transform-origin: left bottom; border-top: 2px solid var(--gold); }
        .roof-logo { font-family: 'Playfair Display', serif; font-size: 22px; font-weight: 900; color: var(--gold); letter-spacing: 4px; }
        .roof-tagline { font-family: 'Space Mono', monospace; font-size: 9px; color: rgba(250,246,237,0.5); letter-spacing: 3px; text-transform: uppercase; }
        .antenna { position: absolute; top: -50px; right: 80px; width: 2px; height: 50px; background: linear-gradient(to top, var(--gold), transparent); }
        .antenna-light { position: absolute; top: -6px; left: -4px; width: 10px; height: 10px; border-radius: 50%; background: var(--red); box-shadow: 0 0 8px var(--red); animation: blink 2s ease-in-out infinite; }
        @keyframes blink { 0%,100%{opacity:1} 50%{opacity:0.2} }
        .info-panel { position: fixed; top: 50%; right: 30px; transform: translateY(-50%); width: 280px; background: rgba(13,13,13,0.95); border: 1px solid rgba(201,168,76,0.3); padding: 24px; opacity: 0; pointer-events: none; transition: opacity 0.3s ease; z-index: 100; backdrop-filter: blur(10px); }
        .info-panel.active { opacity: 1; pointer-events: auto; }
        .info-panel-name { font-family: 'Playfair Display', serif; font-size: 20px; font-weight: 700; color: var(--gold); margin-bottom: 12px; line-height: 1.2; }
        .info-panel-desc { font-size: 12px; line-height: 1.7; color: rgba(250,246,237,0.7); margin-bottom: 14px; }
        .info-panel-services { list-style: none; display: flex; flex-direction: column; gap: 6px; }
        .info-panel-services li { font-family: 'Space Mono', monospace; font-size: 10px; color: rgba(250,246,237,0.5); padding-left: 14px; position: relative; letter-spacing: 0.5px; }
        .info-panel-services li::before { content: '▸'; position: absolute; left: 0; color: var(--gold); }
        .info-close { position: absolute; top: 12px; right: 14px; background: none; border: none; color: rgba(250,246,237,0.4); font-size: 18px; cursor: pointer; transition: color 0.2s; }
        .info-close:hover { color: var(--gold); }

        /* Business Plan Sections */
        .section { padding: 120px 0; background: var(--cream); }
        .container { max-width: 1280px; margin: 0 auto; padding: 0 48px; }
        .section-tag { display: inline-flex; align-items: center; gap: 14px; font-size: 10px; font-weight: 600; letter-spacing: 5px; text-transform: uppercase; color: var(--gold3); margin-bottom: 20px; }
        .section-tag::before { content:''; width:32px; height:1px; background:var(--gold); }
        .section-h2 { font-family: 'Playfair Display', serif; font-size: clamp(38px,5vw,68px); font-weight: 900; color: var(--ink); line-height: 1.05; margin-bottom: 20px; }
        .section-h2 em { color: var(--gold); font-style: italic; }
        .section-lead { font-size: clamp(15px,1.5vw,19px); font-weight: 300; color: rgba(14,10,6,0.58); line-height: 1.75; max-width: 540px; }

        /* Stats from website.html and business plan */
        .stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 32px; }
        .stat-cell { text-align: center; }
        .stat-num { font-family: 'Playfair Display', serif; font-size: 48px; font-weight: 900; color: var(--gold); display: block; }
        .stat-label { font-size: 14px; font-weight: 600; text-transform: uppercase; letter-spacing: 2px; color: var(--ink); margin: 8px 0; }
        .stat-desc { font-size: 13px; color: rgba(14,10,6,0.6); line-height: 1.6; }

        /* Footer from website.html */
        footer { background: var(--ink); color: rgba(255,255,255,0.75); padding: 80px 0 40px; }
        .footer-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 48px; }
        .footer-brand { display: flex; flex-direction: column; gap: 16px; }
        .logo { font-family: 'Playfair Display', serif; font-size: 32px; font-weight: 900; color: var(--gold); }
        .logo-sub { font-size: 11px; letter-spacing: 4px; text-transform: uppercase; color: var(--gold); }
        .footer-arabic { font-family: 'Noto Naskh Arabic', serif; font-size: 14px; color: rgba(255,255,255,0.5); direction: rtl; }
        .footer-col h4 { font-family: 'Playfair Display', serif; font-size: 18px; font-weight: 700; color: white; margin-bottom: 16px; }
        .footer-col ul { list-style: none; display: flex; flex-direction: column; gap: 8px; }
        .footer-col a { color: rgba(255,255,255,0.75); text-decoration: none; font-size: 13px; transition: color .2s; }
        .footer-col a:hover { color: white; }
        .footer-bottom { display: flex; justify-content: space-between; align-items: center; margin-top: 48px; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 24px; }
        .footer-social { display: flex; gap: 16px; }
        .social-link { color: rgba(255,255,255,0.5); text-decoration: none; font-size: 14px; transition: color .2s; }
        .social-link:hover { color: var(--gold); }

        /* Animations */
        @keyframes fadeUp { 0% { opacity: 0; transform: translateY(20px); } 100% { opacity: 1; transform: translateY(0); } }
        @keyframes fadeIn { 0% { opacity: 0; } 100% { opacity: 1; } }

        @media (max-width: 800px) {
            .building { width: 100%; max-width: 480px; transform: rotateX(10deg) rotateY(-6deg); }
            .info-panel { right: 10px; width: 240px; }
            .floor-label { width: 130px; min-width: 130px; }
            .floor-icon { display: none; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .footer-grid { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</head>
<body>
    <div id="cursor"></div>
    <div id="cursor-ring"></div>

    <!-- Navigation -->
    <nav id="nav">
        <a href="#" class="nav-logo">
            <div class="nav-logo-wrap">
                <span>Hub Créatif</span>
                AUBG
            </div>
        </a>
        <ul class="nav-links">
            <li><a href="#univers">Univers</a></li>
            <li><a href="#maquette">Maquette</a></li>
            <li><a href="#business-plan">Business Plan</a></li>
            <li><a href="#stats">Stats</a></li>
            <li><a href="#" class="nav-cta">Contact</a></li>
        </ul>
    </nav>

    <!-- Hero -->
    <section id="hero">
        <div class="hero-slides">
            <div class="hero-slide active">
                <div class="hero-bg"></div>
            </div>
            <!-- Add more slides as needed -->
        </div>
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <div class="hero-eyebrow">Algeria Universal Studios</div>
            <h1 class="hero-title">AUBG <em>Hub Créatif</em> <span class="arabic-sub">مركز الإنتاج السمعي البصري والذكاء الاصطناعي</span></h1>
            <p class="hero-desc">Le premier hub créatif intégré d'Algérie : production audiovisuelle, IA, formation numérique et plus. Alger mérite son Hollywood.</p>
            <div class="hero-btns">
                <a href="#maquette" class="btn-primary">Découvrir la Maquette</a>
                <a href="#business-plan" class="btn-outline">Voir le Business Plan</a>
            </div>
        </div>
    </section>

    <!-- Univers Section from website.html -->
    <section id="univers" class="section">
        <div class="container">
            <div class="section-tag">Univers</div>
            <h2 class="section-h2">Découvrez notre <em>Univers Créatif</em></h2>
            <p class="section-lead">AUBG est un écosystème complet fusionnant art, technologie et entrepreneuriat pour l'Algérie de demain.</p>
            <div class="univers-grid">
                <!-- Cards from website.html -->
                <div class="ucard">
                    <div class="ucard-bg" style="background: #000;"></div>
                    <div class="ucard-overlay"></div>
                    <div class="ucard-body">
                        <span class="ucard-icon">🎬</span>
                        <h3 class="ucard-name">Cinéma & Postprod</h3>
                        <span class="ucard-sub">Production Cinématique</span>
                        <p class="ucard-desc">Développement de scénarios, tournage, montage et VFX pour films algériens.</p>
                        <a href="#" class="ucard-arrow">En savoir plus</a>
                    </div>
                </div>
                <!-- Add more ucards based on business plan poles -->
                <div class="ucard">
                    <div class="ucard-bg" style="background: #000;"></div>
                    <div class="ucard-overlay"></div>
                    <div class="ucard-body">
                        <span class="ucard-icon">🤖</span>
                        <h3 class="ucard-name">Formation IA</h3>
                        <span class="ucard-sub">Académie Numérique</span>
                        <p class="ucard-desc">Certifications en IA appliquée aux métiers créatifs et marketing digital.</p>
                        <a href="#" class="ucard-arrow">En savoir plus</a>
                    </div>
                </div>
                <!-- Continue for other poles: Music, Podcast, etc. -->
            </div>
        </div>
    </section>

    <!-- Maquette Section -->
    <section id="maquette" class="section" style="background: var(--dark); color: var(--cream);">
        <div class="container">
            <div class="section-tag">Maquette</div>
            <h2 class="section-h2">Simulation du <em>Bâtiment AUBG</em></h2>
            <p class="section-lead">Explorez notre maquette interactive représentant les 9 pôles créatifs sur 9 étages.</p>
        </div>
        <div class="scene-wrapper">
            <div class="building" id="building">
                <div class="roof">
                    <div class="antenna">
                        <div class="antenna-light"></div>
                    </div>
                    <div>
                        <div class="roof-logo">AUBG</div>
                        <div class="roof-tagline">Algeria Universal Studios</div>
                    </div>
                </div>
                <div class="floor-stack" id="floorStack"></div>
                <div class="ground"></div>
                <div class="ground-shadow"></div>
            </div>
        </div>
        <div class="info-panel" id="infoPanel">
            <button class="info-close" id="infoClose">✕</button>
            <div class="info-panel-name" id="panelName"></div>
            <div class="info-panel-desc" id="panelDesc"></div>
            <ul class="info-panel-services" id="panelServices"></ul>
        </div>
    </section>

    <!-- Business Plan Section -->
    <section id="business-plan" class="section">
        <div class="container">
            <div class="section-tag">Business Plan</div>
            <h2 class="section-h2">Plan d'Affaires <em>FGAR 2025</em></h2>
            <p class="section-lead">Détails du projet, financement et projections sur 7 ans (2025–2032).</p>
            <div class="bp-content">
                <h3>Résumé Exécutif</h3>
                <p>AUBG est un hub créatif multidisciplinaire aligné sur la stratégie nationale de transformation numérique. Financement : Apport 12.5M DA, Crédit 50M DA.</p>
                <!-- Summarize sections from docx -->
                <h3>Offre de Services</h3>
                <ul>
                    <li>Pôle E-Commerce & Marketing Digital</li>
                    <li>Pôle Théâtre & Arts Vivants</li>
                    <li>Pôle Production Musicale</li>
                    <li>Pôle Formation IA & Digital</li>
                    <!-- Add all from business plan -->
                </ul>
                <h3>Plan Financier</h3>
                <p>Investissement total Phase 1 : 62.5M DA. Objectifs : 50+ emplois, 200+ apprenants/an.</p>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section id="stats" class="section">
        <div class="container">
            <div class="section-tag">Stats</div>
            <h2 class="section-h2">Nos <em>Chiffres Clés</em></h2>
            <div class="stats-grid">
                <div class="stat-cell">
                    <span class="stat-num">9</span>
                    <span class="stat-label">Pôles Créatifs</span>
                    <p class="stat-desc">Sous un même toit à Alger</p>
                </div>
                <div class="stat-cell">
                    <span class="stat-num">50</span>
                    <span class="stat-label">Emplois Directs</span>
                    <p class="stat-desc">Créés dès le lancement</p>
                </div>
                <div class="stat-cell">
                    <span class="stat-num">200</span>
                    <span class="stat-label">Apprenants / An</span>
                    <p class="stat-desc">Certifications internationales</p>
                </div>
                <div class="stat-cell">
                    <span class="stat-num">62</span>
                    <span class="stat-label">Millions DA</span>
                    <p class="stat-desc">Investissement total FGAR</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div class="footer-brand">
                    <div class="logo">AUBG</div>
                    <div class="logo-sub">Algeria Universal Business Global</div>
                    <p>Hub audiovisuel, production IA et académie du numérique — Alger, Algérie.</p>
                    <div class="footer-arabic">مركز الإنتاج السمعي البصري والذكاء الاصطناعي</div>
                </div>
                <div class="footer-col">
                    <h4>Nos Pôles</h4>
                    <ul>
                        <li><a href="#">Cinéma & Postprod</a></li>
                        <li><a href="#">Studios Musicaux</a></li>
                        <li><a href="#">Formation IA</a></li>
                        <li><a href="#">Studios Podcast</a></li>
                        <li><a href="#">Théâtre & Arts</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h4>Services</h4>
                    <ul>
                        <li><a href="#">Location Studios</a></li>
                        <li><a href="#">Coworking</a></li>
                        <li><a href="#">Costumerie</a></li>
                        <li><a href="#">E-Commerce</a></li>
                        <li><a href="#">Événementiel</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h4>FGAR 2025</h4>
                    <ul>
                        <li><a href="#">Dossier complet</a></li>
                        <li><a href="#">Plan financier</a></li>
                        <li><a href="#">Phases du projet</a></li>
                        <li><a href="#">Contact investisseurs</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>© 2025 AUBG — Algeria Universal Business Global · Alger, Algérie</p>
                <div class="footer-social">
                    <a href="#" class="social-link">in</a>
                    <a href="#" class="social-link">ig</a>
                    <a href="#" class="social-link">yt</a>
                    <a href="#" class="social-link">fb</a>
                </div>
            </div>
        </div>
    </footer>

    <script>
        // Cursor animation from website.html
        const cursor = document.getElementById('cursor');
        const ring = document.getElementById('cursor-ring');
        let mx=0,my=0,rx=0,ry=0;
        document.addEventListener('mousemove', e => { mx=e.clientX; my=e.clientY; });
        function animCursor(){
            cursor.style.left = mx+'px'; cursor.style.top = my+'px';
            rx += (mx-rx)*0.12; ry += (my-ry)*0.12;
            ring.style.left = rx+'px'; ring.style.top = ry+'px';
            requestAnimationFrame(animCursor);
        }
        animCursor();

        // Nav scroll
        window.addEventListener('scroll', () => {
            document.getElementById('nav').classList.toggle('scrolled', window.scrollY > 60);
        });

        // Hero slideshow placeholder
        // Add code if needed

        // Maquette script from aubg-maquette.html
        const floors = [
            { id: 0, label: 'Rez-de-chaussée', name: 'Café des Artistes', sub: 'WORKSPACES CRÉATIFS', icon: '☕', windows: 8, litWindows: [1,3,6], desc: 'Espace de coworking inspirant modèle « café des artistes » — un lieu de vie culturelle unique et fédérateur.', services: ['Coworking modulable (heure/jour/mois)', 'Cafétéria & salle de réunion', 'Résidences d\'artistes', 'Événements networking & showcases', 'Espace d\'exposition visuelle'] },
            { id: 1, label: 'Étage 1', name: 'Costumerie & Scénographie', sub: 'ATELIER DE CRÉATION', icon: '🎭', windows: 6, litWindows: [0,2,5], desc: 'Pôle unique en Algérie : création et confection de costumes pour le théâtre, le cinéma, l\'opéra et l\'événementiel.', services: ['Costumes sur mesure (théâtre, cinéma)', 'Location de costumes professionnels', 'Direction artistique & cohérence visuelle', 'Costumes d\'époque et de fantaisie', 'Formation en costumerie & scénographie'] },
            // Add all 9 floors from aubg-maquette.html and business plan
            { id: 8, label: 'Étage 8', name: 'E-Commerce & Marketing', sub: 'STRATÉGIE DIGITALE', icon: '🛒', windows: 7, litWindows: [1,3,5], desc: 'Accompagnement complet pour la transformation numérique du commerce algérien — boutiques, contenus et stratégie.', services: ['Création & gestion boutiques en ligne', 'Contenus visuels & vidéo produit', 'Audit & conseil stratégie digitale', 'Formation e-commerce & dropshipping', 'Présence marketplaces & réseaux'] }
        ];

        const stack = document.getElementById('floorStack');
        const infoPanel = document.getElementById('infoPanel');
        const panelName = document.getElementById('panelName');
        const panelDesc = document.getElementById('panelDesc');
        const panelServices = document.getElementById('panelServices');

        floors.forEach((f, idx) => {
            const div = document.createElement('div');
            div.className = `floor floor-${f.id}`;
            div.setAttribute('data-id', f.id);

            let windowsHTML = '';
            for (let i = 0; i < f.windows; i++) {
                const lit = f.litWindows.includes(i) ? ' lit' : '';
                windowsHTML += `<div class="window${lit}"></div>`;
            }

            div.innerHTML = `
                <div class="floor-face">
                    <div class="floor-label">
                        <div class="floor-number">${f.label.toUpperCase()}</div>
                        <div class="floor-name">${f.name}</div>
                        <div class="floor-sub">${f.sub}</div>
                    </div>
                    <div class="floor-windows">${windowsHTML}</div>
                    <div class="floor-icon">${f.icon}</div>
                </div>
            `;

            div.addEventListener('click', () => {
                panelName.textContent = f.icon + ' ' + f.name;
                panelDesc.textContent = f.desc;
                panelServices.innerHTML = f.services.map(s => `<li>${s}</li>`).join('');
                infoPanel.classList.add('active');
            });

            stack.appendChild(div);
        });

        document.getElementById('infoClose').addEventListener('click', () => {
            infoPanel.classList.remove('active');
        });

        // Drag to rotate
        const building = document.getElementById('building');
        let isDragging = false;
        let startX, startY, rotX = 18, rotY = -12;

        building.addEventListener('mousedown', e => {
            isDragging = true;
            startX = e.clientX;
            startY = e.clientY;
            e.preventDefault();
        });
        window.addEventListener('mousemove', e => {
            if (!isDragging) return;
            const dx = e.clientX - startX;
            const dy = e.clientY - startY;
            rotY = Math.max(-40, Math.min(40, rotY + dx * 0.4));
            rotX = Math.max(5, Math.min(35, rotX - dy * 0.3));
            building.style.transform = `rotateX(${rotX}deg) rotateY(${rotY}deg)`;
            startX = e.clientX;
            startY = e.clientY;
        });
        window.addEventListener('mouseup', () => { isDragging = false; });

        // Touch support
        building.addEventListener('touchstart', e => {
            isDragging = true;
            startX = e.touches[0].clientX;
            startY = e.touches[0].clientY;
        }, { passive: true });
        window.addEventListener('touchmove', e => {
            if (!isDragging) return;
            const dx = e.touches[0].clientX - startX;
            const dy = e.touches[0].clientY - startY;
            rotY = Math.max(-40, Math.min(40, rotY + dx * 0.4));
            rotX = Math.max(5, Math.min(35, rotX - dy * 0.3));
            building.style.transform = `rotateX(${rotX}deg) rotateY(${rotY}deg)`;
            startX = e.touches[0].clientX;
            startY = e.touches[0].clientY;
        }, { passive: true });
        window.addEventListener('touchend', () => { isDragging = false; });

        // Auto-animate windows
        setInterval(() => {
            document.querySelectorAll('.window').forEach(w => {
                if (Math.random() < 0.04) w.classList.toggle('lit');
            });
        }, 1800);
    </script>
</body>
</html>
```
