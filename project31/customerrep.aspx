<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="customerrep.aspx.cs" Inherits="project31.customerrep" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 22px;
            width: 858px;
        }
        .auto-style3 {
            width: 858px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="true"
    OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" Height="52px" Width="155px">
                </asp:DropDownList>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">
                  <HeaderTemplate>
    <table border="1" id="example" class="table table-striped table-fixed table-dark">
        <thead>
        <tr>
              <th>ORDER ID</th>
             <th>ORDER DATE</th>
             <th>Customer ID</th>
             <th>PRODUCT ID</th>
            <th>PRODUCT NAME</th>
              <th>QUANTITY</th>
              <th>PRICE</th>
              <th>Total Amount</th>
              <th>Shipping Date</th>
             <th>Delivery Date</th>
             <th>STATUS</th>
           
             
        </tr>
            </thead>
        <tbody>
</HeaderTemplate>
<ItemTemplate>
    <tr>
          <td><%# Eval("oid") %></td>
 <td><%# Eval("odate") %></td>
 <td><%# Eval("custid") %></td>
 <td><%# Eval("pid") %></td>
  <td><%# Eval("pname") %></td>
   <td><%# Eval("quantity") %></td>
 <td><%# Eval("price") %></td>
<td><%# Eval("total_amt") %></td>
<td><%# Eval("shipdate") %></td>
 <td><%# Eval("deliverydate") %></td>
  
 <td><asp:Button ID="btn_delivery" CommandName='<%# Eval("oid") %>'  OnClick="btn_delivery_Click" runat="server" Text="Delivered" /></td>
       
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
    </table>
</asp:Content>
