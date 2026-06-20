<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="RecieveReport.aspx.cs" Inherits="project31.RecieveReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
   <style type="text/css">
    /* --- 🎮 CYBER-SPORT BRAND CONFIGURATION --- */
    :root {
        --kinetic-green: #3AF27E; 
        --matte-black: #050505; 
        --deep-gray: #111111;
        --card-bg: rgba(255, 255, 255, 0.04);
        --border-glow: rgba(58, 242, 126, 0.25);
        --text-pure: #FFFFFF;
        --text-muted: #777777;
    }

    /* --- 📋 GLOBAL PAGE RESET --- */
    body { 
        background-color: var(--matte-black); 
        font-family: 'Inter', sans-serif; 
        color: var(--text-pure);
        margin: 0;
        padding: 40px;
        -webkit-font-smoothing: antialiased;
    }

    /* --- 🏁 HEADERS & TELEMETRY TITLEBARS --- */
    .neon-header {
        border-left: 5px solid var(--kinetic-green);
        padding-left: 20px;
        margin-bottom: 40px;
    }

    .neon-header h1, .neon-header h2 {
        font-family: 'Syncopate', sans-serif;
        font-weight: 700;
        text-transform: uppercase;
        margin: 0;
        font-size: 2.2rem;
        letter-spacing: -1px;
        color: var(--text-pure);
        text-shadow: 0 0 15px rgba(58, 242, 126, 0.3);
    }

    .neon-header p {
        color: var(--text-muted);
        font-size: 0.8rem;
        text-transform: uppercase;
        letter-spacing: 2.5px;
        margin-top: 6px;
    }

    /* --- 📊 THE KINETIC NEON GRID --- */
    .neon-grid-box {
        background: var(--deep-gray);
        border: 1px solid rgba(255, 255, 255, 0.08);
        border-top: 3px solid var(--kinetic-green);
        padding: 12px;
        box-shadow: 0 20px 45px rgba(0,0,0,0.6);
        border-radius: 4px;
    }

    .neon-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 10px;
    }

    .neon-table thead th {
        text-align: left;
        padding: 18px 20px;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 2px;
        font-weight: 900;
        color: var(--kinetic-green); 
        border-bottom: 2px solid var(--kinetic-green);
        text-shadow: 0 0 8px rgba(58, 242, 126, 0.4);
    }

    .neon-table tbody tr {
        background: var(--card-bg);
        transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .neon-table tbody tr:hover {
        background: rgba(255, 255, 255, 0.08);
        transform: scale(1.003);
        box-shadow: inset 4px 0 0 var(--kinetic-green), 0 5px 15px rgba(0,0,0,0.3);
    }

    .neon-table tbody td {
        padding: 16px 20px;
        border-top: 1px solid rgba(255,255,255,0.02);
        font-size: 0.95rem;
        color: var(--text-pure);
    }

    /* --- 🏷️ DATA CELL UTILITIES --- */
    .badge-cyber-id { 
        font-family: monospace; 
        color: var(--kinetic-green); 
        font-weight: 700; 
        background: rgba(58, 242, 126, 0.12);
        padding: 4px 10px;
        border-radius: 2px;
        border: 1px solid rgba(58, 242, 126, 0.25);
    }

    .text-glow-green { 
        color: var(--kinetic-green); 
        font-weight: 900; 
        text-shadow: 0 0 10px rgba(58, 242, 126, 0.2);
    }

    .text-dim { color: var(--text-muted); font-size: 0.85rem; }

    /* --- ⚡ INTERACTIVE KINETIC BUTTONS --- */
    .btn-neon-action {
        background: var(--kinetic-green);
        color: #000;
        font-family: 'Inter', sans-serif;
        border: none;
        padding: 12px 28px;
        font-weight: 900;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 1px;
        cursor: pointer;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        clip-path: polygon(0 0, 100% 0, 92% 100%, 0% 100%);
    }

    .btn-neon-action:hover {
        background: var(--text-pure);
        color: #000;
        transform: translateY(-2px);
        box-shadow: 0 0 25px var(--kinetic-green);
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="receive-portal">
        <header class="header-section">
            <div>
                <h1>Processed Receipts Report</h1>
                <p style="color:#555; margin-top:5px; font-size:0.8rem; text-transform:uppercase; letter-spacing: 2px;">
                    Archived Inventory Intake Records
                </p>
            </div>
        </header>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Process Date</th>
                                <th>Product ID</th>
                                <th>Product Name</th>
                                <th>Quantity</th>
                                <th>Unit Price</th>
                                <th>Total Amount</th>
                                <th>Log Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="order-id"><%# Eval("oid")%></td>
                        <td style="color:#888;"><%# Eval("odate")%></td>
                        <td style="color:#666;"><%# Eval("pid")%></td>
                        <td class="product-name"><%# Eval("pname")%></td>
                        <td style="font-weight:700;"><%# Eval("quantity")%></td>
                        <td>₹<%# Eval("price")%></td>
                        <td class="total-hl">₹<%# Eval("total_amt")%></td>
                        <td>
                            <span class="status-pill-received">Success / Received</span>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
