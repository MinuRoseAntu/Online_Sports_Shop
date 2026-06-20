<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="shippingadmin_datewise.aspx.cs" Inherits="project31.shippingadmin_datewise" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --ship-blue: #00d2ff; /* Distinct color for shipping */
            --sport-dark: #121212;
        }

        body { background-color: #000; font-family: 'Inter', sans-serif; color: #fff; }
        .report-wrapper { padding: 50px 20px; max-width: 1200px; margin: auto; }

        .report-header {
            display: flex; justify-content: space-between; align-items: flex-end;
            margin-bottom: 40px; border-bottom: 1px solid #333; padding-bottom: 20px;
        }

        .title-group h1 {
            font-family: 'Montserrat', sans-serif; font-weight: 900;
            text-transform: uppercase; font-size: 2.5rem; letter-spacing: -1.5px; margin: 0;
        }

        .title-group p {
            color: var(--ship-blue); text-transform: uppercase;
            font-size: 0.8rem; letter-spacing: 3px; margin-top: 10px; font-weight: 700;
        }

        .table-container { background: var(--sport-dark); border-radius: 20px; padding: 10px; border: 1px solid #222; }

        .ship-table { width: 100%; border-collapse: separate; border-spacing: 0 8px; }
        .ship-table th { padding: 20px; text-align: left; font-size: 0.7rem; text-transform: uppercase; color: #666; }

        .ship-table tr td { background: #1a1a1a; padding: 20px; font-size: 0.9rem; transition: 0.3s; }
        .ship-table tr td:first-child { border-radius: 12px 0 0 12px; }
        .ship-table tr td:last-child { border-radius: 0 12px 12px 0; }
        .ship-table tr:hover td { background: #222; color: var(--ship-blue); }

        .order-tag {
            background: rgba(0, 210, 255, 0.1); color: var(--ship-blue);
            padding: 4px 10px; border-radius: 6px; font-weight: 800; font-family: monospace;
        }

        .badge-shipping {
            display: inline-flex; align-items: center; gap: 5px;
            font-size: 0.7rem; font-weight: 900; text-transform: uppercase; color: var(--ship-blue);
        }

        .badge-shipping::before {
            content: ''; width: 8px; height: 8px; background: var(--ship-blue);
            border-radius: 50%; box-shadow: 0 0 10px var(--ship-blue);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper">
        <div class="report-header">
            <div class="title-group">
                <h1>Shipping Report</h1>
                <p>In-Transit Operations</p>
            </div>
            <div style="color:#888; font-size:0.85rem;">
                Generated: <%= DateTime.Now.ToString("dd MMM yyyy") %>
            </div>
        </div>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="ship-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Product</th>
                                <th>Customer ID</th>
                                <th>Qty</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><span class="order-tag">#<%# Eval("oid")%></span></td>
                        <td style="color:#888;"><%# Eval("odate", "{0:MMM dd, yyyy}")%></td>
                        <td>
                            <div style="font-weight:600; color:#fff;"><%# Eval("pname")%></div>
                            <div style="font-size:0.7rem; color:#555;">ID: <%# Eval("pid")%></div>
                        </td>
                        <td><%# Eval("custid")%></td>
                        <td><%# Eval("quantity")%></td>
                        <td>
                            <div class="badge-shipping">In Transit</div>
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
