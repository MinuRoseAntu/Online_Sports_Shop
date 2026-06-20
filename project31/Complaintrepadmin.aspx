<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Complaintrepadmin.aspx.cs" Inherits="project31.Complaintrepadmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-card: #141414;
            --sport-border: #222;
        }

        body { background-color: var(--sport-black); font-family: 'Inter', sans-serif; color: #fff; }
        .report-container { padding: 50px 30px; max-width: 1300px; margin: auto; }
        .report-header { margin-bottom: 40px; border-left: 6px solid var(--sport-neon); padding-left: 20px; }
        .report-title { font-family: 'Montserrat', sans-serif; font-weight: 900; text-transform: uppercase; font-size: 2.2rem; letter-spacing: -1px; margin: 0; }
        .report-subtitle { color: #666; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 2px; }

        .admin-table { width: 100%; border-collapse: separate; border-spacing: 0; background: var(--sport-card); border-radius: 15px; overflow: hidden; border: 1px solid var(--sport-border); box-shadow: 0 20px 40px rgba(0,0,0,0.4); }
        .admin-table th { padding: 20px; text-align: left; font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1.5px; color: var(--sport-neon); border-bottom: 1px solid var(--sport-border); }
        .admin-table td { padding: 18px 20px; border-bottom: 1px solid #1f1f1f; font-size: 0.9rem; color: #ccc; }
        
        .id-badge { font-family: monospace; font-weight: bold; color: #888; }
        .complaint-text { color: #aaa; max-width: 400px; line-height: 1.4; }
        .status-pill { background: rgba(255, 255, 255, 0.05); padding: 5px 12px; border-radius: 20px; font-size: 0.75rem; border: 1px solid #333; }
        .date-cell { font-size: 0.8rem; color: #666; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
            <p class="report-subtitle">Administration</p>
            <h1 class="report-title">Customer Complaint Report</h1>
        </div>

        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Customer ID</th>
                            <th>Complaint Details</th>
                            <th>Status</th>
                            <th>Submission Date</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td class="id-badge">#<%# Eval("complaint_id")%></td>
                    <td class="id-badge">USER_<%# Eval("custid")%></td>
                    <td class="complaint-text"><%# Eval("complaint_details")%></td>
                    <td>
                        <span class="status-pill"><%# Eval("status") %></span>
                    </td>
                    <td class="date-cell"><%# Eval("complaint_date", "{0:MMM dd, yyyy}")%></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
