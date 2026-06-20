<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="deliveryreportcust.aspx.cs" Inherits="project31.customer.deliveryreportcust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --kinetic-green: #3AF27E;
            --sport-black: #0a0a0a;
            --sport-dark-gray: #141414;
        }

        body { background-color: var(--sport-black); font-family: 'Inter', sans-serif; color: #fff; }

        .report-wrapper { padding: 60px 20px; max-width: 1200px; margin: auto; }
        
        .page-header { 
            margin-bottom: 50px;
            border-left: 6px solid var(--sport-neon);
            padding-left: 20px;
        }

        .page-header h1 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2.8rem;
            letter-spacing: -2px;
            margin: 0;
        }

        .header-sub { color: #666; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 2px; font-weight: 700; }

        .report-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
        }

        .delivery-card {
            background: linear-gradient(145deg, #1a1a1a, #0d0d0d);
            border: 1px solid #222;
            border-radius: 24px;
            padding: 30px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .delivery-card:hover {
            transform: translateY(-5px);
            border-color: #333;
        }

        .oid-badge {
            font-family: monospace;
            color: var(--sport-neon);
            font-size: 0.75rem;
            background: rgba(204, 255, 0, 0.1);
            padding: 4px 10px;
            border-radius: 6px;
            display: inline-block;
            margin-bottom: 15px;
        }

        .pname {
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            font-size: 1.3rem;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: block;
            line-height: 1.2;
        }

        .qty-price {
            font-size: 0.9rem;
            color: #aaa;
            margin-bottom: 15px;
        }

        .meta-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #222;
        }

        .date-box { color: #555; font-size: 0.75rem; font-weight: 600; text-transform: uppercase; }

        .status-badge {
            background: rgba(58, 242, 126, 0.1);
            color: var(--kinetic-green);
            border: 1px solid var(--kinetic-green);
            padding: 8px 16px;
            border-radius: 12px;
            font-size: 0.7rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 80px;
            background: rgba(255, 255, 255, 0.03);
            border-radius: 30px;
            border: 2px dashed #222;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper">
        <header class="page-header">
            <span class="header-sub">Shipment Tracking Registry</span>
            <h1>Delivery<br />Report</h1>
        </header>

        <div class="report-grid">
            <asp:Repeater ID="RepeaterReport" runat="server">
                <ItemTemplate>
                    <div class="delivery-card">
                        <span class="oid-badge">ORDER #<%# Eval("oid") %></span>
                        <span class="pname"><%# Eval("pname") %></span>
                        
                        <div class="qty-price">
                            Quantity: <strong><%# Eval("quantity") %></strong> | Total Paid: <strong style="color: #fff;">₹<%# Eval("total_amt") %></strong>
                        </div>
                        
                        <div class="meta-info">
                            <div class="date-box">
                                Delivered On<br />
                                <span style="color:#3AF27E;"><%# Eval("deliverydate") %></span>
                            </div>
                            
                            <span class="status-badge">✓ Delivered</span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <%-- കസ്റ്റമർക്ക് ഡെലിവറി ചെയ്ത ഒരു ഓർഡറും ഇല്ലെങ്കിൽ ഇത് കാണിക്കും --%>
            <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <h2 style="color:#555; text-transform:uppercase;">No Delivered Orders</h2>
                    <p style="color:#333;">Your successfully completed shipments will be listed here.</p>
                </div>
            </asp:PlaceHolder>
        </div>
    </div>
</asp:Content>
