<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="datewisecustrep.aspx.cs" Inherits="project31.customer.datewisecustrep" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .report-container { padding: 40px; background: #000; color: #fff; min-height: 80vh; font-family: 'Segoe UI', sans-serif; }
        .filter-card { 
            background: #111; padding: 25px; border-radius: 12px; border: 1px solid #222; 
            margin-bottom: 30px; display: flex; align-items: flex-end; gap: 20px;
        }
        .input-group { display: flex; flex-direction: column; gap: 8px; }
        .input-group label { font-size: 12px; color: #00ff88; text-transform: uppercase; letter-spacing: 1px; }
        
        .date-input { 
            background: #000; border: 1px solid #333; color: #fff; padding: 10px; 
            border-radius: 5px; outline: none; transition: 0.3s;
        }
        .date-input:focus { border-color: #00ff88; box-shadow: 0 0 10px rgba(0, 255, 136, 0.2); }

        .btn-view { 
            background: #00ff88; color: #000; border: none; padding: 12px 30px; 
            border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s;
        }
        .btn-view:hover { background: #00cc6e; transform: translateY(-2px); }

        /* Report Table Styling */
        .report-table { width: 100%; border-collapse: collapse; margin-top: 10px; background: #111; border-radius: 10px; overflow: hidden; }
        .report-table th { background: #222; color: #00ff88; padding: 15px; text-align: left; font-size: 13px; text-transform: uppercase; }
        .report-table td { padding: 15px; border-bottom: 1px solid #1a1a1a; font-size: 14px; color: #ddd; }
        .report-table tr:hover { background: #161616; }
        
        .status-pill { padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: bold; background: rgba(0,255,136,0.1); color: #00ff88; }
        .price-text { color: #00d4ff; font-weight: 600; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <h2 style="margin-bottom: 20px;">Order History Report</h2>
        
        <div class="filter-card">
            <div class="input-group">
                <label>From Date</label>
                <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <div class="input-group">
                <label>To Date</label>
                <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <asp:Button ID="btnView" runat="server" Text="Filter Orders" OnClick="btnView_Click" CssClass="btn-view" />
        </div>

        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Date</th>
                            <th>Product</th>
                            <th>Price</th>
                            <th>Qty</th>
                            <th>Total</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>#<%# Eval("oid") %></td>
                    <td><%# Eval("odate", "{0:dd MMM yyyy}") %></td>
                    <td style="color: #fff;"><%# Eval("pname") %></td>
                    <td>₹<%# Eval("price") %></td>
                    <td><%# Eval("quantity") %></td>
                    <td class="price-text">₹<%# Eval("total_amt") %></td>
                    <td><span class="status-pill">Completed</span></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <%# Repeater1.Items.Count == 0 ? "<div style='padding:20px; text-align:center; color:#666;'>No orders found for the selected period.</div>" : "" %>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>