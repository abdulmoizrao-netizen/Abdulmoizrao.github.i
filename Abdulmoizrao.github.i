<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Abdul Moiz Rao – SEO Specialist</title>
  <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet"/>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg: #0a0a0f;
      --surface: #13131a;
      --border: #1e1e2e;
      --accent: #00e5a0;
      --accent2: #0057ff;
      --text: #e8e8f0;
      --muted: #6b6b80;
      --card: #0f0f18;
    }

    html { scroll-behavior: smooth; }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'DM Sans', sans-serif;
      font-weight: 300;
      line-height: 1.7;
      overflow-x: hidden;
    }

    /* NOISE OVERLAY */
    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
      pointer-events: none;
      z-index: 9999;
      opacity: 0.4;
    }

    /* GLOW BG */
    .bg-glow {
      position: fixed;
      top: -200px;
      left: -200px;
      width: 600px;
      height: 600px;
      background: radial-gradient(circle, rgba(0,229,160,0.07) 0%, transparent 70%);
      pointer-events: none;
      z-index: 0;
      animation: floatGlow 8s ease-in-out infinite alternate;
    }
    .bg-glow2 {
      position: fixed;
      bottom: -200px;
      right: -200px;
      width: 500px;
      height: 500px;
      background: radial-gradient(circle, rgba(0,87,255,0.07) 0%, transparent 70%);
      pointer-events: none;
      z-index: 0;
    }
    @keyframes floatGlow {
      from { transform: translate(0,0); }
      to { transform: translate(60px, 40px); }
    }

    /* NAV */
    nav {
      position: fixed;
      top: 0; left: 0; right: 0;
      z-index: 100;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1.2rem 5vw;
      background: rgba(10,10,15,0.85);
      backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border);
    }
    .nav-logo {
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: 1.1rem;
      color: var(--accent);
      letter-spacing: -0.02em;
    }
    .nav-links { display: flex; gap: 2rem; }
    .nav-links a {
      color: var(--muted);
      text-decoration: none;
      font-size: 0.85rem;
      letter-spacing: 0.05em;
      text-transform: uppercase;
      transition: color 0.2s;
    }
    .nav-links a:hover { color: var(--accent); }

    /* HERO */
    .hero {
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 8rem 5vw 4rem;
      position: relative;
      z-index: 1;
    }
    .hero-tag {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      background: rgba(0,229,160,0.08);
      border: 1px solid rgba(0,229,160,0.2);
      color: var(--accent);
      font-size: 0.75rem;
      letter-spacing: 0.1em;
      text-transform: uppercase;
      padding: 0.4rem 0.9rem;
      border-radius: 100px;
      margin-bottom: 2rem;
      width: fit-content;
      animation: fadeUp 0.6s ease both;
    }
    .hero-tag::before {
      content: '';
      width: 6px; height: 6px;
      background: var(--accent);
      border-radius: 50%;
      animation: pulse 2s infinite;
    }
    @keyframes pulse {
      0%,100% { opacity: 1; transform: scale(1); }
      50% { opacity: 0.4; transform: scale(0.8); }
    }
    .hero h1 {
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: clamp(3rem, 8vw, 7rem);
      line-height: 1;
      letter-spacing: -0.04em;
      animation: fadeUp 0.6s 0.1s ease both;
    }
    .hero h1 span { color: var(--accent); }
    .hero-sub {
      font-size: clamp(1rem, 2.5vw, 1.3rem);
      color: var(--muted);
      margin-top: 1.5rem;
      max-width: 540px;
      animation: fadeUp 0.6s 0.2s ease both;
    }
    .hero-cta {
      margin-top: 2.5rem;
      display: flex;
      gap: 1rem;
      flex-wrap: wrap;
      animation: fadeUp 0.6s 0.3s ease both;
    }
    .btn {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      padding: 0.85rem 2rem;
      border-radius: 8px;
      font-size: 0.9rem;
      font-weight: 500;
      text-decoration: none;
      cursor: pointer;
      transition: all 0.2s;
      border: none;
    }
    .btn-primary {
      background: var(--accent);
      color: #0a0a0f;
      font-weight: 700;
    }
    .btn-primary:hover { background: #00ffb3; transform: translateY(-2px); }
    .btn-outline {
      background: transparent;
      color: var(--text);
      border: 1px solid var(--border);
    }
    .btn-outline:hover { border-color: var(--accent); color: var(--accent); transform: translateY(-2px); }

    .hero-stats {
      display: flex;
      gap: 3rem;
      margin-top: 4rem;
      flex-wrap: wrap;
      animation: fadeUp 0.6s 0.4s ease both;
    }
    .stat-item { }
    .stat-num {
      font-family: 'Syne', sans-serif;
      font-size: 2.2rem;
      font-weight: 800;
      color: var(--accent);
      line-height: 1;
    }
    .stat-label { font-size: 0.8rem; color: var(--muted); margin-top: 0.25rem; text-transform: uppercase; letter-spacing: 0.05em; }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(24px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* SECTIONS */
    section { padding: 6rem 5vw; position: relative; z-index: 1; }
    .section-label {
      font-size: 0.75rem;
      letter-spacing: 0.15em;
      text-transform: uppercase;
      color: var(--accent);
      margin-bottom: 0.75rem;
    }
    .section-title {
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: clamp(2rem, 4vw, 3rem);
      letter-spacing: -0.03em;
      line-height: 1.1;
      margin-bottom: 3rem;
    }
    .divider {
      border: none;
      border-top: 1px solid var(--border);
      margin: 0;
    }

    /* SKILLS */
    .skills-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 1px;
      background: var(--border);
      border: 1px solid var(--border);
      border-radius: 12px;
      overflow: hidden;
    }
    .skill-card {
      background: var(--card);
      padding: 2rem;
      transition: background 0.2s;
    }
    .skill-card:hover { background: var(--surface); }
    .skill-icon {
      font-size: 1.8rem;
      margin-bottom: 1rem;
    }
    .skill-name {
      font-family: 'Syne', sans-serif;
      font-weight: 700;
      font-size: 1rem;
      margin-bottom: 0.5rem;
    }
    .skill-desc { font-size: 0.85rem; color: var(--muted); }

    /* EXPERIENCE */
    .exp-list { display: flex; flex-direction: column; gap: 1.5rem; }
    .exp-card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 2rem;
      display: grid;
      grid-template-columns: 1fr auto;
      gap: 1rem;
      transition: border-color 0.2s, transform 0.2s;
    }
    .exp-card:hover { border-color: var(--accent); transform: translateX(4px); }
    .exp-role {
      font-family: 'Syne', sans-serif;
      font-weight: 700;
      font-size: 1.1rem;
      margin-bottom: 0.25rem;
    }
    .exp-company { color: var(--accent); font-size: 0.9rem; margin-bottom: 0.75rem; }
    .exp-desc { font-size: 0.85rem; color: var(--muted); line-height: 1.6; }
    .exp-date {
      font-size: 0.78rem;
      color: var(--muted);
      text-align: right;
      white-space: nowrap;
      padding-top: 0.25rem;
    }

    /* PROJECTS */
    .projects-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 1.5rem;
    }
    .project-card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 2rem;
      transition: border-color 0.2s, transform 0.2s;
      position: relative;
      overflow: hidden;
    }
    .project-card::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 2px;
      background: linear-gradient(90deg, var(--accent), var(--accent2));
      transform: scaleX(0);
      transform-origin: left;
      transition: transform 0.3s;
    }
    .project-card:hover::before { transform: scaleX(1); }
    .project-card:hover { border-color: rgba(0,229,160,0.3); transform: translateY(-4px); }
    .project-tag {
      display: inline-block;
      background: rgba(0,229,160,0.1);
      color: var(--accent);
      font-size: 0.72rem;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      padding: 0.2rem 0.6rem;
      border-radius: 4px;
      margin-bottom: 1rem;
    }
    .project-title {
      font-family: 'Syne', sans-serif;
      font-weight: 700;
      font-size: 1.05rem;
      margin-bottom: 0.75rem;
    }
    .project-desc { font-size: 0.85rem; color: var(--muted); line-height: 1.6; }
    .project-result {
      margin-top: 1.25rem;
      font-size: 0.82rem;
      color: var(--accent);
      font-weight: 500;
    }

    /* TOOLS */
    .tools-wrap {
      display: flex;
      flex-wrap: wrap;
      gap: 0.75rem;
    }
    .tool-badge {
      background: var(--surface);
      border: 1px solid var(--border);
      color: var(--text);
      padding: 0.5rem 1.1rem;
      border-radius: 100px;
      font-size: 0.82rem;
      transition: all 0.2s;
    }
    .tool-badge:hover { border-color: var(--accent); color: var(--accent); background: rgba(0,229,160,0.05); }

    /* CONTACT */
    .contact-box {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 3rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 2rem;
      flex-wrap: wrap;
    }
    .contact-box h3 {
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: clamp(1.5rem, 3vw, 2.2rem);
      letter-spacing: -0.03em;
    }
    .contact-box h3 span { color: var(--accent); }
    .contact-links { display: flex; gap: 1rem; flex-wrap: wrap; }

    /* FOOTER */
    footer {
      text-align: center;
      padding: 2rem;
      color: var(--muted);
      font-size: 0.8rem;
      border-top: 1px solid var(--border);
      position: relative;
      z-index: 1;
    }
  </style>
</head>
<body>

<div class="bg-glow"></div>
<div class="bg-glow2"></div>

<!-- NAV -->
<nav>
  <div class="nav-logo">AMR.</div>
  <div class="nav-links">
    <a href="#skills">Skills</a>
    <a href="#experience">Experience</a>
    <a href="#projects">Projects</a>
    <a href="#contact">Contact</a>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-tag">Available for opportunities</div>
  <h1>Abdul<br/><span>Moiz Rao</span></h1>
  <p class="hero-sub">SEO Specialist with 2.5+ years of experience driving organic growth in competitive markets — Saudi Arabia & beyond.</p>
  <div class="hero-cta">
    <a href="#projects" class="btn btn-primary">View My Work</a>
    <a href="#contact" class="btn btn-outline">Get In Touch</a>
  </div>
  <div class="hero-stats">
    <div class="stat-item">
      <div class="stat-num">2.5+</div>
      <div class="stat-label">Years Experience</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">16K+</div>
      <div class="stat-label">LinkedIn Network</div>
    </div>
    <div class="stat-item">
      <div class="stat-num">KSA</div>
      <div class="stat-label">Market Focus</div>
    </div>
  </div>
</section>

<hr class="divider"/>

<!-- SKILLS -->
<section id="skills">
  <p class="section-label">What I Do</p>
  <h2 class="section-title">Core Skills</h2>
  <div class="skills-grid">
    <div class="skill-card">
      <div class="skill-icon">🔍</div>
      <div class="skill-name">Technical SEO</div>
      <div class="skill-desc">Site audits, crawlability, Core Web Vitals, indexation fixes, and schema markup.</div>
    </div>
    <div class="skill-card">
      <div class="skill-icon">🔑</div>
      <div class="skill-name">Keyword Research</div>
      <div class="skill-desc">In-depth keyword analysis with city-specific and market-tailored targeting strategies.</div>
    </div>
    <div class="skill-card">
      <div class="skill-icon">📄</div>
      <div class="skill-name">On-Page SEO</div>
      <div class="skill-desc">Meta optimization, content structuring, internal linking, and location page strategies.</div>
    </div>
    <div class="skill-card">
      <div class="skill-icon">🔗</div>
      <div class="skill-name">Off-Page & Link Building</div>
      <div class="skill-desc">Authority building through quality backlinks, citations, and digital PR outreach.</div>
    </div>
    <div class="skill-card">
      <div class="skill-icon">🌍</div>
      <div class="skill-name">Local SEO</div>
      <div class="skill-desc">GBP optimization and geo-targeted campaigns for Saudi Arabia market (Riyadh, Jeddah, Dammam).</div>
    </div>
    <div class="skill-card">
      <div class="skill-icon">▶️</div>
      <div class="skill-name">YouTube SEO</div>
      <div class="skill-desc">Video optimization using TubeBuddy & VidIQ — titles, tags, thumbnails, watch time & CTR.</div>
    </div>
  </div>
</section>

<hr class="divider"/>

<!-- EXPERIENCE -->
<section id="experience">
  <p class="section-label">My Journey</p>
  <h2 class="section-title">Work Experience</h2>
  <div class="exp-list">
    <div class="exp-card">
      <div>
        <div class="exp-role">SEO Specialist</div>
        <div class="exp-company">Fast Digital Service KSA</div>
        <div class="exp-desc">Led SEO strategies for multiple clients in the Saudi Arabia market. Conducted comprehensive site audits, developed keyword strategies, and executed on-page and technical SEO improvements to drive organic growth.</div>
      </div>
      <div class="exp-date">2022 – 2024</div>
    </div>
    <div class="exp-card">
      <div>
        <div class="exp-role">Freelance SEO Consultant</div>
        <div class="exp-company">Independent</div>
        <div class="exp-desc">Provided SEO consulting services to businesses across various industries. Delivered full SEO audits, content strategies, and keyword research reports with measurable outcomes.</div>
      </div>
      <div class="exp-date">2022 – Present</div>
    </div>
  </div>
</section>

<hr class="divider"/>

<!-- PROJECTS -->
<section id="projects">
  <p class="section-label">Case Studies</p>
  <h2 class="section-title">Featured Projects</h2>
  <div class="projects-grid">
    <div class="project-card">
      <span class="project-tag">Technical SEO Audit</span>
      <div class="project-title">Qimah Security Guard Services</div>
      <div class="project-desc">Performed a full SEO audit for qimahsecurity.net, a Saudi-based security company. Identified 40+ critical issues across technical, on-page, and off-page pillars with a detailed action plan.</div>
      <div class="project-result">📊 Audit Score: 42/100 → Roadmap to 80+</div>
    </div>
    <div class="project-card">
      <span class="project-tag">Local SEO Strategy</span>
      <div class="project-title">Saudi Arabia Location Pages</div>
      <div class="project-desc">Developed a geo-targeted location page strategy for Riyadh, Jeddah, and Dammam. Created city-specific keyword clusters to capture high-intent local search traffic.</div>
      <div class="project-result">📍 3 Major Saudi Cities Targeted</div>
    </div>
    <div class="project-card">
      <span class="project-tag">Keyword Research</span>
      <div class="project-title">KSA Market Keyword Research</div>
      <div class="project-desc">Built a comprehensive keyword research file covering Saudi city-specific terms, Arabic-English mixed queries, and high-commercial-intent keywords for the security services industry.</div>
      <div class="project-result">🔑 200+ Keywords Mapped & Clustered</div>
    </div>
  </div>
</section>

<hr class="divider"/>

<!-- TOOLS -->
<section id="tools">
  <p class="section-label">My Toolkit</p>
  <h2 class="section-title">Tools & Platforms</h2>
  <div class="tools-wrap">
    <span class="tool-badge">Google Search Console</span>
    <span class="tool-badge">Google Analytics 4</span>
    <span class="tool-badge">Ahrefs</span>
    <span class="tool-badge">SEMrush</span>
    <span class="tool-badge">Screaming Frog</span>
    <span class="tool-badge">Moz</span>
    <span class="tool-badge">TubeBuddy</span>
    <span class="tool-badge">VidIQ</span>
    <span class="tool-badge">Google Business Profile</span>
    <span class="tool-badge">Yoast SEO</span>
    <span class="tool-badge">Rank Math</span>
    <span class="tool-badge">WordPress</span>
    <span class="tool-badge">Canva</span>
    <span class="tool-badge">Meta Ads Manager</span>
  </div>
</section>

<hr class="divider"/>

<!-- CONTACT -->
<section id="contact">
  <div class="contact-box">
    <div>
      <p class="section-label">Let's Work Together</p>
      <h3>Ready to grow<br/><span>your organic traffic?</span></h3>
    </div>
    <div class="contact-links">
      <a href="mailto:abdulmoizrao@email.com" class="btn btn-primary">📧 Email Me</a>
      <a href="https://linkedin.com/in/abdulmoizrao" target="_blank" class="btn btn-outline">💼 LinkedIn</a>
    </div>
  </div>
</section>

<footer>
  © 2025 Abdul Moiz Rao · SEO Specialist · Pakistan
</footer>

</body>
</html>
