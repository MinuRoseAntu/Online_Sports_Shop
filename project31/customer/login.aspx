<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="project31.customer.login" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>SPORTLUX | Elite Access</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@400;600&display=swap" rel="stylesheet" />

    <style>
        :root {
            --primary-neon: #00ff88;
            --dark-bg: #0f111a;
            --glass-bg: rgba(255, 255, 255, 0.05);
            --text-white: #ffffff;
        }

        /* ⚡ ബ്രൗസർ വിൻഡോയുടെ മുഴുവൻ വലിപ്പവും നിർബന്ധമാക്കാൻ ഇത് സഹായിക്കും ⚡ */
        html {
            height: 100%;
            width: 100%;
            margin: 0;
            padding: 0;
        }

        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            width: 100vw;
            font-family: 'Inter', sans-serif;
            background-color: var(--dark-bg);
            
            /* ബാക്ക്ഗ്രൗണ്ട് ഇമേജ് മുറിഞ്ഞുപോകാതെ ഫുൾ സ്ക്രീനായി നിർത്താനുള്ള പ്രോപ്പർട്ടികൾ */
            background-image: linear-gradient(rgba(15, 17, 26, 0.85), rgba(15, 17, 26, 0.85)), 
                              url('https://images.unsplash.com/photo-1508098682722-e99c43a406b2?q=80&w=2070');
            background-repeat: no-repeat;
            background-position: center center;
            background-attachment: fixed;
            background-size: cover;
            
            display: flex;
            justify-content: center;
            align-items: center;
            overflow-x: hidden;
        }

        .login-card {
            width: 400px;
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
            text-align: center;
            box-sizing: border-box; /* ഉള്ളടക്കം കാർഡിന് പുറത്തേക്ക് പോകാതിരിക്കാൻ */
        }

        .logo {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 28px;
            color: var(--primary-neon);
            letter-spacing: -1px;
            margin-bottom: 10px;
            text-transform: uppercase;
        }

        .welcome-text {
            color: rgba(255, 255, 255, 0.7);
            font-size: 14px;
            margin-bottom: 30px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .input-group {
            text-align: left;
            margin-bottom: 20px;
        }

        .input-group label {
            color: var(--text-white);
            font-size: 12px;
            font-weight: 600;
            margin-left: 5px;
            text-transform: uppercase;
            display: block;
            margin-bottom: 8px;
        }

        .asp-input {
            width: 100%;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 14px 15px;
            color: white;
            font-size: 14px;
            box-sizing: border-box;
            outline: none;
            transition: all 0.3s ease;
        }

        .asp-input:focus {
            border-color: var(--primary-neon);
            background: rgba(255, 255, 255, 0.15);
            box-shadow: 0 0 15px rgba(0, 255, 136, 0.2);
        }

        .btn-login {
            width: 100%;
            background: var(--primary-neon);
            color: #000;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-weight: 800;
            font-size: 15px;
            cursor: pointer;
            text-transform: uppercase;
            transition: all 0.3s ease;
            margin-top: 10px;
            box-shadow: 0 10px 20px rgba(0, 255, 136, 0.2);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(0, 255, 136, 0.4);
            filter: brightness(1.1);
        }

        .msg-label {
            display: block;
            margin-top: 15px;
            font-size: 13px;
            color: #ff4d4d;
            font-weight: 600;
        }

        .footer-links {
            margin-top: 25px;
            font-size: 13px;
            color: rgba(255, 255, 255, 0.5);
        }

        .footer-links a {
            color: var(--primary-neon);
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo">⚡ SPORTLUX</div>
            <div class="welcome-text">Premium Athletic Performance</div>

            <div class="input-group">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="asp-input" placeholder="e.g. athlete@sportlux.com" />
                
                <asp:RequiredFieldValidator 
                    ID="rfvEmail" 
                    runat="server" 
                    ControlToValidate="txtEmail" 
                    ErrorMessage="⚡ Email is required" 
                    Display="Dynamic" 
                    ForeColor="#00ff88" 
                    Font-Size="11px" />
            </div>

            <div class="input-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="asp-input" TextMode="Password" placeholder="••••••••" />
                
                <asp:RequiredFieldValidator 
                    ID="rfvPassword" 
                    runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="⚡ Password is required" 
                    Display="Dynamic" 
                    ForeColor="#00ff88" 
                    Font-Size="11px" />
            </div>
            <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/customer/forgotpassword.aspx" Text="Forget Password" CausesValidation="False">Forget Password</asp:LinkButton>
            <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn-login" OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="msg-label" />

            <div class="footer-links">
                Don't have an account? <a href="registration.aspx">Register</a>
            </div>
        </div>
    </form>
</body>
</html>