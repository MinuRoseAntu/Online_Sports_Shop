<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="admindelivery_datewise.aspx.cs" Inherits="project31.admindelivery_datewise" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div>
        <label>From Date:</label>
        <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date"></asp:TextBox>
        
        <label>To Date:</label>
        <asp:TextBox ID="txtToDate" runat="server" TextMode="Date"></asp:TextBox>
        
        <asp:Button ID="btnFilter" runat="server" Text="Generate Report" OnClick="btnFilter_Click" />
    </div>
    <table class="auto-style1">
        <tr>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                        <table border="1" id="example">
                        <thead>
                            <tr>
                                <th>OID</th>
                                <th>ODATE</th>
                                <th>DELIVERY DATE</th>
                                <th>PNAME</th>
                                <th>TOTAL_AMOUNT</th>
                            </tr>
                        </thead>
                        <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("oid") %></td>
                            <td><%# Eval("odate") %></td>
                            <td><%# Eval("deliverydate") %></td>
                            <td><%# Eval("pname") %></td>
                            <td><%# Eval("total_amt") %></td>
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
        <tr>
            <td>&nbsp;</td>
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
