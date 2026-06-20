<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="project31.customer.registration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SPORTLUX | Join the Elite</title>

    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@800;900&family=Inter:wght@300;400;600&display=swap" rel="stylesheet" />

    <style>
        :root {
            --neon: #00ff88;
            --bg-dark: #050608; 
            --glass: rgba(10, 10, 15, 0.8); 
            --border: rgba(255, 255, 255, 0.08);
            --input-bg: rgba(255, 255, 255, 0.05);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            /* Dark Obsidian Mesh Background */
            background-color: var(--bg-dark);
            background-image: 
                linear-gradient(rgba(0, 255, 136, 0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 255, 136, 0.02) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        /* Glass Registration Card */
        .register-card {
            width: 450px;
            padding: 50px 40px;
            background: var(--glass);
            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);
            border: 1px solid var(--border);
            border-radius: 30px;
            box-shadow: 0 50px 100px rgba(0, 0, 0, 0.9);
            text-align: center;
        }

        /* Logo Branding */
        .logo {
            font-family: 'Montserrat', sans-serif;
            font-size: 32px;
            font-weight: 900;
            letter-spacing: -1px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .logo span {
            color: var(--neon);
            text-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
        }

        .subtitle {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 3px;
            color: rgba(255, 255, 255, 0.5);
            margin-bottom: 35px;
            font-weight: 700;
        }

        /* Input Styling */
        .input-wrapper {
            text-align: left;
            margin-bottom: 18px;
        }

        .control-label {
            font-size: 10px;
            text-transform: uppercase;
            color: var(--neon);
            font-weight: 700;
            margin-left: 5px;
            margin-bottom: 6px;
            display: block;
            letter-spacing: 1px;
        }

        .input {
            width: 100%;
            background: var(--input-bg) !important;
            border: 1px solid var(--border) !important;
            border-radius: 12px !important;
            padding: 14px 18px !important;
            color: white !important;
            font-size: 14px;
            outline: none;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .input:focus {
            border-color: var(--neon) !important;
            background: rgba(255, 255, 255, 0.08) !important;
            box-shadow: 0 0 15px rgba(0, 255, 136, 0.1);
        }

        /* Registration Button */
        .btn {
            width: 100%;
            background: var(--neon);
            color: #000;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-weight: 800;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            margin-top: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(0, 255, 136, 0.2);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(0, 255, 136, 0.4);
            filter: brightness(1.1);
        }

        /* Footer Link */
        .login-link {
            margin-top: 25px;
            font-size: 13px;
            color: rgba(255, 255, 255, 0.4);
        }

        .login-link a {
            color: white;
            text-decoration: none;
            font-weight: 700;
            transition: 0.2s;
        }

        .login-link a:hover {
            color: var(--neon);
        }

        /* Responsive */
        @media (max-width: 480px) {
            .register-card {
                width: 90%;
                padding: 35px 25px;
            }
            .logo { font-size: 26px; }
        }
    </style>
</head>
<body>
    <div class="register-card">
        <div class="logo">⚡ SPORT<span>LUX</span></div>
        <div class="subtitle">Join the SportluX Experience</div>

        <form id="form1" runat="server">
            <div class="input-wrapper">
                <span class="control-label">Full Name</span>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="input" Placeholder="John Doe"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName" 
                    ErrorMessage="⚡ Name is required" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
            </div>

            <div class="input-wrapper">
                <span class="control-label">Email Address</span>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" TextMode="Email" Placeholder="athlete@sportlux.com"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                    ErrorMessage="⚡ Email is required" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                    ValidationExpression="^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$" 
                    ErrorMessage="⚡ Enter a valid email" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
            </div>

            <div class="input-wrapper">
                <span class="control-label">Mobile Number</span>
                <asp:TextBox ID="txtMobile" runat="server" CssClass="input" TextMode="Phone" Placeholder="+91 00000 00000"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="txtMobile" 
                    ErrorMessage="⚡ Mobile number required" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
                <asp:RegularExpressionValidator ID="revMobile" runat="server" ControlToValidate="txtMobile" 
                    ValidationExpression="^\d{10}$" 
                    ErrorMessage="⚡ Enter valid 10-digit number" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
            </div>

            <div class="input-wrapper">
                <span class="control-label">Password</span>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                    ErrorMessage="⚡ Password is required" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
            </div>

            <div class="input-wrapper">
                <span class="control-label">Confirm Password</span>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="⚡ Confirm your password" Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" 
                    ControlToCompare="txtPassword" ErrorMessage="⚡ Passwords do not match" 
                    Display="Dynamic" ForeColor="#00ff88" Font-Size="11px" />
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" />

            <div class="login-link">
                Already have an account? <a href="login.aspx">Login Here</a>
            </div>
        </form>
    </div>
</body>