<%@ Page Title="Sports Sales Report" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="manageorderrep.aspx.cs" Inherits="project31.manageorderrep" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet" />
   <style type="text/css">
    :root {
        --sport-neon: #ccff00;
        --sport-black: #0a0a0a;
        --sport-card: #141414;
        --sport-border: #222;
        --sport-danger: #ff3333;
    }

    .report-wrapper {
        padding: 50px 30px;
        max-width: 1300px;
        margin: auto;
        font-family: 'Inter', sans-serif;
        background-color: var(--sport-black);
        color: #fff;
    }

    .report-header {
        margin-bottom: 40px;
        border-left: 6px solid var(--sport-danger);
        padding-left: 20px;
        border-bottom: none; /* Removed the light border from the previous theme */
    }

    .report-header h2 {
        font-family: 'Montserrat', sans-serif;
        font-weight: 900;
        text-transform: uppercase;
        font-size: 2.2rem;
        letter-spacing: -1px;
        color: #fff;
        margin: 0;
    }

    .report-header p {
        color: #666;
        font-size: 0.9rem;
        text-transform: uppercase;
        letter-spacing: 2px;
        margin-top: 5px;
    }

    /* --- ✨ CYBER-SPORT DATA TABLE --- */
    .nest-report-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        background: var(--sport-card);
        border-radius: 15px;
        overflow: hidden;
        border: 1px solid var(--sport-border);
        box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        margin-top: 10px;
    }

    .nest-report-table thead th {
        background-color: transparent;
        padding: 20px;
        text-align: left;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 1.5px;
        color: var(--sport-danger); /* Uses your brand accent variant */
        border-bottom: 1px solid var(--sport-border);
    }

    .nest-report-table tbody td {
        padding: 18px 20px;
        border-bottom: 1px solid #1f1f1f;
        font-size: 0.9rem;
        color: #ccc;
        transition: background-color 0.3s ease;
    }

    .nest-report-table tbody tr:hover {
        background-color: rgba(255, 255, 255, 0.02); /* Clean, dark-mode friendly subtle hover row trace */
    }

    /* Highlight Specific Columns */
    .order-id-cell {
        font-family: monospace;
        font-weight: bold;
        color: #888;
    }

    .amt-cell {
        font-weight: 600;
        color: var(--sport-neon); /* Replaced luxury gold with your project's high-visibility neon */
    }

    .date-cell {
        font-size: 0.8rem;
        color: #666;
    }

    .badge-qty {
        background: rgba(255, 255, 255, 0.05);
        padding: 5px 12px;
        border-radius: 20px;
        font-size: 0.75rem;
        border: 1px solid #333;
        color: #fff;
        font-weight: 600;
        display: inline-block;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper">
        <div class="report-header">
            <h2>Order Records</h2>
            <p>Complete history of customer transactions</p>
        </div>

        <div style="overflow-x: auto;">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="nest-report-table" id="example">
                        <thead>
                            <tr>
                                <th>Order Ref</th>
                                <th>Date</th>
                                <th>Customer Details</th>
                                <th>Product Details</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="order-id-cell">#<%# Eval("oid") %></td>
                        <td class="date-cell"><%# Eval("odate", "{0:dd MMM yyyy}") %></td>
                        <td>
                            <div style="font-weight: 500;"><%# Eval("fullname") %></div>
                        </td>
                        <td>
                            <div style="font-size: 11px; color: #999;">ID: #<%# Eval("pid") %></div>
                            <div style="font-weight: 500;"><%# Eval("pname") %></div>
                        </td>
                        <td>₹<%# Eval("price") %></td>
                        <td><span class="badge-qty"><%# Eval("quantity") %></span></td>
                        <td class="amt-cell">₹<%# Eval("total_amt") %></td>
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