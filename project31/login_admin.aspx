<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login_admin.aspx.cs" Inherits="project31.login_admin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SPORTLUX | Admin Terminal</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@300;400;600&display=swap" rel="stylesheet" />
    
    <style>
        :root {
            --neon: #00ff88;
            --neon-glow: rgba(0, 255, 136, 0.4);
            --bg-dark: #05070a;
            --card-bg: rgba(13, 17, 23, 0.9);
            --input-bg: #000000;
            --text-dim: #94a3b8;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background-color: var(--bg-dark);
            color: #ffffff;
            font-family: 'Inter', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            overflow: hidden;
            position: relative;
        }

        /* Animated Background Grids */
        body::before {
            content: '';
            position: absolute;
            width: 200%;
            height: 200%;
            background-image: 
                linear-gradient(rgba(0, 255, 136, 0.05) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 255, 136, 0.05) 1px, transparent 1px);
            background-size: 60px 60px;
            transform: perspective(500px) rotateX(60deg);
            top: -50%;
            z-index: 0;
            animation: moveGrid 20s linear infinite;
        }

        @keyframes moveGrid {
            from { transform: perspective(500px) rotateX(60deg) translateY(0); }
            to { transform: perspective(500px) rotateX(60deg) translateY(60px); }
        }

        .login-container {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 420px;
            padding: 20px;
        }

        .login-card {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 255, 136, 0.1);
            border-radius: 12px;
            padding: 45px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            text-align: center;
        }

        .logo-section { margin-bottom: 35px; }

        .system-tag {
            font-size: 10px;
            letter-spacing: 4px;
            color: var(--neon);
            text-transform: uppercase;
            font-weight: 800;
            margin-bottom: 8px;
            display: block;
        }

        .brand-name {
            font-family: 'Montserrat', sans-serif;
            font-size: 28px;
            font-weight: 900;
            letter-spacing: -1px;
            color: #fff;
        }

        .brand-name span { color: var(--neon); text-shadow: 0 0 10px var(--neon-glow); }

        .form-group {
            text-align: left;
            margin-bottom: 20px;
        }

        .form-group label {
            font-size: 11px;
            font-weight: 600;
            color: var(--text-dim);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
            display: block;
        }

        .admin-input {
            width: 100%;
            background: var(--input-bg) !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            border-radius: 6px;
            padding: 14px 16px !important;
            color: #fff !important;
            font-size: 14px;
            transition: 0.3s;
        }

        .admin-input:focus {
            outline: none;
            border-color: var(--neon) !important;
            box-shadow: 0 0 15px rgba(0, 255, 136, 0.15);
        }

        .btn-login {
            width: 100%;
            padding: 16px;
            background: var(--neon);
            border: none;
            border-radius: 6px;
            color: #000;
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            margin-top: 15px;
        }

        .btn-login:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px var(--neon-glow);
            background: #fff;
        }

        .error-msg {
            display: block;
            margin-top: 15px;
            color: #ff4d4d;
            font-size: 12px;
            min-height: 15px;
        }

        .back-link {
            margin-top: 25px;
            display: block;
            color: var(--text-dim);
            text-decoration: none;
            font-size: 12px;
            transition: 0.3s;
        }

        .back-link:hover { color: var(--neon); }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-card">
                <div class="logo-section">
                    <span class="system-tag">Secure Authorization</span>
                    <h1 class="brand-name">SPORT<span>LUX</span></h1>
                </div>

                <div class="form-group">
                    <label>Admin ID</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="admin-input" placeholder="Credential Identifier"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="admin-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>

                <asp:Button ID="btnAdminLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnAdminLogin_Click" />

                <asp:Label ID="Label1" runat="server" CssClass="error-msg"></asp:Label>

                <a href="Default.aspx" class="back-link">Return to Storefront</a>
            </div>
        </div>
    </form>
</body>
</html>
