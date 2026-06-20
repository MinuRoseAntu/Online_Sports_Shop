<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="feedreport.aspx.cs" Inherits="project31.feedreport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-card: #141414;
            --sport-border: #222;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #fff;
        }

        .report-container { padding: 50px 30px; max-width: 1300px; margin: auto; }

        .report-header {
            margin-bottom: 40px;
            border-left: 6px solid var(--sport-neon);
            padding-left: 20px;
        }

        .report-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2.2rem;
            letter-spacing: -1px;
            margin: 0;
        }

        .report-subtitle { color: #666; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 2px; }

        /* Modern Table Design */
        .admin-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            background: var(--sport-card);
            border-radius: 15px;
            overflow: hidden;
            border: 1px solid var(--sport-border);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        .admin-table thead { background: #1a1a1a; }

        .admin-table th {
            padding: 20px;
            text-align: left;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--sport-neon);
            border-bottom: 1px solid var(--sport-border);
        }

        .admin-table td {
            padding: 18px 20px;
            border-bottom: 1px solid #1f1f1f;
            font-size: 0.9rem;
            color: #ccc;
            vertical-align: middle;
        }

        .admin-table tr:last-child td { border-bottom: none; }

        .admin-table tr:hover { background: rgba(255, 255, 255, 0.02); }

        /* Column Specific Styling */
        .id-badge { font-family: monospace; font-weight: bold; color: #888; }
        .name-cell { font-weight: 700; color: #fff; }
        .feedback-text { color: #aaa; font-style: italic; max-width: 300px; line-height: 1.4; }
        
        .rating-stars { color: var(--sport-neon); font-weight: 800; }
        .date-cell { font-size: 0.8rem; color: #666; }

        /* Badge for Ratings */
        .rating-badge {
            background: rgba(204, 255, 0, 0.1);
            padding: 4px 10px;
            border-radius: 4px;
            border: 1px solid rgba(204, 255, 0, 0.2);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
            <p class="report-subtitle">Administration</p>
            <h1 class="report-title">Customer Feedback Report</h1>
        </div>

        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="admin-table" id="example">
                    <thead>
                        <tr>
                            <th>Ref ID</th>
                            <th>Customer ID</th>
                            <th>Full Name</th>
                            <th>Feedback Message</th>
                            <th>Rating</th>
                            <th>Submission Date</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td class="id-badge">#<%# Eval("fbid")%></td>
                    <td class="id-badge">USER_<%# Eval("custid")%></td>
                    <td class="name-cell"><%# Eval("fullname")%></td>
                    <td class="feedback-text">"<%# Eval("ftext")%>"</td>
                    <td>
                        <span class="rating-badge">
                            <span class="rating-stars">★</span> <%# Eval("rating")%>/5
                        </span>
                    </td>
                    <td class="date-cell"><%# Eval("fdate", "{0:MMM dd, yyyy HH:mm}")%></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:PlaceHolder runat="server" Visible='<%# Repeater1.Items.Count == 0 %>'>
                    <div style="text-align:center; padding: 50px; color: #444;">
                        <p>No feedback entries found in the database.</p>
                    </div>
                </asp:PlaceHolder>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>