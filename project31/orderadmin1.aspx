<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="orderadmin1.aspx.cs" Inherits="project31.orderadmin1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Repeater ID="Repeater1" runat="server">
               <HeaderTemplate>
     <table border="1" id="example">
         <thead>
             <tr>
                 <th>OID</th>
                 <th>ODATE</th>
                 <th>PID</th>
                 <th>PNAME</th>
                 <th>QUANTITY</th>
                 <th>PRICE</th>
                 <th>TOTAL_AMT</th>             
                 <th>STATUS</th> 
                 
                
             </tr>
         </thead>
         <tbody>
 </HeaderTemplate>
 <ItemTemplate>
     <tr>
         <td><%# Eval("oid")%></td>
         <td><%# Eval("odate")%></td>
         <td><%# Eval("pid")%></td>
         <td><%# Eval("pname")%></td>
         <td><%# Eval("quantity")%></td>
         <td><%# Eval("price")%></td>
          <td><%# Eval("total_amt")%></td>
         <td><%# Eval("status")%></td>

        
 
   
 </ItemTemplate>
<FooterTemplate>
    </tbody>
    </table>
</FooterTemplate>
    </asp:Repeater>
</asp:Content>
