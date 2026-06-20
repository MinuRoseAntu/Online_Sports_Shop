<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="salesoveralladmin.aspx.cs" Inherits="project31.salesoveralladmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --kinetic-green: #3AF27E;
            --matte-black: #050505;
            --deep-gray: #111111;
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-neon: #3AF27E;
        }

        body { background-color: var(--matte-black); font-family: 'Inter', sans-serif; color: white; }

        .overall-stats-container {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 20px;
            margin: 40px auto;
            max-width: 1200px;
            padding: 0 20px;
        }

        .glass-ledger {
            background: linear-gradient(135deg, rgba(58, 242, 126, 0.08) 0%, rgba(26, 26, 26, 0.8) 100%);
            border: 1px solid var(--border-glow);
            padding: 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
        }

        .ledger-label {
            font-family: 'Syncopate', sans-serif;
            font-size: 0.7rem;
            color: var(--kinetic-green);
            text-transform: uppercase;
            letter-spacing: 3px;
            display: block;
            margin-bottom: 10px;
        }

        .ledger-amount {
            font-size: 3.5rem;
            font-weight: 900;
            letter-spacing: -3px;
            color: #fff;
            display: block;
        }

        .mini-card {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.05);
            padding: 30px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            transition: 0.3s;
        }

        .mini-card:hover { border-color: var(--kinetic-green); transform: translateY(-5px); }

        .accent-bar {
            width: 40px;
            height: 4px;
            background: var(--kinetic-green);
            margin-bottom: 20px;
        }

        .metric-label {
            font-size: 0.65rem;
            font-weight: 800;
            text-transform: uppercase;
            color: #777;
            letter-spacing: 2px;
            margin-bottom: 5px;
        }

        .metric-value {
            font-family: 'Syncopate', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
        }

        .text-neon { color: var(--text-neon); }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="overall-stats-container">
    <div class="glass-ledger">
        <div>
            <span class="ledger-label">Total Cumulative Revenue</span>
            <asp:Label ID="lblTotalSales" runat="server" CssClass="ledger-amount" Text="₹ 0.00"></asp:Label>
        </div>
        <i class="fa-solid fa-chart-line" style="font-size: 3rem; color: rgba(58, 242, 126, 0.1);"></i>
    </div>

    <div class="mini-card">
        <div class="accent-bar"></div>
        <span class="metric-label">Net Profit (Est.)</span>
        <asp:Label ID="lblOverallProfit" runat="server" CssClass="metric-value text-neon" Text="₹ 0.00"></asp:Label>
    </div>

    <div class="mini-card">
        <div class="accent-bar" style="background: #fff;"></div>
        <span class="metric-label">Sales Margin</span>
        <asp:Label ID="lblMargin" runat="server" CssClass="metric-value" Text="20%"></asp:Label>
    </div>
</div>
</asp:Content>
