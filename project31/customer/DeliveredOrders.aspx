<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="DeliveredOrders.aspx.cs" Inherits="project31.customer.DeliveredOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
                <asp:Button ID="feedback" OnClick="feedback_Click" 
                    CommandName='<%# Eval("oid") %>' runat="server" 
                    Text="feedback" CssClass="btn-cancel-action" />
            </td>
        </tr>
    </ItemTemplate>
    <FooterTemplate>
            </tbody>
        </table>
    </FooterTemplate>
</asp:Repeater>
</asp:Content>
