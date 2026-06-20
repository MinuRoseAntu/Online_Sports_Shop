<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminCancelReport.aspx.cs" Inherits="project31.AdminCancelReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-black: #050608;
            --sport-card: rgba(255, 255, 255, 0.03);
            --sport-border: rgba(255, 255, 255, 0.08);
            --sport-danger: #ff4757;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: white; 
        }
        
        .report-container { padding: 40px 20px; max-width: 1400px; margin: auto; }
        
        /* Header Styling */
        .report-header { margin-bottom: 30px; border-left: 4px solid var(--sport-danger); padding-left: 20px; }
        .report-header h2 { font-family: 'Montserrat', sans-serif; font-weight: 900; text-transform: uppercase; letter-spacing: -1px; font-size: 32px; margin: 0; }
        .report-header p { color: rgba(255,255,255,0.5); font-size: 14px; margin-top: 5px; }

        /* Report Table Container */
        .report-card {
            background: var(--sport-card);
            backdrop-filter: blur(20px);
            border: 1px solid var(--sport-border);
            border-radius: 20px; 
            overflow-x: auto;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        .admin-table { width: 100%; border-collapse: collapse; border: none; }
        .admin-table thead { background: rgba(255, 71, 87, 0.05); }
        .admin-table th {
            padding: 18px; text-align: left; font-size: 11px; text-transform: uppercase;
            letter-spacing: 2px; color: var(--sport-danger); font-weight: 700; border-bottom: 1px solid rgba(255, 71, 87, 0.2);
        }
        .admin-table td { padding: 18px; font-size: 14px; border-bottom: 1px solid rgba(255,255,255,0.05); vertical-align: middle; color: #ccc; }
        .admin-table tr:hover { background: rgba(255,255,255,0.02); }

        .id-badge { font-family: monospace; font-weight: bold; color: #888; }
        .price-col { font-weight: 600; color: var(--sport-danger); }
        .status-pill { background: rgba(255, 71, 87, 0.1); padding: 5px 12px; border-radius: 20px; font-size: 11px; border: 1px solid var(--sport-danger); color: var(--sport-danger); font-weight: 700; text-transform: uppercase; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
            <h2>Cancellation <span style="color:var(--sport-danger)">Report</span></h2>
            <p>Administration panel overview of cancelled client orders requiring refund tracking.</p>
        </div>

        <div class="report-card">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer ID</th>
                                <th>Placement Date</th>
                                <th>Product Details</th>
                                <th>Qty</th>
                                <th>Unit Price</th>
                                <th>Total Amount</th>
                                <th>Log Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-badge">#<%# Eval("oid") %></td>
                        <td class="id-badge">USER_<%# Eval("custid") %></td>
                        <td><%# Eval("odate") %></td>
                        <td style="font-weight:600; color: #fff;"><%# Eval("pname") %></td>
                        <td><%# Eval("quantity") %></td>
                        <td>₹<%# Eval("price") %></td>
                        <td class="price-col">₹<%# Eval("total_amt") %></td>
                        <td>
                            <span class="status-pill">Cancelled</span>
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
