<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="return&cancelreportadmin.aspx.cs" Inherits="project31.return_cancelreportadmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style>
        :root { --accent-orange: #ff6b6b; --card-bg: #1a1a1a; }
        body { background-color: #000; color: #fff; font-family: 'Inter', sans-serif; }
        .wrapper { padding: 40px; max-width: 1200px; margin: auto; }
        
        /* Filter Bar */
        .filter-bar { 
            background: var(--card-bg); padding: 20px; border-radius: 15px; 
            margin-bottom: 30px; display: flex; gap: 20px; align-items: center;
            border: 1px solid #333;
        }
        .date-input { background: #000; border: 1px solid #444; color: #fff; padding: 10px; border-radius: 8px; }
        
        .btn-search { 
            background: var(--accent-orange); color: white; border: none; 
            padding: 10px 25px; border-radius: 8px; font-weight: 800; cursor: pointer;
            text-transform: uppercase; transition: 0.3s;
        }
        .btn-search:hover { transform: scale(1.05); box-shadow: 0 0 15px rgba(255,107,107,0.4); }

        /* Table */
        .report-table { width: 100%; border-collapse: separate; border-spacing: 0 10px; }
        .report-table th { color: #666; text-transform: uppercase; font-size: 0.75rem; padding: 15px; text-align: left; }
        .report-table td { background: var(--card-bg); padding: 20px; border-top: 1px solid #222; border-bottom: 1px solid #222; }
        .report-table td:first-child { border-left: 1px solid #222; border-radius: 12px 0 0 12px; }
        .report-table td:last-child { border-right: 1px solid #222; border-radius: 0 12px 12px 0; }
        
        .status-pill { background: rgba(255,107,107,0.1); color: var(--accent-orange); padding: 5px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: 800; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="wrapper">
        <h1 style="font-family:'Montserrat'; font-weight:900; text-transform:uppercase; letter-spacing:-1px;">Return Logs</h1>
        <p style="color:var(--accent-orange); font-weight:700; margin-bottom:30px;">DATE-WISE REVERSED INVENTORY</p>

        <div class="filter-bar">
            <div>
                <label style="font-size:0.7rem; display:block; color:#888;">START DATE</label>
                <asp:TextBox ID="txtStart" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <div>
                <label style="font-size:0.7rem; display:block; color:#888;">END DATE</label>
                <asp:TextBox ID="txtEnd" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <asp:Button ID="btnFilter" runat="server" Text="Generate Report" CssClass="btn-search" OnClick="btnFilter_Click" />
        </div>

        <asp:Repeater ID="RepeaterReturns" runat="server">
            <HeaderTemplate>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>RID</th>
                            <th>Order ID</th>
                            <th>Reason</th>
                            <th>Request Date</th>
                            <th>Expect Return</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>#<%# Eval("rid") %></td>
                    <td><b style="color:#fff;"><%# Eval("oid") %></b></td>
                    <td style="color:#bbb; font-size:0.85rem;"><%# Eval("reason") %></td>
                    <td><%# Eval("currentdate", "{0:MMM dd, yyyy}") %></td>
                    <td style="color:var(--accent-orange);"><%# Eval("expectreturn_date", "{0:MMM dd, yyyy}") %></td>
                    <td><span class="status-pill"><%# Eval("status") %></span></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
