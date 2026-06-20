<%@ Page Title="Product Details | SPORTLUX" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="singleproduct.aspx.cs" Inherits="project31.customer.singleproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@800;900&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <script type="text/javascript">
        function calTotalAmount() {
            // Get quantity from TextBox4
            var quantity = parseInt(document.getElementById('<%=TextBox4.ClientID%>').value) || 0;
            // Get offer price from Label3
            var offerprice = parseInt(document.getElementById('<%=Label3.ClientID%>').innerText) || 0;

            var totalAmount = quantity * offerprice;
            // Set total to TextBox3
            document.getElementById('<%=TextBox3.ClientID%>').value = totalAmount;
        }
    </script>

    <style>
        :root {
            --neon: #00ff88;
            --bg-dark: #050608;
            --glass: rgba(10, 10, 15, 0.8);
            --border: rgba(255, 255, 255, 0.08);
            --input-bg: rgba(0, 0, 0, 0.4);
        }

        .product-container {
            font-family: 'Inter', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 60px 20px;
            color: white;
            background-color: var(--bg-dark);
            background-image: linear-gradient(rgba(0, 255, 136, 0.02) 1px, transparent 1px), linear-gradient(90deg, rgba(0, 255, 136, 0.02) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        .product-card {
            width: 100%; max-width: 1000px;
            background: var(--glass);
            backdrop-filter: blur(30px);
            border: 1px solid var(--border);
            border-radius: 30px;
            padding: 40px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            box-shadow: 0 50px 100px rgba(0, 0, 0, 0.9);
        }

        .product-image-wrapper {
            background: #000; border-radius: 20px; overflow: hidden;
            border: 1px solid var(--border); height: 500px; display: flex;
        }

        .product-image-wrapper img {
            width: 100%; height: 100%; object-fit: cover;
            transition: transform 0.6s cubic-bezier(0.33, 1, 0.68, 1);
        }

        .product-image-wrapper:hover img { transform: scale(1.08); }

        .brand-tag { color: var(--neon); text-transform: uppercase; font-size: 11px; letter-spacing: 3px; font-weight: 800; margin-bottom: 10px; }
        .product-name { font-family: 'Montserrat', sans-serif; font-size: 42px; font-weight: 900; margin-bottom: 5px; line-height: 1; letter-spacing: -1px; }

        /* New Pricing Styles */
        .price-section { display: flex; align-items: baseline; gap: 15px; margin-bottom: 20px; }
        .old-price { font-size: 18px; color: rgba(255,255,255,0.4); text-decoration: line-through; }
        .offer-price-val { font-size: 32px; font-weight: 800; color: var(--neon); }

        .description-box {
            background: transparent !important; border: none !important;
            color: rgba(255,255,255,0.6) !important; font-size: 15px;
            line-height: 1.6; resize: none; width: 100%; margin-bottom: 20px;
        }

        .control-group { margin-bottom: 15px; }
        .control-label { font-size: 10px; text-transform: uppercase; color: var(--neon); font-weight: 700; margin-bottom: 8px; display: block; letter-spacing: 1px; }

        .custom-input {
            background: var(--input-bg) !important; border: 1px solid var(--border) !important;
            border-radius: 12px !important; padding: 12px 15px !important;
            color: #fff !important; width: 100%; font-size: 14px;
        }

        .total-highlight { border: 1px solid var(--neon) !important; color: var(--neon) !important; font-weight: 900 !important; font-size: 20px !important; }

        .btn-container { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 30px; }
        .btn-action { padding: 18px; border-radius: 15px; font-weight: 900; text-transform: uppercase; cursor: pointer; border: none; font-size: 12px; }
        .btn-secondary { background: rgba(255,255,255,0.05); color: white; border: 1px solid var(--border); }
        .btn-primary { background: var(--neon); color: #000; box-shadow: 0 10px 20px rgba(0, 255, 136, 0.2); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">
        <div class="product-card">
            <div class="product-image-wrapper">
                <asp:Image ID="Image1" runat="server" />
            </div>

            <div class="product-info">
                <div class="brand-tag">
                    <asp:Label ID="Label2" runat="server" Text="SportLux"></asp:Label>
                </div>
                <h1 class="product-name">
                    <asp:Label ID="Label1" runat="server"></asp:Label>
                </h1>

                <div class="price-section">
                    <span class="old-price">₹<asp:TextBox ID="lblOriginalPrice" runat="server" ReadOnly="True" style="background:transparent; border:none; color:inherit; width:80px; text-decoration:line-through;"></asp:TextBox></span>
                    <span class="offer-price-val">₹<asp:Label ID="Label3" runat="server"></asp:Label></span>
                    <span style="background: var(--neon); color: #000; font-size: 10px; padding: 2px 8px; border-radius: 4px; font-weight: 900;">10% OFF</span>
                </div>

                <asp:TextBox ID="lblDesc" runat="server" ReadOnly="True" TextMode="MultiLine" CssClass="description-box" Rows="3"></asp:TextBox>

                <hr style="border: 0; border-top: 1px solid var(--border); margin: 15px 0 25px 0;" />

                <div class="control-group">
                    <span class="control-label">Available Size</span>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="custom-input">
                        
                    </asp:DropDownList>
                </div>

                <div class="control-group">
                    <span class="control-label">Quantity</span>
                    <asp:TextBox ID="TextBox4" runat="server" oninput="calTotalAmount()" CssClass="custom-input" placeholder="1" TextMode="Number"></asp:TextBox>
                </div>

                <div class="control-group">
                    <span class="control-label">Total Amount</span>
                    <asp:TextBox ID="TextBox3" runat="server" ReadOnly="True" CssClass="custom-input total-highlight"></asp:TextBox>
                </div>

                <div class="delivery-area">
                    <label class="control-label">Check Delivery</label>
                    <div style="display: flex; gap: 10px; margin-top: 10px;">
                        <asp:TextBox ID="txtPincode" runat="server" CssClass="custom-input" placeholder="Enter Pincode" style="flex: 1;"></asp:TextBox>
                        <asp:Button ID="btnCheckPin" runat="server" Text="CHECK" OnClick="btnCheckPin_Click" CssClass="btn-action btn-secondary" style="padding: 12px 25px; border-radius: 12px;" />
                    </div>
                    <div id="divDeliveryResult" runat="server" style="display:none; margin-top:15px; padding: 15px; background: rgba(0,255,136,0.05); border-radius: 12px; border: 1px solid rgba(0,255,136,0.1);">
                        <div style="font-size:14px; color: rgba(255,255,255,0.8);">
                            Delivery by <asp:Label ID="lblDeliveryInfo" runat="server" style="font-weight:700; color: #fff;"></asp:Label> |
                            Charge: <asp:Label ID="lblCharge" runat="server" style="color: var(--neon); font-weight:800;"></asp:Label>
                        </div>
                    </div>
                </div>

                <asp:Label ID="lblexists" runat="server" style="display:block; margin-top:10px;"></asp:Label>
                
                <div class="btn-container">
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add To Cart" CssClass="btn-action btn-primary" />
                    <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Buy Now" CssClass="btn-action btn-primary" />
                    <asp:Button ID="Button3" runat="server" CommandArgument='<%# Eval("oid") %>' OnClick="Button3_Click" Text="Customization" CssClass="btn-action btn-primary" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>