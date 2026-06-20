<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="order.aspx.cs" Inherits="project31.customer.order" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-dark-gray: #1a1a1a;
            --sport-light-gray: #f4f4f4;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #fff;
        }

        .cart-wrapper { padding: 60px 20px; max-width: 1200px; margin: auto; }
        
        .page-header { 
            font-family: 'Montserrat', sans-serif; 
            font-weight: 900; 
            text-transform: uppercase; 
            font-size: 3rem; 
            margin-bottom: 50px;
            letter-spacing: -2px;
            color: #fff;
            border-bottom: 4px solid var(--sport-neon);
            display: inline-block;
            padding-bottom: 10px;
        }

        /* Items section inside grid forced to stack vertically */
        .items-section {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        /* Cart Items Area */
        .cart-item {
            background: var(--sport-dark-gray);
            border-radius: 20px;
            padding: 25px;
            display: flex;
            align-items: center;
            border: 1px solid #333;
            position: relative;
            overflow: hidden;
            box-sizing: border-box;
            width: 100%; /* Ensures it takes full width of container vertically */
        }

        .cart-item:hover { 
            border-color: var(--sport-neon);
            box-shadow: 0 0 20px rgba(204, 255, 0, 0.1);
        }

        /* Image Box */
        .product-img-box {
            width: 120px;
            height: 120px;
            background: #fff; 
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            flex-shrink: 0;
        }

        .product-img-box img { max-width: 90%; height: auto; }

        .item-details { flex-grow: 1; padding: 0 30px; }
        
        /* Aggressive Sport Branding Typography */
        .item-name { 
            font-family: 'Montserrat', sans-serif;
            font-weight: 900; 
            text-transform: uppercase;
            font-size: 1.2rem; 
            line-height: 1.1;
            color: #fff; 
            margin-bottom: 8px; 
            letter-spacing: -0.5px;
        }
        
        /* Technical Label Style for Item Meta */
        .item-meta { 
            background: rgba(204, 255, 0, 0.1);
            color: var(--sport-neon);
            display: inline-block;
            padding: 2px 8px;
            border-radius: 4px;
            font-family: monospace;
            font-weight: bold;
            font-size: 0.75rem; 
            text-transform: uppercase; 
            letter-spacing: 2px; 
            margin-bottom: 10px;
        }

        /* Ready to Ship Badge */
        .item-details::after {
            content: '● IN STOCK';
            font-size: 0.6rem;
            color: #00ff88;
            letter-spacing: 1px;
            font-weight: 800;
            margin-top: 10px;
            display: block;
        }

        .item-price-qty { display: flex; gap: 40px; align-items: baseline; margin-top: 15px; }

        .price-tag { font-weight: 400; color: #fff; font-size: 1.1rem; }
        .price-tag b { color: var(--sport-neon); font-weight: 800; font-size: 1.3rem; }

        .qty-badge {
            background: #333;
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.8rem;
            color: #ccc;
        }

        /* Remove Button Area */
        .action-area {
            flex-shrink: 0;
            margin-left: auto;
        }

        /* Remove Button */
        .btn-remove {
            background: rgba(255, 77, 77, 0.1);
            border: 1px solid #ff4d4d;
            color: #ff4d4d;
            font-size: 0.7rem;
            text-transform: uppercase;
            font-weight: 800;
            cursor: pointer;
            padding: 8px 15px;
            border-radius: 5px;
            transition: 0.3s;
        }
        .btn-remove:hover { background: #ff4d4d; color: #fff; }

        /* Glass Effect Summary Sidebar */
        .summary-card {
            background: linear-gradient(145deg, #141414, #000);
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
            border: 1px solid rgba(255,255,255,0.05);
            color: #fff;
            padding: 40px;
            border-radius: 24px;
            position: sticky;
            top: 20px;
        }

        .summary-title { font-family: 'Montserrat'; font-weight: 900; font-size: 1.8rem; text-transform: uppercase; margin-bottom: 30px; }

        .total-row { display: flex; justify-content: space-between; margin-bottom: 15px; font-size: 1rem; color: #bbb; }
        
        /* Improved Estimated Total Typography */
        .total-amount { 
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            font-size: 3.5rem; 
            color: var(--sport-neon); 
            letter-spacing: -3px; 
            text-shadow: 0 0 15px rgba(204, 255, 0, 0.2);
        }

        /* Buttons */
        .btn-pay {
            background: var(--sport-neon);
            color: #000;
            border: none;
            width: 100%;
            padding: 18px;
            font-weight: 900;
            text-transform: uppercase;
            border-radius: 12px;
            margin-top: 20px;
            cursor: pointer;
            font-size: 1rem;
            box-shadow: 0 10px 20px rgba(204, 255, 0, 0.2);
        }
        .btn-pay:hover { transform: translateY(-3px); box-shadow: 0 15px 30px rgba(204, 255, 0, 0.3); }

        .btn-add-more {
            background: transparent;
            color: #888;
            border: 1px solid #333;
            width: 100%;
            padding: 14px;
            font-weight: 600;
            border-radius: 12px;
            margin-top: 15px;
            cursor: pointer;
        }
        .btn-add-more:hover { border-color: #666; color: #fff; }

        .order-grid { display: grid; grid-template-columns: 1.8fr 1fr; gap: 40px; }

        @media (max-width: 992px) { .order-grid { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-wrapper" aria-orientation="vertical">
        <h1 class="page-header">Shopping Bag</h1>

        <div class="order-grid">
            <div class="items-section">
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <div class="cart-item">
                            <div class="product-img-box">
                                <asp:Image ID="img1" runat="server" 
                                    style="max-width: 90%; height: auto;"
                                    ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("pimage")) %>' />
                            </div>

                            <div class="item-details">
                                <div class="item-meta">REF: #<%# Eval("pid") %></div>
                                <div class="item-name"><%# Eval("pname") %></div>
                                
                                <div style="margin: 10px 0; padding: 10px; background: rgba(255,255,255,0.05); border-radius: 8px; border-left: 3px solid var(--sport-neon);">
                                    <div style="font-size: 0.7rem; color: #888; text-transform: uppercase;">Customization Specs:</div>
                                    <div style="font-size: 0.9rem;">
                                        Name: <b style="color:var(--sport-neon)"><%# Eval("CustomName") ?? "None" %></b> | 
                                        Number: <b style="color:var(--sport-neon)"><%# Eval("CustomNumber") ?? "N/A" %></b>
                                    </div>
                                    
                                    <asp:Image ID="imgLogo" runat="server" 
                                        style="margin-top: 8px; border: 1px solid #444; border-radius: 8px;"
                                        Visible='<%# Eval("Logo") != DBNull.Value %>'
                                        ImageUrl='<%# Eval("Logo") != DBNull.Value ? "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("Logo")) : "" %>' 
                                        Width="100" Height="100" />
                                </div>

                                <div class="item-price-qty">
                                    <span class="price-tag">Price: <b>₹<%# Eval("price") %></b></span>
                                    <span class="qty-badge">QTY: <%# Eval("quantity") %></span>
                                    <span class="price-tag">Total: <b>₹<%# Eval("total_amt") %></b></span>
                                </div>
                            </div>
                            
                            <div class="action-area">
                                <asp:Button ID="btn_delete" OnClick="btn_delete_Click" 
                                    CommandName='<%# Eval("oid") %>' runat="server" 
                                    Text="Remove Item" CssClass="btn-remove" />
                            </div>
                        </div> <%-- ഫയലിൽ മിസ്സായിരുന്ന ക്ലോസിങ് ടാഗ് ഇവിടെ കൃത്യമാക്കിയിട്ടുണ്ട് --%>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="summary-section">
                <div class="summary-card">
                    <h3 class="summary-title">Summary</h3>
                    
                    <div class="total-row">
                        <span>Subtotal</span>
                        <asp:Label ID="Label1" runat="server" Text="$0.00" ForeColor="White"></asp:Label>
                    </div>
                    <div class="total-row">
                        <span>Tax & Shipping</span>
                        <span style="color: var(--sport-neon)">Calculated at checkout</span>
                    </div>
                    
                    <div style="margin: 30px 0; border-top: 1px solid #333; padding-top: 25px;">
                        <div class="total-row" style="color: #fff; font-weight: 800; margin-bottom: 5px;">ESTIMATED TOTAL</div>
                        <div class="total-amount"><asp:Literal ID="litTotal" runat="server" Text="$0.00"></asp:Literal></div>
                    </div>

                    <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Payment" CssClass="btn-pay" />
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="+ Keep Shopping" CssClass="btn-add-more" />
                    
                    <div style="margin-top: 25px;">
                         <asp:Label ID="Label2" runat="server" Text="" ForeColor="#ff4d4d" Font-Bold="true"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>