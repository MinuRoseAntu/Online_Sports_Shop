<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customizationrefund.aspx.cs" Inherits="project31.customizationrefund" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Refund Initiated | SPORTLUX</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@400;600&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <style type="text/css">
        :root {
            --neon: #00ff88;
            --bg-dark: #050608; 
            --glass: rgba(255, 255, 255, 0.03);
            --border: rgba(255, 255, 255, 0.1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-dark);
            /* Subtle grid pattern to match SportLux theme */
            background-image: 
                linear-gradient(rgba(0, 255, 136, 0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 255, 136, 0.02) 1px, transparent 1px);
            background-size: 50px 50px;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            overflow: hidden;
        }

        /* Glass Container */
        .glass-container {
            position: relative;
            background: var(--glass);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            border: 1px solid var(--border);
            border-radius: 30px;
            padding: 60px 40px;
            width: 90%;
            max-width: 550px;
            text-align: center;
            box-shadow: 0 40px 100px rgba(0, 0, 0, 0.6);
            animation: slideUp 0.8s cubic-bezier(0.2, 0.8, 0.2, 1);
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Neon Icon Circle */
        .icon-box {
            width: 90px;
            height: 90px;
            background: rgba(0, 255, 136, 0.1);
            border: 1px solid var(--neon);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 35px;
            color: var(--neon);
            box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(0, 255, 136, 0.4); }
            70% { box-shadow: 0 0 0 20px rgba(0, 255, 136, 0); }
            100% { box-shadow: 0 0 0 0 rgba(0, 255, 136, 0); }
        }

        /* Typography */
        .status-title {
            font-family: 'Montserrat', sans-serif;
            font-size: 32px;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: -1px;
            margin-bottom: 15px;
        }

        .status-title em {
            font-style: normal;
            color: var(--neon);
        }

        .status-message {
            font-size: 16px;
            color: rgba(255, 255, 255, 0.6);
            line-height: 1.6;
            margin-bottom: 30px;
        }

        /* Refund Badge */
        .refund-badge {
            display: inline-block;
            background: rgba(0, 255, 136, 0.05);
            color: var(--neon);
            border: 1px solid rgba(0, 255, 136, 0.3);
            padding: 10px 20px;
            border-radius: 12px;
            font-weight: 700;
            margin-bottom: 35px;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Action Button */
        .btn-home {
            display: inline-block;
            background: var(--neon);
            color: #000;
            padding: 18px 40px;
            border-radius: 15px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(0, 255, 136, 0.2);
        }

        .btn-home:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 255, 136, 0.4);
            filter: brightness(1.1);
            color: #000;
        }

        .brand-footer {
            margin-top: 40px;
            font-size: 10px;
            color: rgba(255, 255, 255, 0.2);
            letter-spacing: 3px;
            text-transform: uppercase;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="glass-container">
            <div class="icon-box">
                <i class="fa-solid fa-rotate-left"></i>
            </div>
            
            <h1 class="status-title">Refund <em>Initiated</em></h1>
            
            <p class="status-message">
                Your order has been cancelled successfully.<br />
                The transaction is being processed and will reflect in your account within:
            </p>

            <div class="refund-badge">
                <i class="fa-regular fa-clock"></i> 48 Working Hours
            </div>

            <br />

            <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="~/AdminCustomization.aspx" CssClass="btn-home">
                Back to Store
            </asp:HyperLink>

            <div class="brand-footer">
                SPORTLUX &copy; 2026
            </div>
        </div>

    </form>
</body>
</html>