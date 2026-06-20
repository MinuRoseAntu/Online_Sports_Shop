<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="deliveryreport.aspx.cs" Inherits="project31.deliveryreport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --delivery-green: #00ff88;
            --sport-dark: #121212;
            --sport-glass: rgba(255, 255, 255, 0.05);
        }

        body { 
            background-color: #000; 
            font-family: 'Inter', sans-serif; 
            color: #fff;
        }

        .report-wrapper { 
            padding: 50px 20px; 
            max-width: 1200px; 
            margin: auto; 
        }

        /* Header Styling */
        .report-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 40px;
            border-bottom: 1px solid #333;
            padding-bottom: 20px;
        }

        .title-group h1 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2.5rem;
            letter-spacing: -1.5px;
            margin: 0;
            line-height: 1;
        }

        .title-group p {
            color: var(--delivery-green);
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 3px;
            margin-top: 10px;
            font-weight: 700;
        }

        /* Table Card */
        .table-container {
            background: var(--sport-dark);
            border-radius: 20px;
            padding: 10px;
            border: 1px solid #222;
            box-shadow: 0 30px 60px rgba(0,0,0,0.5);
        }

        .delivery-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 8px; /* Creates the "row card" effect */
        }

        .delivery-table th {
            padding: 20px;
            text-align: left;
            font-size: 0.7rem;
            text-transform: uppercase;
            color: #666;
            letter-spacing: 1px;
        }

        .delivery-table tr td {
            background: #1a1a1a;
            padding: 20px;
            font-size: 0.9rem;
            transition: 0.3s;
        }

        /* Rounding the row corners */
        .delivery-table tr td:first-child { border-radius: 12px 0 0 12px; }
        .delivery-table tr td:last-child { border-radius: 0 12px 12px 0; }

        .delivery-table tr:hover td {
            background: #222;
            color: var(--delivery-green);
        }

        .order-tag {
            background: rgba(0, 255, 136, 0.1);
            color: var(--delivery-green);
            padding: 4px 10px;
            border-radius: 6px;
            font-weight: 800;
            font-family: monospace;
        }

        .amount-highlight {
            font-weight: 800;
            color: #fff;
            font-size: 1.1rem;
        }

        .date-text { color: #888; font-size: 0.85rem; }

        .badge-delivered {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-size: 0.7rem;
            font-weight: 900;
            text-transform: uppercase;
            color: var(--delivery-green);
        }

        .badge-delivered::before {
            content: '';
            width: 8px;
            height: 8px;
            background: var(--delivery-green);
            border-radius: 50%;
            box-shadow: 0 0 10px var(--delivery-green);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper">
        <div class="report-header">
            <div class="title-group">
                <h1>Delivery Report</h1>
             
            </div>
            <div class="date-text">
                Generated: <%= DateTime.Now.ToString("dd MMM yyyy") %>
            </div>
        </div>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="delivery-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                 <th>customer name</th>
                                <th>Date</th>
                                <th>Product</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total Revenue</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><span class="order-tag">#<%# Eval("oid")%></span></td>
                          <td><span class="order-tag"><%# Eval("fullname")%></span></td>
                        <td class="date-text"><%# Eval("odate", "{0:MMM dd, yyyy}")%></td>
                        <td>
                            <div style="font-weight:600; color:#fff;"><%# Eval("pname")%></div>
                            <div style="font-size:0.7rem; color:#555;">SKU: <%# Eval("pid")%></div>
                        </td>
                        <td><%# Eval("quantity")%></td>
                        <td>₹<%# Eval("price")%></td>
                        <td><span class="amount-highlight"> ₹<%# Eval("total_amt")%></span></td>
                        <td>
                            <div class="badge-delivered">Delivered</div>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    <%# Repeater1.Items.Count == 0 ? 
                        "<div style='text-align:center; padding:40px; color:#555;'>No delivery records found.</div>" : "" %>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>