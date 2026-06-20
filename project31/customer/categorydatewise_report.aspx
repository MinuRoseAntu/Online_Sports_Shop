<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="categorydatewise_report.aspx.cs" Inherits="project31.customer.categorydatewise_report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper" style="padding: 40px; background: #0a0a0a; min-height: 100vh; color: white; font-family: 'Inter';">
        
        <h2 style="color: #00ff88; font-family: 'Montserrat'; font-weight: 900; text-transform: uppercase;">Performance Report</h2>

        <div style="background: #1a1a1a; padding: 25px; border-radius: 15px; margin-bottom: 30px; display: flex; gap: 20px; align-items: flex-end; border: 1px solid #333;">
            <div style="display:flex; flex-direction:column; gap:8px;">
                <label style="font-size: 10px; text-transform: uppercase; letter-spacing: 1px; color: #888;">From Date</label>
                <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="date-input" style="background:#222; color:white; border:1px solid #444; padding:10px; border-radius:5px;"></asp:TextBox>
            </div>
            <div style="display:flex; flex-direction:column; gap:8px;">
                <label style="font-size: 10px; text-transform: uppercase; letter-spacing: 1px; color: #888;">To Date</label>
                <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="date-input" style="background:#222; color:white; border:1px solid #444; padding:10px; border-radius:5px;"></asp:TextBox>
            </div>
            <asp:Button ID="btnSearch" runat="server" Text="GENERATE REPORT" OnClick="btnSearch_Click" 
                style="background:#00ff88; color:#000; font-weight:800; padding:12px 25px; border:none; border-radius:5px; cursor:pointer;" />
        </div>

        <asp:Repeater ID="rptReport" runat="server">
            <HeaderTemplate>
                <table style="width: 100%; border-collapse: collapse; background: #141414; border-radius: 10px; overflow: hidden;">
                    <tr style="background: #222; color: #888; text-transform: uppercase; font-size: 11px; letter-spacing: 1px;">
                        <th style="padding: 15px; text-align: left;">Date</th>
                        <th style="padding: 15px; text-align: left;">Product Info</th>
                        <th style="padding: 15px; text-align: center;">Qty</th>
                        <th style="padding: 15px; text-align: right;">Total Spent</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr style="border-bottom: 1px solid #222;">
                    <td style="padding: 15px;"><%# Eval("ReportDate", "{0:dd MMM yyyy}") %></td>
                    <td style="padding: 15px;">
                        <span style="display:block; font-weight:700; color:#fff;"><%# Eval("ProductName") %></span>
                        <small style="color:#666;"><%# Eval("CategoryName") %></small>
                    </td>
                    <td style="padding: 15px; text-align: center;"><%# Eval("TotalQty") %></td>
                    <td style="padding: 15px; text-align: right; color:#00ff88; font-weight:800;">₹<%# Eval("TotalSpent") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Label ID="lblNoData" runat="server" Text="No records found for the selected dates." Visible="false" style="display:block; margin-top:20px; color:#ff4d4d;"></asp:Label>
    </div>
</asp:Content>