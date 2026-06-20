<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="vieworder.aspx.cs" Inherits="project31.vieworder" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
 <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --kinetic-green: #3AF27E; 
            --matte-black: #050505; /* Deepest black for neon pop */
            --deep-gray: #111111;
            --glass: rgba(255, 255, 255, 0.05);
            --border-glow: rgba(58, 242, 126, 0.4);
            --text-main: #FFFFFF;
        }

        body { 
            background-color: var(--matte-black); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            margin: 0;
            padding: 40px;
            -webkit-font-smoothing: antialiased;
        }

        .view-portal { max-width: 1400px; margin: 0 auto; }

        /* Elegant Telemetry Header */
        .header-section {
            border-left: 5px solid var(--kinetic-green);
            padding-left: 25px;
            margin-bottom: 50px;
            filter: drop-shadow(0 0 10px var(--border-glow));
        }
        .header-section h1 {
            font-family: 'Syncopate', sans-serif;
            font-size: 2.5rem;
            text-transform: uppercase;
            margin: 0;
            letter-spacing: -1px;
            color: #FFFFFF;
        }

        /* Filter Control Bar */
        .control-bar {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.08);
            padding: 25px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 20px;
            border-radius: 4px;
        }

        .filter-label {
            font-size: 0.75rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--kinetic-green);
        }

        select {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 12px 25px;
            font-family: 'Inter', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            min-width: 250px;
            transition: 0.3s;
        }
        select:focus { border-color: var(--kinetic-green); box-shadow: 0 0 15px var(--border-glow); }

        /* KINETIC NEON GREEN HEADINGS */
        .data-stream th {
            text-align: left;
            padding: 20px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: 900;
            
            /* Neon Green Base */
            color: var(--kinetic-green); 
            border-bottom: 2px solid var(--kinetic-green);
            
            /* Layered Glow for maximum brightness */
            text-shadow: 
                0 0 5px rgba(58, 242, 126, 0.6), 
                0 0 10px rgba(58, 242, 126, 0.3), 
                0 0 20px rgba(58, 242, 126, 0.1);
        }

        /* Data Stream Table */
        .table-container {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.08);
            padding: 10px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        .data-stream {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 12px;
        }

        .data-stream tr {
            background: var(--glass);
            transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), background 0.3s;
        }

        .data-stream tr:hover { 
            background: rgba(255, 255, 255, 0.08); 
            transform: scale(1.005);
            box-shadow: inset 4px 0 0 var(--kinetic-green);
        }

        /* BRIGHTER BODY DATA */
        .data-stream td {
            padding: 18px 20px;
            border-top: 1px solid rgba(255,255,255,0.03);
            font-size: 0.95rem;
            color: #FFFFFF; /* High Brightness White */
        }

        /* Cell Highlights */
        .id-cell { 
            color: var(--kinetic-green); 
            font-family: monospace; 
            font-weight: 700; 
            background: rgba(58, 242, 126, 0.12);
            padding: 4px 10px;
            border: 1px solid rgba(58, 242, 126, 0.3);
        }
        .product-cell { font-weight: 900; text-transform: uppercase; color: #FFF; }
        .price-cell { color: #BBB; font-weight: 700; }
        .total-cell { color: var(--kinetic-green); font-weight: 900; font-size: 1.1rem; }
        
        .status-pill {
            display: inline-block;
            padding: 5px 15px;
            background: rgba(58, 242, 126, 0.1);
            border: 1px solid var(--kinetic-green);
            color: var(--kinetic-green);
            font-size: 0.7rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Submit Button */
        .btn-confirm {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 18px 60px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 30px;
            clip-path: polygon(0 0, 100% 0, 94% 100%, 0% 100%);
            transition: 0.3s;
        }
        .btn-confirm:hover { background: #fff; transform: translateY(-3px); box-shadow: 0 0 25px var(--kinetic-green); }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="view-portal">
        <header class="header-section">
            <h1>Order by Customer</h1>
          
        </header>

        <section class="control-bar">
            <span class="filter-label">Filter Customer:</span>
            <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="true" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
            </asp:DropDownList>
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Order Date</th>
                                <th>PID</th>
                                <th>PNAME</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Total_Amt</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#ORD-<%# Eval("oid")%></td>
                        <td style="color:#666;"><%# Eval("odate")%></td>
                        <td style="color:#444; font-size:0.8rem;">P-<%# Eval("pid")%></td>
                        <td class="product-cell"><%# Eval("pname")%></td>
                        <td style="font-weight:700;"><%# Eval("quantity")%></td>
                        <td class="price-cell">₹<%# Eval("price")%></td>
                        <td class="total-cell">₹<%# Eval("total_amt")%></td>
                        <td><span class="status-pill"><%# Eval("status")%></span></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>

        <div style="text-align: left;">
            <asp:Button ID="Button1" runat="server" Text="Submit" CssClass="btn-confirm" />
        </div>
    </div>
</asp:Content>
