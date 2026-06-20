<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="Feedbackreapeater_cust.aspx.cs" Inherits="project31.customer.Feedbackreapeater_cust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --kinetic-green: #3AF27E; 
            --matte-black: #050505;
            --deep-gray: #111111;
            --glass: rgba(255, 255, 255, 0.03);
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-main: #FFFFFF;
        }

        .feedback-portal { 
            max-width: 1200px; 
            margin: 40px auto; 
            font-family: 'Inter', sans-serif;
            color: var(--text-main);
            padding: 0 20px;
        }

        /* Kinetic Header */
        .header-section {
            border-left: 4px solid var(--kinetic-green);
            padding-left: 20px;
            margin-bottom: 40px;
        }
        .header-section h2 {
            font-family: 'Syncopate', sans-serif;
            font-size: 1.8rem;
            text-transform: uppercase;
            margin: 0;
            letter-spacing: -1px;
        }
        .header-section p { color: #555; font-size: 0.75rem; text-transform: uppercase; margin-top: 5px; letter-spacing: 2px;}

        /* Registry Table Styling */
        .registry-container {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.05);
            padding: 10px;
            overflow-x: auto;
        }

        .performance-log {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 8px;
        }

        .performance-log th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.65rem;
            text-transform: uppercase;
            color: #444;
            letter-spacing: 2px;
            border-bottom: 1px solid #222;
        }

        .performance-log tr {
            background: var(--glass);
            transition: all 0.3s ease;
        }

        .performance-log tr:hover {
            background: rgba(58, 242, 126, 0.05);
            box-shadow: inset 4px 0 0 var(--kinetic-green);
        }

        .performance-log td {
            padding: 18px 20px;
            border-top: 1px solid rgba(255,255,255,0.02);
            font-size: 0.9rem;
        }

        /* Identity Styling */
        .id-cell { font-family: monospace; color: var(--kinetic-green); font-weight: 700; }
        .product-cell { font-weight: 800; text-transform: uppercase; }
        .price-col { color: var(--kinetic-green); font-weight: 900; }

        /* Performance Feedback Button */
        .btn-feedback-action {
            background: transparent;
            border: 1px solid var(--kinetic-green);
            color: var(--kinetic-green);
            padding: 8px 20px;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 0.7rem;
            cursor: pointer;
            letter-spacing: 1px;
            transition: all 0.3s;
            clip-path: polygon(0 0, 100% 0, 90% 100%, 0% 100%);
        }

        .btn-feedback-action:hover {
            background: var(--kinetic-green);
            color: #000;
            box-shadow: 0 0 15px var(--border-glow);
            transform: translateY(-2px);
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="feedback-portal">
        <header class="header-section">
            <h2>Order <span style="color:var(--kinetic-green)">FEEDBACK</span></h2>
            <p>Gear Review / Athlete Insights / Performance Rating</p>
        </header>

        <div class="registry-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="performance-log" id="example">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Product</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Total</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#<%# Eval("oid") %></td>
                        <td style="color:#666;"><%# Eval("odate") %></td>
                        <td class="product-cell"><%# Eval("pname") %></td>
                        <td style="font-weight:700;"><%# Eval("quantity") %></td>
                        <td style="color:#aaa;">₹<%# Eval("price") %></td>
                        <td class="price-col">₹<%# Eval("total_amt") %></td>
                        <td>
                            <asp:Button ID="btn_feedback" OnClick="btn_feedback_Click" 
                                CommandName='<%# Eval("oid") %>' runat="server" 
                                Text="Feedback" CssClass="btn-feedback-action" />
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
