<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="cancelreport.aspx.cs" Inherits="project31.customer.cancelreport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;700;900&family=Montserrat:wght@800&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --lux-red: #ff4747;
            --lux-black: #0f0f0f;
            --lux-gray: #1e1e1e;
            --lux-text-dim: #a0a0a0;
        }

        body { 
            background-color: var(--lux-black); 
            font-family: 'Inter', sans-serif; 
            color: #ffffff;
        }

        .report-container { 
            padding: 60px 20px; 
            max-width: 1100px; 
            margin: auto; 
        }

        .header-section {
            margin-bottom: 40px;
            border-left: 4px solid var(--lux-red);
            padding-left: 20px;
        }

        .page-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 2.2rem;
            letter-spacing: -1px;
            margin: 0;
        }

        .page-subtitle {
            color: var(--lux-text-dim);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        /* Table Styling */
        .lux-table-container {
            background: var(--lux-gray);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid #333;
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        .lux-table {
            width: 100%;
            border-collapse: collapse;
            color: #fff;
        }

        .lux-table thead {
            background: #252525;
        }

        .lux-table th {
            padding: 20px;
            text-align: left;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--lux-red);
            border-bottom: 1px solid #333;
        }

        .lux-table td {
            padding: 18px 20px;
            font-size: 0.9rem;
            border-bottom: 1px solid #2a2a2a;
            color: #e0e0e0;
        }

        .lux-table tr:hover {
            background: #252525;
        }

        .order-id {
            font-weight: 700;
            color: #fff;
        }

        .price-text {
            font-family: 'Montserrat', sans-serif;
            font-weight: 700;
        }

        .status-pill {
            background: rgba(255, 71, 71, 0.1);
            color: var(--lux-red);
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.7rem;
            font-weight: 800;
            text-transform: uppercase;
            border: 1px solid var(--lux-red);
        }

        /* Empty State */
        .empty-msg {
            padding: 100px 0;
            text-align: center;
            color: var(--lux-text-dim);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="header-section">
            <p class="page-subtitle">Activity Logs</p>
            <h1 class="page-title">Cancellation Report</h1>
        </div>

        <div class="lux-table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="lux-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Product Details</th>
                                <th>Quantity</th>
                                <th>Unit Price</th>
                                <th>Total Lost</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="order-id">#<%# Eval("oid")%></td>
                        <td><%# Eval("odate", "{0:dd MMM yyyy}")%></td>
                        <td>
                            <div style="font-weight: 600;"><%# Eval("pname")%></div>
                            <div style="font-size: 0.7rem; color: #777;">PID: <%# Eval("pid")%></div>
                        </td>
                        <td><%# Eval("quantity")%></td>
                        <td class="price-text">₹<%# Eval("price")%></td>
                        <td class="price-text" style="color: #fff;">₹<%# Eval("total_amt")%></td>
                        <td><span class="status-pill">Cancelled</span></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    <%# Repeater1.Items.Count == 0 ? "<div class='empty-msg'>No cancelled orders found in this period.</div>" : "" %>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>