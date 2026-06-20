<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="Payment_History.aspx.cs" Inherits="project31.customer.Payment_History" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            /* SportLux Primary Colors */
            --sport-neon: #ccff00; /* High-viz Yellow/Lime */
            --sport-black: #080808;
            --sport-card: #141414;
            --sport-gray: #555;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #ffffff;
            /* Subtle glow effect using neon instead of blue */
            background-image: radial-gradient(circle at 10% 20%, rgba(204, 255, 0, 0.03) 0%, transparent 40%);
        }

        .payment-wrapper { padding: 60px 20px; max-width: 1100px; margin: auto; }

        .page-header {
            margin-bottom: 50px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .page-header h2 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2.5rem;
            letter-spacing: -1.5px;
            margin: 0;
            color: #fff;
        }

        /* Updated to Neon */
        .header-line { height: 6px; width: 60px; background: var(--sport-neon); border-radius: 2px; }

        .payment-list { display: flex; flex-direction: column; gap: 15px; }

        .payment-card {
            background: var(--sport-card);
            border: 1px solid #222;
            border-radius: 16px;
            padding: 20px 30px;
            display: grid;
            grid-template-columns: 0.8fr 1.5fr 2fr 1fr 1.2fr;
            align-items: center;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .payment-card:hover {
            /* Glow effect on hover */
            border-color: var(--sport-neon);
            transform: scale(1.01);
            background: #1a1a1a;
            box-shadow: 0 10px 30px rgba(204, 255, 0, 0.08);
        }

        .order-tag {
            font-weight: 800;
            color: #444;
            font-size: 0.8rem;
            letter-spacing: 1px;
            font-family: monospace;
        }

        .product-cell { display: flex; align-items: center; gap: 20px; }
        
        .img-container {
            width: 80px;
            height: 60px;
            background: #fff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            padding: 5px;
        }
        
        .prod-img { max-width: 90%; height: auto; mix-blend-mode: multiply; }

        .prod-name { font-weight: 800; font-size: 1rem; color: #fff; text-transform: uppercase; }

        .meta-text { color: var(--sport-gray); font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1px; }
        .date-text { font-size: 0.95rem; font-weight: 600; color: #ddd; }

        /* Amount Styling - Swapped to Neon */
        .amount-text {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 1.4rem;
            color: var(--sport-neon);
            text-align: right;
        }

        /* Status Badge - Swapped to Neon */
        .status-pill {
            background: rgba(204, 255, 0, 0.1);
            color: var(--sport-neon);
            padding: 8px 20px;
            border-radius: 4px; /* More aggressive/sporty square edges */
            font-size: 0.75rem;
            font-weight: 900;
            text-transform: uppercase;
            border: 1px solid var(--sport-neon);
            display: inline-block;
            text-align: center;
            letter-spacing: 1px;
        }

        @media (max-width: 900px) {
            .payment-card { grid-template-columns: 1fr 1fr; gap: 20px; padding: 20px; }
            .order-tag, .date-text { grid-column: span 1; }
            .product-cell { grid-column: span 2; }
            .amount-text { text-align: left; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="payment-wrapper">
        <div class="page-header">
            <div class="header-line"></div>
            <h2>Transaction History</h2>
        </div>

        <div class="payment-list">
            <asp:Repeater ID="RepeaterPayment" runat="server">
                <ItemTemplate>
                    <div class="payment-card">
                        <div class="order-tag">#<%# Eval("oid") %></div>

                        <div class="date-text">
                            <span class="meta-text" style="display:block; font-size: 0.6rem; margin-bottom: 4px;">Verified Date</span>
                            <%# Eval("odate", "{0:dd MMM yyyy}") %>
                        </div>

                        <div class="product-cell">
                            <div class="img-container">
                                <asp:Image ID="imgProd" runat="server" CssClass="prod-img"
                                    ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("pimage")) %>' />
                            </div>
                            <div>
                                <div class="prod-name"><%# Eval("pname") %></div>
                                <div class="meta-text" style="font-size: 0.65rem;">Qty: <%# Eval("quantity") %></div>
                            </div>
                        </div>

                        <div class="amount-text">
                             ₹<%# Eval("total_amt") %>
                        </div>

                        <div style="text-align: right;">
                            <span class="status-pill">Successful</span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>