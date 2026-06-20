<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="home_cust2.aspx.cs" Inherits="project31.customer.home_cust2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Syncopate:wght@400;700&family=Inter:wght@300;600;900&family=Montserrat:wght@900&display=swap');

        :root {
            --neon-green: #00ff88;
            --highlight: #dfff4f;
            --deep-dark: #050505;
        }

        body {
            background-color: #000;
            color: #fff;
            margin: 0;
            overflow-x: hidden;
            font-family: 'Inter', sans-serif;
        }

        /* --- 1. MODIFIED HEADER BRANDING --- */
        /* Note: Apply these specifically to your Master Page Logo container */
        .brand-logo {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 26px;
            color: #ffffff;
            text-decoration: none;
            text-transform: uppercase;
        }
        .brand-logo .icon { color: var(--neon-green); margin-right: 8px; }
        .brand-logo .lux { color: var(--neon-green); }

        /* --- 2. HERO WITH BACKGROUND SLIDER --- */
        .hero-wrapper {
            position: relative;
            height: 100vh;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            background: #000;
        }

        .hero-bg-slider {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            z-index: 1;
        }

        .slide {
            position: absolute;
            width: 100%; height: 100%;
            background-size: cover;
            background-position: center;
            opacity: 0;
            transform: scale(1.1);
            animation: imageSlider 24s linear infinite;
        }

        /* High-Octane Sports Backgrounds */
        .slide:nth-child(1) { 
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1517649763962-0c623066013b?q=80&w=2070'); 
            animation-delay: 0s;
        }
        .slide:nth-child(2) { 
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1541252260730-0412e8e2108e?q=80&w=2070'); 
            animation-delay: 6s;
        }
        .slide:nth-child(3) { 
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1517466787929-bc90951d0974?q=80&w=2070'); 
            animation-delay: 12s;
        }
        .slide:nth-child(4) { 
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1552674605-db6ffd4facb5?q=80&w=2070'); 
            animation-delay: 18s;
        }

        @keyframes imageSlider {
            0% { opacity: 0; transform: scale(1.1); }
            5% { opacity: 1; }
            25% { opacity: 1; }
            30% { opacity: 0; transform: scale(1); }
            100% { opacity: 0; }
        }

        .giant-text {
            position: absolute;
            font-family: 'Syncopate', sans-serif;
            font-size: 15vw;
            font-weight: 700;
            color: rgba(255, 255, 255, 0.03);
            text-transform: uppercase;
            z-index: 2;
            letter-spacing: -10px;
            pointer-events: none;
        }

        .hero-main {
            position: relative;
            z-index: 10;
            text-align: center;
        }

        .title-bold {
            font-size: clamp(4rem, 10vw, 8rem);
            font-weight: 900;
            line-height: 0.8;
            display: block;
            letter-spacing: -4px;
            text-transform: uppercase;
            text-shadow: 0 0 30px rgba(0,0,0,0.5);
        }

        .highlight { color: var(--highlight); }

        .cta-btn {
            margin-top: 50px;
            background: #fff;
            color: #000;
            padding: 20px 60px;
            text-decoration: none;
            font-weight: 900;
            border-radius: 50px;
            display: inline-block;
            text-transform: uppercase;
            letter-spacing: 2px;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .cta-btn:hover {
            transform: scale(1.1);
            background: var(--highlight);
            box-shadow: 0 10px 40px rgba(223, 255, 79, 0.4);
        }

        /* --- 3. CATEGORY CARDS --- */
        .category-section { padding: 120px 0; background: #000; }
        .curve-container { display: flex; justify-content: center; gap: 30px; flex-wrap: wrap; }
        
        .luxury-card {
            width: 320px;
            height: 500px;
            background-size: cover;
            background-position: center;
            border-radius: 4px;
            position: relative;
            transition: 0.6s cubic-bezier(0.16, 1, 0.3, 1);
            filter: grayscale(1) brightness(0.7);
            border: 1px solid rgba(255,255,255,0.05);
            overflow: hidden;
        }

        .luxury-card:hover {
            filter: grayscale(0) brightness(1);
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0,255,136,0.1);
        }

        /* --- 4. ELEGANT FOOTER --- */
        .site-footer {
            background: #000;
            padding: 100px 8% 40px;
            border-top: 1px solid #111;
        }

        .footer-grid {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1.5fr;
            gap: 60px;
            text-align: left;
        }

        .footer-logo-big {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 24px;
            letter-spacing: 4px;
            color: #fff;
            margin-bottom: 20px;
        }
        .footer-logo-big span { color: var(--neon-green); }

        .footer-tagline { color: #555; font-size: 13px; line-height: 1.6; max-width: 280px; }

        .footer-col h4 {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 3px;
            margin-bottom: 25px;
            color: #333;
        }

        .footer-col a {
            display: block;
            color: #777;
            text-decoration: none;
            font-size: 12px;
            margin-bottom: 12px;
            transition: 0.3s;
        }
        .footer-col a:hover { color: var(--neon-green); padding-left: 5px; }

        .newsletter-box h4 { font-size: 11px; letter-spacing: 3px; color: #333; margin-bottom: 20px; }
        .input-group { display: flex; border-bottom: 1px solid #222; padding-bottom: 5px; }
        .input-group input { background: transparent; border: none; color: #fff; padding: 8px 0; font-size: 12px; outline: none; width: 100%; }
        .input-group button { background: transparent; border: none; color: var(--neon-green); font-weight: 700; cursor: pointer; }

        .footer-bottom {
            max-width: 1400px;
            margin: 40px auto 0;
            padding-top: 40px;
            border-top: 1px solid #111;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .copyright { color: #333; font-size: 10px; text-transform: uppercase; letter-spacing: 2px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <section class="hero-wrapper">
        <div class="hero-bg-slider">
            <div class="slide"></div>
            <div class="slide"></div>
            <div class="slide"></div>
            <div class="slide"></div>
        </div>

        <div class="giant-text">Sport LUX</div>
        
        <div class="hero-main">
            <span class="title-bold">GAME</span>
            <span class="title-bold highlight">CHANGER</span>
            <a href="../customer/viewcategory.aspx" class="cta-btn">EXPLORE SportLux</a>
        </div>
    </section>

    <section class="category-section">
        <div class="curve-container">
            <div class="luxury-card" style="background-image: url('https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=800');">
                <div style="position:absolute; bottom:30px; left:30px;">
                    <span style="color:var(--highlight); font-size:10px; letter-spacing:3px;">CURATED</span>
                    <h3 style="margin:0; font-weight:900; letter-spacing:1px;">FOOTWEAR</h3>
                </div>
            </div>
            <div class="luxury-card" style="background-image: url('https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=800');">
                <div style="position:absolute; bottom:30px; left:30px;">
                    <span style="color:var(--highlight); font-size:10px; letter-spacing:3px;">PRO-ELITE</span>
                    <h3 style="margin:0; font-weight:900; letter-spacing:1px;">EQUIPMENT</h3>
                </div>
            </div>
            <div class="luxury-card" style="background-image: url('https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?q=80&w=800');">
                <div style="position:absolute; bottom:30px; left:30px;">
                    <span style="color:var(--highlight); font-size:10px; letter-spacing:3px;">PERFORMANCE</span>
                    <h3 style="margin:0; font-weight:900; letter-spacing:1px;">APPAREL</h3>
                </div>
            </div>
        </div>
    </section>

    <footer class="site-footer">
        <div class="footer-grid">
            <div class="footer-info">
                <div class="footer-logo-big">SPORT<span>LUX</span></div>
                <p class="footer-tagline">Pushing the boundaries of human potential through elite engineering and luxury design.</p>
            </div>
            
            <div class="footer-col">
                <h4>Collections</h4>
                <a href="#">Performance</a>
                <a href="#">Lifestyle</a>
                <a href="#">Limited Drops</a>
            </div>

            <div class="footer-col">
                <h4>Support</h4>
                <a href="#">Returns</a>
                <a href="#">Track Order</a>
                <a href="#">Contact Us</a>
            </div>

            <div class="newsletter-box">
                <h4>Join the Elite</h4>
                <div class="input-group">
                    <input type="email" placeholder="ENTER EMAIL ADDRESS">
                    <button type="button">SIGN UP</button>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <p class="copyright">&copy; 2026 SPORTLUX PERFORMANCE | ALL RIGHTS RESERVED</p>
            <p style="color:#444; font-size:10px; letter-spacing:3px; font-weight:700;">ENGINEERED FOR CHAMPIONS</p>
        </div>
    </footer>
</asp:Content>