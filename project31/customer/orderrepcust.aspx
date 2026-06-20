<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="orderrepcust.aspx.cs" Inherits="project31.customer.orderrepcust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --kinetic-green: #3AF27E; 
            --matte-black: #0D0D0D;
            --deep-gray: #1A1A1A;
            --glass: rgba(255, 255, 255, 0.03);
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-main: #FFFFFF;
        }

        /* Container & Typography */
        .order-history-portal { 
            max-width: 1200px; 
            margin: 40px auto; 
            font-family: 'Inter', sans-serif;
            color: var(--text-main);
            padding: 0 20px;
        }

        .header-section {
            border-left: 4px solid var(--kinetic-green);
            padding-left: 20px;
            margin-bottom: 40px;
        }
        .header-section h1 {
            font-family: 'Syncopate', sans-serif;
            font-size: 1.8rem;
            text-transform: uppercase;
            margin: 0;
            letter-spacing: -1px;
        }
        .header-section p { color: #555; font-size: 0.75rem; text-transform: uppercase; margin-top: 5px; letter-spacing: 2px;}

        /* Data Log Table */
        .log-container {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 10px;
            overflow-x: auto;
        }

        .order-log {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 8px;
        }

        .order-log th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.65rem;
            text-transform: uppercase;
            color: #666;
            letter-spacing: 2px;
            border-bottom: 1px solid #333;
        }

        .order-log tr {
            background: var(--glass);
            transition: all 0.3s ease;
        }

        .order-log tr:hover {
            background: rgba(58, 242, 126, 0.05);
            box-shadow: inset 4px 0 0 var(--kinetic-green);
        }

        .order-log td {
            padding: 20px;
            border-top: 1px solid rgba(255,255,255,0.05);
            font-size: 0.9rem;
        }

        /* Specialized Styling */
        .order-id { font-family: monospace; color: var(--kinetic-green); font-weight: 700; }
        .product-name { font-weight: 800; text-transform: uppercase; letter-spacing: 0.5px; }
        .total-amount { color: var(--kinetic-green); font-weight: 900; font-size: 1.1rem; }
        .timestamp { color: #888; font-size: 0.8rem; }
        
        /* Empty Row spacer replacement */
        .portal-footer { margin-top: 30px; height: 1px; background: linear-gradient(90deg, var(--kinetic-green), transparent); width: 100px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   <div class="order-history-portal">
        <header class="header-section">
            <h1>Purchase History</h1>
            <p>Your Gear / Performance Tracking / Order Logs</p>
        </header>

        <div class="log-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="order-log">
                        <thead>
                            <tr>
                                <th>Ref_ID</th>
                                <th>Date</th>
                                <th>Product</th>
                                <th>Qty</th>
                                <th>Unit_Price</th>
                                <th>Final_Total</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>

                <ItemTemplate>
                    <tr>
                        <td class="order-id">#ORD-<%# Eval("oid") %></td>
                        <td class="timestamp"><%# Eval("odate") %></td>
                        <td class="product-name"><%# Eval("pname") %></td>
                        <td style="font-weight: 700;"><%# Eval("quantity") %></td>
                        <td style="color: #888;">₹<%# Eval("price") %></td>
                        <td class="total-amount">₹<%# Eval("total_amt") %></td>
                    </tr>
                </ItemTemplate>

                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
        <div class="portal-footer"></div>
    </div>
</asp:Content>