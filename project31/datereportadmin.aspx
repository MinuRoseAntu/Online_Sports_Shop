<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="datereportadmin.aspx.cs" Inherits="project31.datereportadmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
   <style type="text/css">
    :root {
        --kinetic-green: #3AF27E; 
        --matte-black: #050505;
        --deep-gray: #111111;
        --glass: rgba(255, 255, 255, 0.03);
        --border-glow: rgba(58, 242, 126, 0.2);
        --text-main: #FFFFFF;
        --text-neon: #3AF27E;
    }

    /* Global Body Styling */
    body { 
        background-color: var(--matte-black); 
        font-family: 'Inter', sans-serif; 
        color: var(--text-main);
        margin: 0;
        padding: 40px;
    }

    .report-portal { max-width: 1200px; margin: 0 auto; }

    /* Performance Header */
    .header-section {
        border-left: 4px solid var(--kinetic-green);
        padding-left: 20px;
        margin-bottom: 40px;
    }
    .header-section h1 {
        font-family: 'Syncopate', sans-serif;
        font-size: 2.2rem;
        text-transform: uppercase;
        margin: 0;
        letter-spacing: -1px;
        background: linear-gradient(to right, #fff, #666);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    .header-section p { 
        color: #444; 
        font-size: 0.8rem; 
        text-transform: uppercase; 
        margin-top: 5px; 
        letter-spacing: 2px; 
        font-weight: 700; 
    }

    /* Metric Analytics Grid (Filtered Results) */
    .metric-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .metric-card {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.05);
        padding: 20px;
        border-left: 3px solid var(--kinetic-green);
        transition: transform 0.3s ease;
    }

    .metric-card:hover {
        transform: translateY(-5px);
    }

    .metric-label {
        display: block;
        font-size: 0.65rem;
        text-transform: uppercase;
        color: #666;
        letter-spacing: 1px;
        margin-bottom: 5px;
    }

    .metric-value {
        font-family: 'Syncopate', sans-serif;
        font-size: 1.2rem;
        font-weight: 700;
    }

    .text-neon { color: var(--text-neon); }

    /* Filter Panel */
    .filter-panel {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.05);
        padding: 30px;
        margin-bottom: 40px;
        display: flex;
        gap: 25px;
        align-items: flex-end;
        backdrop-filter: blur(10px);
    }

    .input-group { display: flex; flex-direction: column; gap: 10px; flex: 1; }
    .label-text {
        font-size: 0.65rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 1.5px;
        color: #666;
    }

    /* Modern Date Input Styling */
    input[type="date"] {
        background: #000;
        border: 1px solid #222;
        color: var(--kinetic-green);
        padding: 14px;
        font-family: 'Inter', sans-serif;
        font-weight: 700;
        outline: none;
        width: 100%;
        transition: 0.3s;
    }
    input[type="date"]:focus { 
        border-color: var(--kinetic-green); 
        box-shadow: 0 0 15px var(--border-glow); 
    }

    .btn-view {
        background: var(--kinetic-green);
        color: #000;
        border: none;
        padding: 16px 45px;
        font-weight: 900;
        text-transform: uppercase;
        cursor: pointer;
        clip-path: polygon(0 0, 100% 0, 94% 100%, 0% 100%);
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }
    .btn-view:hover { 
        background: #fff; 
        transform: translateY(-2px); 
        box-shadow: 0 5px 20px var(--border-glow); 
    }

    /* Data Stream Table */
    .table-container {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.05);
        padding: 10px;
    }

    .data-stream {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 8px;
    }

    .data-stream th {
        text-align: left;
        padding: 20px;
        font-size: 0.65rem;
        text-transform: uppercase;
        letter-spacing: 2px;
        color: #555;
        border-bottom: 1px solid #222;
    }

    .data-stream tr {
        background: var(--glass);
        transition: 0.3s;
    }

    .data-stream tr:hover { 
        background: rgba(58, 242, 126, 0.05); 
        transform: scale(1.005);
    }

    .data-stream td {
        padding: 20px;
        border-top: 1px solid rgba(255,255,255,0.02);
        font-size: 0.95rem;
    }

    /* Specialized Table Cells */
    .id-cell { 
        color: var(--kinetic-green); 
        font-family: monospace; 
        font-weight: 700; 
        border-left: 2px solid var(--kinetic-green); 
    }
    .product-cell { font-weight: 900; text-transform: uppercase; color: #eee; }
    .price-cell { color: var(--kinetic-green); font-weight: 900; font-size: 1.1rem; }
    .qty-cell { font-weight: 700; color: #888; }
    .timestamp-cell { font-size: 0.85rem; color: #666; font-weight: 600; }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="report-portal">
        <header class="header-section">
            <h1>Order Ledger</h1>
            <p>Chronological Audit / Performance Data / Sales Analytics</p>
        </header>

        <div class="metric-grid">
            <div class="metric-card">
                <span class="metric-label">Monthly Revenue</span>
                <asp:Label ID="lblMonthlyRevenue" runat="server" CssClass="metric-value text-neon" Text="₹ 0.00"></asp:Label>
            </div>
            <div class="metric-card">
                <span class="metric-label">Estimated Profit</span>
                <asp:Label ID="lblProfit" runat="server" CssClass="metric-value" Text="₹ 0.00"></asp:Label>
            </div>
            <div class="metric-card">
                <span class="metric-label">Sales Conversion</span>
                <asp:Label ID="lblSalesPercent" runat="server" CssClass="metric-value" Text="0%"></asp:Label>
            </div>
            <div class="metric-card">
                <span class="metric-label">Order Velocity</span>
                <asp:Label ID="lblOrderPercent" runat="server" CssClass="metric-value" Text="0%"></asp:Label>
            </div>
        </div>

        <section class="filter-panel">
            <div class="input-group">
                <label class="label-text">Origin Date</label>
                <asp:TextBox ID="txtFrom" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <div class="input-group">
                <label class="label-text">Terminal Date</label>
                <asp:TextBox ID="txtTo" runat="server" TextMode="Date"></asp:TextBox>
            </div>
            <asp:Button ID="Button1" runat="server" Text="Execute View" OnClick="Button1_Click" CssClass="btn-view" />
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Timestamp</th>
                                <th>PID</th>
                                <th>Pname</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>TotalAmount</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#<%# Eval("oid") %></td>
                        <td style="color:#666;"><%# Eval("odate", "{0:dd-MM-yyyy}") %></td>
                        <td style="color:#444;">P-<%# Eval("pid") %></td>
                        <td style="font-weight:800; text-transform:uppercase;"><%# Eval("pname") %></td>
                        <td style="font-weight:700; color:#888;"><%# Eval("quantity") %> PCS</td>
                        <td>₹ <%# Eval("price") %></td>
                        <td class="price-cell">₹ <%# Eval("total_amt") %></td>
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

