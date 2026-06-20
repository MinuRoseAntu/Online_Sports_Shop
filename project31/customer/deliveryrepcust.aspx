<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="deliveryrepcust.aspx.cs" Inherits="project31.customer.deliveryrepcust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">
                 <HeaderTemplate>
         <table class="my-table">
         <thead>
         <tr>
             <th>Order ID</th>
             <th>Date</th>
             <th>PID</th>
             <th>Product Name</th>
             <th>Qty</th>
             <th>Price</th>
             <th>Total</th>
             <th>Status</th>
         </tr>
         </thead>
         <tbody>
     </HeaderTemplate>

     <ItemTemplate>
         <tr>
             <td><%# Eval("oid") %></td>
             <td><%# Eval("odate") %></td>
             <td><%# Eval("pid") %></td>
             <td><%# Eval("pname") %></td>
             <td><%# Eval("quantity") %></td>
             <td><%# Eval("price") %></td>
             <td><%# Eval("total_amt") %></td>
             <td>
                 <span class="status-delivered">
                     <span class="status-dot"></span>
                     Delivered
                 </span>
             </td>
         </tr>
     </ItemTemplate>

     <FooterTemplate>
         </tbody>
         </table>
     </FooterTemplate>
                </asp:Repeater>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
