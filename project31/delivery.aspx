<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="delivery.aspx.cs" Inherits="project31.viewbooking" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
 <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
   <style type="text/css">
    :root {
        --kinetic-green: #3AF27E; 
        --matte-black: #050505; /* Deeper black for high contrast */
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

    .fulfillment-portal { max-width: 1400px; margin: 0 auto; }

    /* Elegant Telemetry Header */
    .header-section {
        border-left: 5px solid var(--kinetic-green);
        padding-left: 25px;
        margin-bottom: 50px;
        display: flex;
        justify-content: space-between;
        align-items: flex-end;
    }

    .header-section h1 {
        font-family: 'Syncopate', sans-serif;
        font-size: 2.5rem;
        text-transform: uppercase;
        margin: 0;
        letter-spacing: -1px;
        color: #FFFFFF;
        text-shadow: 0 0 15px rgba(58, 242, 126, 0.2);
    }

    /* KINETIC NEON HEADINGS */
    .data-stream th {
        text-align: left;
        padding: 20px;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 3px;
        font-weight: 900;
        
        /* High-Visibility Neon Green */
        color: var(--kinetic-green); 
        border-bottom: 2px solid var(--kinetic-green);
        
        /* Layered Glow Effect */
        text-shadow: 
            0 0 5px rgba(58, 242, 126, 0.5), 
            0 0 10px rgba(58, 242, 126, 0.2);
    }

    /* Elegant Data Container */
    .table-container {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.08);
        padding: 10px;
        position: relative;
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
        transform: scale(1.005); /* Subtle lift effect */
        box-shadow: inset 4px 0 0 var(--kinetic-green);
    }

    /* BRIGHTER BODY DATA */
    .data-stream td {
        padding: 18px 20px;
        border-top: 1px solid rgba(255,255,255,0.03);
        font-size: 0.95rem;
        color: #FFFFFF; /* High-brightness pure white */
    }

    /* High Visibility Text Highlights */
    .order-id { 
        font-family: monospace; 
        color: var(--kinetic-green); 
        font-weight: 700; 
        background: rgba(58, 242, 126, 0.1);
        padding: 4px 8px;
        border-radius: 2px;
    }
    .product-name { font-weight: 900; text-transform: uppercase; color: #FFF; }
    .total-hl { color: var(--kinetic-green); font-weight: 900; font-size: 1.1rem; }

    /* Delivery Action Button */
    .btn-delivery {
        background: var(--kinetic-green);
        color: #000;
        border: none;
        padding: 12px 25px;
        font-weight: 900;
        text-transform: uppercase;
        font-size: 0.75rem;
        cursor: pointer;
        transition: 0.3s;
        clip-path: polygon(0 0, 100% 0, 92% 100%, 0% 100%);
    }

    .btn-delivery:hover {
        background: #fff;
        transform: translateY(-2px);
        box-shadow: 0 0 20px var(--kinetic-green);
    }

    .label-ghost { font-size: 0.7rem; color: #888; text-transform: uppercase; margin-right: 4px; font-weight: 700; }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="fulfillment-portal">
        <header class="header-section">
            <div>
                <h1>Delivery</h1>
                <p style="color:#555; margin-top:5px; font-size:0.8rem; text-transform:uppercase; letter-spacing: 2px;">
                  
                </p>
            </div>
         
        </header>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>Order_ID</th>
                                <th>Date</th>
                                <th>Cust_ID</th>
                                <th>Product_ID</th>
                                <th>Product Name</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total_Amount</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="order-id"><%# Eval("oid") %></td>
                        <td style="color:#888; font-size:0.8rem;"><%# Eval("odate") %></td>
                        <td><span class="label-ghost">ID:</span><%# Eval("custid") %></td>
                        <td><span class="label-ghost">PID:</span><%# Eval("pid") %></td>
                        <td class="product-name"><%# Eval("pname") %></td>
                        <td style="font-weight:700;"><%# Eval("quantity") %></td>
                        <td>₹<%# Eval("price") %></td>
                        <td class="total-hl">₹<%# Eval("total_amt") %></td>
                        <td>
                            <asp:Button ID="btn_delivery" OnClick="btn_delivery_Click"  
                                CommandName='<%# Eval("oid") %>' runat="server" Text="Delivery"  
                                CssClass="btn-delivery" OnClientClick="return confirm('Confirm FINAL DELIVERY for this order?');" />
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
