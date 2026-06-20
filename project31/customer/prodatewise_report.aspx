<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="prodatewise_report.aspx.cs" Inherits="project31.customer.prodatewise_report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper" style="padding: 40px; background: #0a0a0a; min-height: 100vh; color: #fff; font-family: 'Inter';">
        
        <div style="border-left: 5px solid #00ff88; padding-left: 20px; margin-bottom: 40px;">
            <h1 style="font-family: 'Montserrat'; font-weight: 900; text-transform: uppercase; margin: 0;">Product Report</h1>
            <p style="color: #666; font-size: 12px; text-transform: uppercase; letter-spacing: 2px;">Detailed Purchase Analytics</p>
        </div>

        <div style="background: #111; padding: 25px; border-radius: 15px; margin-bottom: 30px; display: flex; gap: 20px; align-items: flex-end; border: 1px solid #222;">
            <div style="flex: 1;">
                <label style="display:block; font-size: 10px; color: #888; margin-bottom: 8px; text-transform: uppercase;">From</label>
                <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="date-ctrl" style="width:100%; background:#1a1a1a; border:1px solid #333; color:white; padding:12px; border-radius:8px;"></asp:TextBox>
            </div>
            <div style="flex: 1;">
                <label style="display:block; font-size: 10px; color: #888; margin-bottom: 8px; text-transform: uppercase;">To</label>
                <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="date-ctrl" style="width:100%; background:#1a1a1a; border:1px solid #333; color:white; padding:12px; border-radius:8px;"></asp:TextBox>
            </div>
            <asp:Button ID="btnFilter" runat="server" Text="FILTER PRODUCTS" OnClick="btnFilter_Click" 
                style="background:#00ff88; color:#000; font-weight:900; padding:12px 30px; border:none; border-radius:8px; cursor:pointer;" />
        </div>

        <asp:Repeater ID="rptProducts" runat="server">
            <HeaderTemplate>
                <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 20px;">
            </HeaderTemplate>
            <ItemTemplate>
                <div style="background: #161616; border: 1px solid #222; padding: 20px; border-radius: 15px; display: flex; align-items: center; gap: 20px;">
                    <img src='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("ProductImage")) %>' 
                         style="width: 70px; height: 70px; border-radius: 10px; object-fit: cover; background: #000;" />
                    
                    <div style="flex: 1;">
                        <span style="font-size: 10px; color: #00ff88; font-weight: 800;"><%# Eval("PurchaseDate", "{0:dd MMM yyyy}") %></span>
                        <h4 style="margin: 5px 0; font-size: 1.1rem; color: #fff;"><%# Eval("Product") %></h4>
                        <p style="margin: 0; font-size: 12px; color: #666;">
                            Qty: <span style="color: #fff;"><%# Eval("Qty") %></span> | 
                            Unit: <span style="color: #fff;">₹<%# Eval("UnitPrice") %></span>
                        </p>
                    </div>
                    
                    <div style="text-align: right;">
                        <span style="display:block; font-size: 10px; color: #444; text-transform: uppercase;">Total</span>
                        <span style="font-size: 1.2rem; font-weight: 900; color: #00ff88;">₹<%# Eval("Total") %></span>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:Label ID="lblEmpty" runat="server" Text="No products found for this period." Visible="false" style="color:#ff4d4d; font-weight:700; display:block; text-align:center; margin-top:50px;" />
    </div>
</asp:Content>
