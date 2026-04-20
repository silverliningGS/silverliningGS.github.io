<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Silver Lining Growth | Business Development Consulting</title>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --gold: #C9A84C;
      --gold-light: #E8D5A3;
      --cream: #FAF7F2;
      --charcoal: #1C1C1E;
      --warm-gray: #6B6560;
      --silver: #A8A8A8;
      --white: #FFFFFF;
    }

    html { scroll-behavior: smooth; }

    body {
      font-family: 'DM Sans', sans-serif;
      background: var(--cream);
      color: var(--charcoal);
      overflow-x: hidden;
    }

    /* ── NAV ── */
    nav {
      position: fixed; top: 0; left: 0; right: 0; z-index: 100;
      display: flex; align-items: center; justify-content: space-between;
      padding: 1.2rem 4rem;
      background: rgba(250,247,242,0.92);
      backdrop-filter: blur(12px);
      border-bottom: 1px solid rgba(201,168,76,0.15);
    }
    .nav-logo {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.3rem; font-weight: 600; letter-spacing: 0.04em;
      color: var(--charcoal); text-decoration: none;
    }
    .nav-logo span { color: var(--gold); }
    .nav-links { display: flex; gap: 2.5rem; list-style: none; }
    .nav-links a {
      font-size: 0.82rem; letter-spacing: 0.1em; text-transform: uppercase;
      color: var(--warm-gray); text-decoration: none;
      transition: color 0.2s;
    }
    .nav-links a:hover { color: var(--gold); }
    .nav-cta {
      background: var(--charcoal); color: var(--cream) !important;
      padding: 0.55rem 1.4rem; border-radius: 2px;
      transition: background 0.2s !important;
    }
    .nav-cta:hover { background: var(--gold) !important; color: var(--charcoal) !important; }

    /* ── HERO ── */
    #home {
      min-height: 100vh;
      display: grid; grid-template-columns: 1fr 1fr;
      padding-top: 80px;
      position: relative; overflow: hidden;
    }
    .hero-left {
      display: flex; flex-direction: column; justify-content: center;
      padding: 6rem 4rem 6rem 6rem;
    }
    .hero-eyebrow {
      font-size: 0.75rem; letter-spacing: 0.22em; text-transform: uppercase;
      color: var(--gold); margin-bottom: 1.5rem;
      display: flex; align-items: center; gap: 0.75rem;
    }
    .hero-eyebrow::before {
      content: ''; display: block; width: 32px; height: 1px; background: var(--gold);
    }
    .hero-h1 {
      font-family: 'Cormorant Garamond', serif;
      font-size: clamp(3rem, 5vw, 4.8rem);
      font-weight: 300; line-height: 1.1;
      color: var(--charcoal); margin-bottom: 1.8rem;
    }
    .hero-h1 em { font-style: italic; color: var(--gold); }
    .hero-sub {
      font-size: 1.05rem; line-height: 1.75;
      color: var(--warm-gray); max-width: 460px;
      margin-bottom: 2.5rem;
    }
    .btn-primary {
      display: inline-block;
      background: var(--gold); color: var(--charcoal);
      padding: 1rem 2.2rem; font-size: 0.82rem;
      letter-spacing: 0.1em; text-transform: uppercase;
      text-decoration: none; font-weight: 500;
      border-radius: 2px; transition: all 0.25s;
    }
    .btn-primary:hover { background: var(--charcoal); color: var(--cream); }
    .btn-secondary {
      display: inline-block; margin-left: 1.2rem;
      color: var(--charcoal); font-size: 0.82rem;
      letter-spacing: 0.08em; text-decoration: none;
      border-bottom: 1px solid var(--gold); padding-bottom: 2px;
      transition: color 0.2s;
    }
    .btn-secondary:hover { color: var(--gold); }

    .hero-right {
      position: relative; overflow: hidden;
      background: var(--charcoal);
    }
    .hero-right::before {
      content: '';
      position: absolute; inset: 0;
      background: linear-gradient(135deg, rgba(201,168,76,0.18) 0%, transparent 60%);
    }
    .hero-pattern {
      position: absolute; inset: 0;
      background-image:
        repeating-linear-gradient(45deg, rgba(201,168,76,0.04) 0px, rgba(201,168,76,0.04) 1px, transparent 1px, transparent 40px),
        repeating-linear-gradient(-45deg, rgba(201,168,76,0.04) 0px, rgba(201,168,76,0.04) 1px, transparent 1px, transparent 40px);
    }
    .hero-quote {
      position: absolute; bottom: 3rem; left: 3rem; right: 3rem;
    }
    .hero-quote blockquote {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.8rem; font-weight: 300; font-style: italic;
      color: var(--cream); line-height: 1.4;
    }
    .hero-quote cite {
      display: block; margin-top: 1rem;
      font-size: 0.75rem; letter-spacing: 0.15em; text-transform: uppercase;
      color: var(--gold); font-style: normal;
    }
    .hero-stat-row {
      position: absolute; top: 3rem; right: 3rem;
      display: flex; flex-direction: column; gap: 1.5rem; align-items: flex-end;
    }
    .hero-stat { text-align: right; }
    .hero-stat .num {
      font-family: 'Cormorant Garamond', serif;
      font-size: 2.8rem; font-weight: 600; color: var(--gold); line-height: 1;
    }
    .hero-stat .label {
      font-size: 0.7rem; letter-spacing: 0.14em; text-transform: uppercase;
      color: var(--silver);
    }

    /* ── SECTION SHARED ── */
    section { padding: 6rem 6rem; }
    .section-tag {
      font-size: 0.72rem; letter-spacing: 0.2em; text-transform: uppercase;
      color: var(--gold); margin-bottom: 1rem;
      display: flex; align-items: center; gap: 0.6rem;
    }
    .section-tag::before {
      content: ''; display: block; width: 24px; height: 1px; background: var(--gold);
    }
    .section-h2 {
      font-family: 'Cormorant Garamond', serif;
      font-size: clamp(2.2rem, 3.5vw, 3.2rem);
      font-weight: 300; line-height: 1.2; color: var(--charcoal);
    }
    .section-h2 em { font-style: italic; color: var(--gold); }

    /* ── ABOUT ── */
    #about {
      background: var(--white);
      display: grid; grid-template-columns: 1fr 1fr; gap: 5rem; align-items: center;
    }
    .about-left { }
    .about-intro {
      font-size: 1.15rem; line-height: 1.8; color: var(--warm-gray);
      margin-top: 1.5rem; margin-bottom: 1.5rem;
    }
    .about-body {
      font-size: 0.97rem; line-height: 1.85; color: var(--warm-gray);
      margin-bottom: 1.5rem;
    }
    .about-pills {
      display: flex; flex-wrap: wrap; gap: 0.6rem; margin-top: 1.8rem;
    }
    .pill {
      font-size: 0.72rem; letter-spacing: 0.1em; text-transform: uppercase;
      padding: 0.4rem 0.9rem; border: 1px solid rgba(201,168,76,0.4);
      color: var(--gold); border-radius: 2px;
    }
    .about-right {
      background: var(--cream); padding: 3rem;
      border-left: 3px solid var(--gold);
    }
    .about-right h3 {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.6rem; font-weight: 400; margin-bottom: 1.5rem;
      color: var(--charcoal);
    }
    .career-item {
      display: flex; gap: 1rem; margin-bottom: 1.2rem; align-items: flex-start;
    }
    .career-dot {
      width: 8px; height: 8px; border-radius: 50%;
      background: var(--gold); margin-top: 6px; flex-shrink: 0;
    }
    .career-item p {
      font-size: 0.9rem; line-height: 1.6; color: var(--warm-gray);
    }
    .career-item strong { color: var(--charcoal); }
    .beyond {
      margin-top: 2rem; padding-top: 1.5rem;
      border-top: 1px solid rgba(201,168,76,0.2);
    }
    .beyond p {
      font-size: 0.88rem; line-height: 1.7; color: var(--warm-gray);
    }
    .beyond span { color: var(--gold); }

    /* ── SERVICES ── */
    #services { background: var(--charcoal); }
    #services .section-h2 { color: var(--cream); }
    #services .section-tag { color: var(--gold); }
    .services-intro {
      font-size: 1rem; line-height: 1.8; color: var(--silver);
      max-width: 560px; margin-top: 1rem; margin-bottom: 3.5rem;
    }
    .services-grid {
      display: grid; grid-template-columns: repeat(3, 1fr); gap: 1.5px;
      background: rgba(201,168,76,0.15);
    }
    .service-card {
      background: var(--charcoal); padding: 2.8rem 2.5rem;
      transition: background 0.3s;
    }
    .service-card:hover { background: #242424; }
    .service-num {
      font-family: 'Cormorant Garamond', serif;
      font-size: 3rem; font-weight: 300; color: rgba(201,168,76,0.2);
      line-height: 1; margin-bottom: 1.2rem;
    }
    .service-title {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.5rem; font-weight: 400; color: var(--cream);
      margin-bottom: 1rem;
    }
    .service-desc {
      font-size: 0.88rem; line-height: 1.8; color: var(--silver);
      margin-bottom: 1.5rem;
    }
    .service-bullets { list-style: none; }
    .service-bullets li {
      font-size: 0.8rem; color: var(--silver); padding: 0.3rem 0;
      border-bottom: 1px solid rgba(255,255,255,0.05);
      display: flex; align-items: center; gap: 0.6rem;
    }
    .service-bullets li::before { content: '→'; color: var(--gold); font-size: 0.75rem; }
    .coming-soon {
      display: inline-block; margin-top: 1rem;
      font-size: 0.65rem; letter-spacing: 0.15em; text-transform: uppercase;
      color: var(--gold); border: 1px solid rgba(201,168,76,0.3);
      padding: 0.2rem 0.6rem; border-radius: 2px;
    }

    /* ── WHO I WORK WITH ── */
    #clients {
      background: var(--cream);
      display: grid; grid-template-columns: 1fr 1fr; gap: 5rem; align-items: start;
    }
    .client-intro {
      font-size: 1rem; line-height: 1.8; color: var(--warm-gray);
      margin-top: 1.2rem; margin-bottom: 2rem;
    }
    .client-card {
      background: var(--white); padding: 2.5rem;
      border-top: 3px solid var(--gold); margin-bottom: 1.5rem;
    }
    .client-card h3 {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.4rem; font-weight: 400; color: var(--charcoal);
      margin-bottom: 0.8rem;
    }
    .client-card p {
      font-size: 0.9rem; line-height: 1.75; color: var(--warm-gray);
    }
    .approach-list { list-style: none; margin-top: 1.5rem; }
    .approach-list li {
      font-size: 0.9rem; color: var(--warm-gray);
      padding: 0.8rem 0; border-bottom: 1px solid rgba(201,168,76,0.15);
      display: flex; gap: 1rem; align-items: flex-start;
    }
    .approach-list li .icon { color: var(--gold); font-size: 1rem; flex-shrink: 0; }

    /* ── CONTACT ── */
    #contact {
      background: var(--gold);
      text-align: center; padding: 6rem;
    }
    #contact .section-tag { justify-content: center; color: var(--charcoal); }
    #contact .section-tag::before { background: var(--charcoal); }
    #contact .section-h2 { color: var(--charcoal); }
    #contact .section-h2 em { color: var(--white); }
    .contact-sub {
      font-size: 1rem; line-height: 1.75; color: rgba(28,28,30,0.75);
      max-width: 500px; margin: 1.5rem auto 2.5rem;
    }
    .contact-btns { display: flex; justify-content: center; gap: 1rem; flex-wrap: wrap; }
    .btn-dark {
      display: inline-block;
      background: var(--charcoal); color: var(--cream);
      padding: 1rem 2.2rem; font-size: 0.82rem;
      letter-spacing: 0.1em; text-transform: uppercase;
      text-decoration: none; border-radius: 2px;
      transition: background 0.2s;
    }
    .btn-dark:hover { background: var(--white); color: var(--charcoal); }
    .btn-outline-dark {
      display: inline-block;
      border: 2px solid var(--charcoal); color: var(--charcoal);
      padding: 1rem 2.2rem; font-size: 0.82rem;
      letter-spacing: 0.1em; text-transform: uppercase;
      text-decoration: none; border-radius: 2px;
      transition: all 0.2s;
    }
    .btn-outline-dark:hover { background: var(--charcoal); color: var(--cream); }

    /* ── FOOTER ── */
    footer {
      background: var(--charcoal); padding: 2.5rem 6rem;
      display: flex; align-items: center; justify-content: space-between;
    }
    .footer-logo {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.1rem; color: var(--cream); letter-spacing: 0.04em;
    }
    .footer-logo span { color: var(--gold); }
    footer p {
      font-size: 0.78rem; color: var(--warm-gray); letter-spacing: 0.05em;
    }
    footer a { color: var(--gold); text-decoration: none; font-size: 0.78rem; }

    /* ── ANIMATIONS ── */
    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(24px); }
      to { opacity: 1; transform: translateY(0); }
    }
    .hero-eyebrow { animation: fadeUp 0.7s ease both; }
    .hero-h1 { animation: fadeUp 0.7s 0.15s ease both; }
    .hero-sub { animation: fadeUp 0.7s 0.28s ease both; }
    .hero-ctas { animation: fadeUp 0.7s 0.4s ease both; }

    /* ── RESPONSIVE ── */
    @media (max-width: 900px) {
      nav { padding: 1rem 1.5rem; }
      .nav-links { display: none; }
      #home { grid-template-columns: 1fr; }
      .hero-right { display: none; }
      .hero-left { padding: 4rem 1.8rem; }
      #about, #clients { grid-template-columns: 1fr; gap: 2.5rem; }
      section { padding: 4rem 1.8rem; }
      .services-grid { grid-template-columns: 1fr; }
      #contact { padding: 4rem 1.8rem; }
      footer { flex-direction: column; gap: 1rem; text-align: center; padding: 2rem 1.8rem; }
    }
  </style>
</head>
<body>

<!-- NAV -->
<nav>
  <a href="#home" class="nav-logo">Silver Lining <span>Growth</span></a>
  <ul class="nav-links">
    <li><a href="#about">About</a></li>
    <li><a href="#services">Services</a></li>
    <li><a href="#clients">Who I Work With</a></li>
    <li><a href="#contact" class="nav-cta">Work With Me</a></li>
  </ul>
</nav>

<!-- HERO -->
<section id="home">
  <div class="hero-left">
    <div class="hero-eyebrow">Business Development Consulting</div>
    <h1 class="hero-h1">
      Every challenge has a<br/><em>silver lining.</em><br/>Let's find yours.
    </h1>
    <p class="hero-sub">
      I help startups and small businesses cut through complexity, build smarter strategies, and unlock the growth that's already within reach.
    </p>
    <div class="hero-ctas">
      <a href="#contact" class="btn-primary">Book a Free Discovery Call</a>
      <a href="#services" class="btn-secondary">See how I help</a>
    </div>
  </div>
  <div class="hero-right">
    <div class="hero-pattern"></div>
    <div class="hero-stat-row">
      <div class="hero-stat">
        <div class="num">20+</div>
        <div class="label">Years of Experience</div>
      </div>
      <div class="hero-stat">
        <div class="num">3</div>
        <div class="label">Healthcare Sectors</div>
      </div>
    </div>
    <div class="hero-quote">
      <blockquote>"Complex problems. Simple, powerful solutions."</blockquote>
      <cite>— Allison Grosso, Founder</cite>
    </div>
  </div>
</section>

<!-- ABOUT -->
<section id="about">
  <div class="about-left">
    <div class="section-tag">About Allison</div>
    <h2 class="section-h2">Relationships first.<br/><em>Results always.</em></h2>
    <p class="about-intro">
      I started Silver Lining Growth because I believe every business — no matter its size or stage — deserves access to the kind of strategic thinking that actually moves the needle.
    </p>
    <p class="about-body">
      With 20 years across pharma, biotech, and medical device, I've sat at nearly every seat at the table: in the field as a sales rep, behind the whiteboard as a strategist, on stage as a trainer, and in the boardroom as a business development leader. What I've learned is that the best solutions are rarely the most complicated ones — they're the ones that people actually believe in and execute with clarity.
    </p>
    <p class="about-body">
      My superpower is translating complex challenges into clear, actionable strategies — and building the kind of trust with clients that makes real change possible. I don't just hand you a playbook and disappear. I roll up my sleeves and build it with you.
    </p>
    <div class="about-pills">
      <span class="pill">Pharma</span>
      <span class="pill">Biotech</span>
      <span class="pill">Medical Device</span>
      <span class="pill">Sales Leadership</span>
      <span class="pill">Business Development</span>
      <span class="pill">Growth Strategy</span>
    </div>
  </div>
  <div class="about-right">
    <h3>A career built on growth</h3>
    <div class="career-item">
      <div class="career-dot"></div>
      <p><strong>Sales & Sales Leadership</strong> — Led high-performing teams and built the kind of sales culture where people thrive and numbers follow.</p>
    </div>
    <div class="career-item">
      <div class="career-dot"></div>
      <p><strong>Marketing & Product Management</strong> — Brought products to market with clarity of message and precision of positioning.</p>
    </div>
    <div class="career-item">
      <div class="career-dot"></div>
      <p><strong>Sales Training</strong> — Developed talent and built frameworks that turned good reps into great ones.</p>
    </div>
    <div class="career-item">
      <div class="career-dot"></div>
      <p><strong>Business Development</strong> — Opened doors, built partnerships, and created new revenue streams from the ground up.</p>
    </div>
    <div class="beyond">
      <p>Beyond business: <span>former NFL cheerleader</span> 🏈, passionate traveler 🌍, and devoted animal lover 🐾. I bring that same energy, discipline, and joy to everything I do.</p>
    </div>
  </div>
</section>

<!-- SERVICES -->
<section id="services">
  <div class="section-tag">What I Offer</div>
  <h2 class="section-h2" style="color:var(--cream)">Strategic support,<br/><em>built around you.</em></h2>
  <p class="services-intro">
    No cookie-cutter frameworks. Every engagement starts with listening — then we build something that actually fits your business, your team, and your goals.
  </p>
  <div class="services-grid">
    <div class="service-card">
      <div class="service-num">01</div>
      <div class="service-title">Business Strategy & Growth Planning</div>
      <p class="service-desc">
        Whether you're a startup finding product-market fit or a small business ready to scale, I help you build a clear, executable roadmap — and the confidence to follow it.
      </p>
      <ul class="service-bullets">
        <li>Market positioning & competitive analysis</li>
        <li>Revenue model & growth roadmap</li>
        <li>Goal setting & KPI frameworks</li>
        <li>Go-to-market strategy</li>
        <li>Operational planning & prioritization</li>
      </ul>
    </div>
    <div class="service-card">
      <div class="service-num">02</div>
      <div class="service-title">Fractional BD & Sales Support</div>
      <p class="service-desc">
        Not ready to hire a full-time BD leader? Get senior-level business development expertise on a fractional basis — fully embedded in your team, without the overhead.
      </p>
      <ul class="service-bullets">
        <li>Partnership development & outreach</li>
        <li>Sales process design & optimization</li>
        <li>Pipeline strategy & CRM guidance</li>
        <li>Pitch development & client presentations</li>
        <li>BD team coaching & training</li>
      </ul>
    </div>
    <div class="service-card">
      <div class="service-num">03</div>
      <div class="service-title">Fundraising & Investor Prep</div>
      <p class="service-desc">
        For startups thinking about their next funding round — I'll help you build a compelling narrative, sharpen your pitch, and walk into investor conversations with confidence.
      </p>
      <ul class="service-bullets">
        <li>Investor narrative & storytelling</li>
        <li>Pitch deck development</li>
        <li>Financial story & metrics prep</li>
        <li>Q&A preparation & mock sessions</li>
      </ul>
      <span class="coming-soon">Expanding offering — inquire to learn more</span>
    </div>
  </div>
</section>

<!-- WHO I WORK WITH -->
<section id="clients">
  <div>
    <div class="section-tag">Who I Work With</div>
    <h2 class="section-h2">Built for builders<br/>and <em>bold thinkers.</em></h2>
    <p class="client-intro">
      I work with founders, operators, and owners who are serious about growth — and who want a true thought partner, not just a consultant with a slide deck.
    </p>
    <div class="client-card">
      <h3>🚀 Startups</h3>
      <p>Early-stage companies navigating product-market fit, building their first revenue engine, or preparing to raise. You move fast — I keep up.</p>
    </div>
    <div class="client-card">
      <h3>🏢 Small Businesses</h3>
      <p>Established businesses (under 50 employees) ready to grow deliberately — expanding into new markets, restructuring for scale, or finally getting strategy out of your head and onto paper.</p>
    </div>
  </div>
  <div>
    <h3 style="font-family:'Cormorant Garamond',serif; font-size:1.5rem; font-weight:400; color:var(--charcoal); margin-bottom:1.2rem;">My approach</h3>
    <ul class="approach-list">
      <li><span class="icon">◆</span><span><strong>Listen first.</strong> Every engagement starts with deep discovery — I want to understand your business the way you do.</span></li>
      <li><span class="icon">◆</span><span><strong>Simplify relentlessly.</strong> I specialize in taking complex problems and making them clear, actionable, and human.</span></li>
      <li><span class="icon">◆</span><span><strong>Build with you, not for you.</strong> You know your business. I bring the outside perspective and structure to unlock it.</span></li>
      <li><span class="icon">◆</span><span><strong>Measure what matters.</strong> Strategy without accountability is just ideas. We set goals and we track them.</span></li>
      <li><span class="icon">◆</span><span><strong>Stay in your corner.</strong> Relationships are everything to me. My clients aren't projects — they're partners.</span></li>
    </ul>
  </div>
</section>

<!-- CONTACT -->
<section id="contact">
  <div class="section-tag">Let's Connect</div>
  <h2 class="section-h2">Ready to find your<br/><em>silver lining?</em></h2>
  <p class="contact-sub">
    Let's start with a free 30-minute discovery call. No pressure, no pitch — just an honest conversation about where you are and where you want to go.
  </p>
  <div class="contact-btns">
    <a href="https://calendly.com" target="_blank" class="btn-dark">Book a Free Discovery Call</a>
    <a href="mailto:allison@silverlininggrowth.com" class="btn-outline-dark">Send an Email</a>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="footer-logo">Silver Lining <span>Growth</span> LLC</div>
  <p>© 2026 Silver Lining Growth LLC · <a href="mailto:allison@silverlininggrowth.com">allison@silverlininggrowth.com</a></p>
  <p><a href="#home">↑ Back to top</a></p>
</footer>

</body>
</html>
