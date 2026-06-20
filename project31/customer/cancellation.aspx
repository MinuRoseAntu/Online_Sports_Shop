<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="cancellation.aspx.cs" Inherits="project31.customer.cancellation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style type="text/css">
        .cancel-page {
            padding: 40px 20px;
            background-color: #050608;
            min-height: 80vh;
            font-family: 'Inter', sans-serif;
            color: white;
        }

        /* Header Styling */
        .page-header { margin-bottom: 30px; border-left: 4px solid #00ff88; padding-left: 20px; }
        .page-header h2 { font-family: 'Montserrat', sans-serif; font-weight: 900; text-transform: uppercase; letter-spacing: -1px; font-size: 32px; margin: 0; }
        .page-header p { color: rgba(255,255,255,0.5); font-size: 14px; margin-top: 5px; }

        /* Banner */
        .info-banner {
            background: rgba(255, 50, 50, 0.1);
            border: 1px solid rgba(255, 50, 50, 0.2);
            padding: 15px; border-radius: 12px; margin-bottom: 25px;
            font-size: 13px; color: #ff6b6b; display: flex; align-items: center; gap: 10px;
        }

        /* Glass Card */
        .cancel-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 20px; overflow-x: auto;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        /* Table Styling */
        #example { width: 100%; border-collapse: collapse; border: none; }
        #example thead { background: rgba(0, 255, 136, 0.05); }
        #example th {
            padding: 18px; text-align: left; font-size: 11px; text-transform: uppercase;
            letter-spacing: 2px; color: #00ff88; font-weight: 700; border-bottom: 1px solid rgba(0, 255, 136, 0.2);
        }
        #example td { padding: 18px; font-size: 14px; border-bottom: 1px solid rgba(255,255,255,0.05); vertical-align: middle; }
        #example tr:hover { background: rgba(255,255,255,0.02); }

        /* Cancel Button */
        .btn-cancel-action {
            background: transparent !important;
            border: 1px solid #ff4757 !important;
            color: #ff4757 !important;
            padding: 8px 16px !important;
            border-radius: 8px !important;
            font-weight: 700 !important;
            text-transform: uppercase !important;
            font-size: 10px !important;
            cursor: pointer !important;
            transition: all 0.3s ease !important;
        }
        .btn-cancel-action:hover {
            background: #ff4757 !important;
            color: white !important;
            box-shadow: 0 0 15px rgba(255, 71, 87, 0.4) !important;
        }

        .price-col { font-weight: 600; color: #00ff88; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cancel-page">
        <div class="page-header">
            <h2>Order <span style="color:#00ff88">Cancellation</span></h2>
            <p>Review your active bookings and manage cancellations.</p>
        </div>

        <div class="info-banner">
            <strong>⚠️ Note:</strong> Refunds are processed within 48 hours after successful cancellation.
        </div>

        <div class="cancel-card">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table id="example">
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
                        <td>#<%# Eval("oid") %></td>
                        <td><%# Eval("odate") %></td>
                        <td style="font-weight:600;"><%# Eval("pname") %></td>
                        <td><%# Eval("quantity") %></td>
                        <td>₹<%# Eval("price") %></td>
                        <td class="price-col">₹<%# Eval("total_amt") %></td>
                        <td>
                            <asp:Button ID="btn_cancel" OnClick="btn_cancel_Click" 
                                CommandName='<%# Eval("oid") %>' runat="server" 
                                Text="Cancel Order" CssClass="btn-cancel-action" />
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