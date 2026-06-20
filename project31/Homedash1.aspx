<%@ Page Title="" Language="C#" MasterPageFile="~/home.Master" AutoEventWireup="true" CodeBehind="Homedash1.aspx.cs" Inherits="project31.Homedash1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@300;400;700&display=swap" rel="stylesheet" />

    <style>
    /* --- GLOBAL & BASE STYLES --- */
    body {
        background: #050505; /* Deep luxury black */
        margin: 0;
        overflow-x: hidden;
        font-family: 'Inter', sans-serif;
    }

    /* --- HERO SECTION --- */
    .hero-section {
        background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.7)),
        url('https://images.unsplash.com/photo-1461896836934-ffe607ba8211?q=80&w=2070&auto=format&fit=crop');
        background-size: cover;
        background-position: center;
        height: 700px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        color: white;
        text-align: center;
        /* Elegant angular cut at the bottom */
        clip-path: polygon(0 0, 100% 0, 100% 92%, 0% 100%);
    }

    .hero-section h1 {
        font-size: 82px;
        font-family: 'Montserrat', sans-serif;
        font-weight: 900;
        letter-spacing: -3px;
        text-transform: uppercase;
        margin-bottom: 5px;
        line-height: 0.9;
    }

    .hero-section h1 span { 
        color: #00ff88; /* Signature Neon Green */
    }

    .hero-section p {
        font-size: 16px;
        letter-spacing: 6px;
        text-transform: uppercase;
        color: rgba(255,255,255,0.9);
        margin-bottom: 35px;
        font-weight: 300;
    }

    /* --- BUTTONS --- */
    .btn-elite {
        padding: 18px 50px;
        background: #00ff88;
        color: #000;
        text-decoration: none;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 2px;
        font-size: 13px;
        transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        border-radius: 0px; 
    }

    .btn-elite:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 30px rgba(0, 255, 136, 0.3);
        background: #ffffff;
    }

    /* --- STATS BAR --- */
    .stats-bar {
        background: #0c0c0c;
        display: flex;
        justify-content: space-around;
        padding: 60px 10%;
        border-bottom: 1px solid #1a1a1a;
    }

    .stat-item h4 { 
        color: #00ff88; 
        font-size: 38px; 
        margin: 0; 
        font-family: 'Montserrat'; 
        font-weight: 900; 
    }

    .stat-item p { 
        color: #555; 
        font-size: 10px; 
        text-transform: uppercase; 
        letter-spacing: 3px; 
        margin-top: 5px; 
    }

    /* --- COLLECTION SECTION --- */
    .collection-section { 
        padding: 100px 10%; 
        background: #050505; 
    }

    .section-header h2 { 
        color: #fff; 
        font-size: 48px; 
        font-family: 'Montserrat', sans-serif; 
        font-weight: 900; 
        text-transform: uppercase; 
        margin-bottom: 60px; 
    }

    .collection-grid { 
        display: grid; 
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); 
        gap: 30px; 
    }

    /* --- LUXURY CARDS (JOINED & OPTIMIZED) --- */
    .luxury-card { 
        position: relative; 
        height: 500px; 
        overflow: hidden; 
        background: #111; 
        border: 1px solid #1a1a1a; 
    }

    .luxury-card img { 
        width: 100%; 
        height: 100%; 
        object-fit: cover; 
        opacity: 0.6; 
        /* Joined transition: handles both zoom and fade for a premium feel */
        transition: transform 1.2s cubic-bezier(0.25, 0.46, 0.45, 0.94), opacity 0.8s ease; 
    }

    .card-overlay { 
        position: absolute; 
        bottom: 0; 
        left: 0; 
        width: 100%; 
        padding: 40px; 
        background: linear-gradient(transparent, rgba(0,0,0,0.95)); 
        z-index: 2;
    }

    .luxury-card h3 { 
        color: #fff; 
        font-size: 24px; 
        text-transform: uppercase; 
        font-family: 'Montserrat'; 
        margin-bottom: 5px; 
    }

    .luxury-card p { 
        color: #00ff88; 
        font-size: 11px; 
        font-weight: 700; 
        letter-spacing: 2px; 
        margin: 0; 
    }
        
    /* --- CARD HOVER STATE --- */
    .luxury-card:hover img { 
        transform: scale(1.1); /* Smooth zoom */
        opacity: 0.4;         /* Subtle fade for text readability */
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="hero-section">
        <p>Your Journey Starts Here</p>
        <h1>EVOLVE YOUR <span>GAME</span></h1>
        <a href="cat1.aspx" class="btn-elite">Shop Collection</a>
    </section>

    <section class="stats-bar">
        <div class="stat-item"><h4>0.01s</h4><p>Every Second Counts</p></div>
        <div class="stat-item"><h4>100%</h4><p>Pro Grade Carbon</p></div>
        <div class="stat-item"><h4>24/7</h4><p>Athlete Support</p></div>
    </section>

    <section class="collection-section">
    <div class="section-header">
        <h2>The Lab</h2>
    </div>

    <div class="collection-grid">
    <div class="luxury-card">
        <img src="https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=2070&auto=format&fit=crop" alt="Strength Training" />
        <div class="card-overlay">
            <h3>Power</h3>
            <p>Strength & Conditioning</p>
        </div>
    </div>

    <div class="luxury-card">
        <img src="https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?q=80&w=2070&auto=format&fit=crop" alt="High Velocity Run" />
        <div class="card-overlay">
            <h3>Aero</h3>
            <p>High Velocity Run</p>
        </div>
    </div>

    <div class="luxury-card">
        <img src="https://images.unsplash.com/photo-1518310383802-640c2de311b2?q=80&w=2070&auto=format&fit=crop" alt="Compression Layers" />
        <div class="card-overlay">
            <h3>Core</h3>
            <p>Compression Layers</p>
        </div>
    </div>
</div>
</section>

</asp:Content>