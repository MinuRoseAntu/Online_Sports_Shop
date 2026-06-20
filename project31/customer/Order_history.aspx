<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="Order_history.aspx.cs" Inherits="project31.customer.Order_history" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #080808;
            --sport-card: #121212;
            --sport-border: #222;
        }

        body {
            background-color: var(--sport-black);
            font-family: 'Inter', sans-serif;
            color: #fff;
        }

        .history-container {
            padding: 60px 20px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 40px;
        }

        .section-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: -1px;
            font-size: 2.5rem;
            margin: 0;
        }

        .title-accent {
            height: 4px;
            width: 50px;
            background: var(--sport-neon);
        }

        /* Elegant Order Card */
        .order-card {
            background: var(--sport-card);
            border: 1px solid var(--sport-border);
            margin-bottom: 25px;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .order-card:hover {
            border-color: var(--sport-neon);
            box-shadow: 0 10px 30px rgba(204, 255, 0, 0.05);
            transform: translateY(-2px);
        }

        /* Top Bar of Card */
        .order-meta-header {
            background: #1a1a1a;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            border-bottom: 1px solid var(--sport-border);
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: #888;
        }

        .order-meta-header b { color: #fff; margin-left: 5px; }

        .order-content {
            padding: 25px;
            display: grid;
            grid-template-columns: 120px 1fr 180px;
            align-items: center;
            gap: 30px;
        }

        /* Image Display */
        .product-img-box {
            width: 120px;
            height: 120px;
            background: #fff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 10px;
            overflow: hidden;
        }

        .product-img {
            max-width: 100%;
            height: auto;
            mix-blend-mode: multiply;
        }

        /* Info Styling */
        .product-name {
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            font-size: 1.3rem;
            text-transform: uppercase;
            margin: 0 0 8px 0;
            color: #fff;
        }

        .sku-label {
            font-size: 0.7rem;
            color: #555;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: block;
            margin-bottom: 10px;
        }

        .qty-info {
            font-size: 0.9rem;
            color: #bbb;
        }

        .qty-info b { color: var(--sport-neon); }

        /* Pricing and Status */
        .order-action-zone {
            text-align: right;
            border-left: 1px solid #222;
            padding-left: 30px;
        }

        .status-pill {
            display: inline-block;
            font-size: 0.65rem;
            font-weight: 900;
            text-transform: uppercase;
            color: var(--sport-neon);
            background: rgba(204, 255, 0, 0.1);
            padding: 6px 12px;
            border-radius: 4px;
            border: 1px solid var(--sport-neon);
            margin-bottom: 15px;
        }

        .price-total {
            display: block;
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 1.8rem;
            color: #fff;
            line-height: 1;
        }

        .unit-price {
            font-size: 0.75rem;
            color: #555;
            margin-top: 5px;
            display: block;
        }

        @media (max-width: 850px) {
            .order-content {
                grid-template-columns: 1fr;
                text-align: center;
            }
            .product-img-box { margin: 0 auto; }
            .order-action-zone {
                border-left: none;
                border-top: 1px solid #222;
                padding: 20px 0 0 0;
                text-align: center;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="history-container">
        <div class="section-header">
            <div class="title-accent"></div>
            <h2 class="section-title">Order History</h2>
        </div>

        <asp:Repeater ID="Repeater1" runat="server">
            <ItemTemplate>
                <div class="order-card">
                    <div class="order-meta-header">
                        <div>Ref: <b>#<%# Eval("oid") %></b></div>
                        <div>Status: <b>Delivered</b></div>
                        <div>Date: <b><%# Eval("odate", "{0:dd MMM yyyy}") %></b></div>
                    </div>

                    <div class="order-content">
                        <div class="product-img-box">
                            <asp:Image ID="Image2" runat="server" CssClass="product-img"
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("pimage")) %>' />
                        </div>

                        <div class="product-info">
                            <span class="sku-label">SKU ID: <%# Eval("pid") %></span>
                            <h3 class="product-name"><%# Eval("pname") %></h3>
                            <p class="qty-info">Ordered Quantity: <b><%# Eval("quantity") %> Units</b></p>
                        </div>

                        <div class="order-action-zone">
                            <div class="status-pill">Successful Delivery</div>
                            <span class="price-total">₹<%# Eval("total_amt") %></span>
                            <span class="unit-price">₹<%# Eval("price") %> per item</span>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                <asp:PlaceHolder runat="server" Visible='<%# Repeater1.Items.Count == 0 %>'>
                    <div style="text-align:center; padding: 100px 0; color: #444;">
                        <i class="fas fa-box-open" style="font-size: 3rem; margin-bottom: 20px; display:block;"></i>
                        <p>Your history is currently empty.</p>
                    </div>
                </asp:PlaceHolder>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>