<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="returnreasonreport.aspx.cs" Inherits="project31.returnreasonreport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
   <style type="text/css">
    :root {
        --kinetic-green: #3AF27E; 
        --matte-black: #050505; /* Deepest black for neon contrast */
        --deep-gray: #111111;
        --glass: rgba(255, 255, 255, 0.05);
        --border-glow: rgba(58, 242, 126, 0.4);
        --text-main: #FFFFFF;
    }

    body { 
        background-color: var(--matte-black); 
        margin: 0; 
        padding: 40px;
        -webkit-font-smoothing: antialiased;
    }

    .report-wrapper { 
        max-width: 1400px; 
        margin: 0 auto; 
        font-family: 'Inter', sans-serif;
        color: var(--text-main);
    }

    /* Elegant Telemetry Header */
    .header-section {
        border-left: 5px solid var(--kinetic-green);
        padding-left: 25px;
        margin-bottom: 50px;
        filter: drop-shadow(0 0 10px var(--border-glow));
    }
    .header-section h1 {
        font-family: 'Syncopate', sans-serif;
        font-size: 2.5rem;
        text-transform: uppercase;
        margin: 0;
        letter-spacing: -1px;
        color: #FFFFFF;
    }
    .header-section p { 
        color: #888; 
        font-size: 0.8rem; 
        text-transform: uppercase; 
        margin-top: 5px; 
        letter-spacing: 2px; 
        font-weight: 800;
    }

    /* KINETIC NEON GREEN HEADINGS */
    .admin-table th {
        text-align: left;
        padding: 20px;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 3px;
        font-weight: 900;
        
        /* Neon Green Base */
        color: var(--kinetic-green); 
        border-bottom: 2px solid var(--kinetic-green);
        
        /* Layered Glow for maximum brightness */
        text-shadow: 
            0 0 5px rgba(58, 242, 126, 0.6), 
            0 0 10px rgba(58, 242, 126, 0.3), 
            0 0 20px rgba(58, 242, 126, 0.1);
    }

    /* Data Registry Table */
    .registry-box {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.08);
        padding: 10px;
        box-shadow: 0 20px 50px rgba(0,0,0,0.5);
    }

    .admin-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 12px;
    }

    .admin-table tr {
        background: var(--glass);
        transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), background 0.3s;
    }

    .admin-table tr:hover {
        background: rgba(255, 255, 255, 0.08);
        transform: scale(1.005);
        box-shadow: inset 4px 0 0 var(--kinetic-green);
    }

    /* BRIGHTER BODY DATA */
    .admin-table td {
        padding: 18px 20px;
        border-top: 1px solid rgba(255,255,255,0.03);
        font-size: 0.95rem;
        color: #FFFFFF; /* Forced high-brightness white */
    }

    /* Identifier Badges */
    .id-badge { 
        font-family: monospace; 
        color: var(--kinetic-green); 
        font-weight: 700; 
        background: rgba(58, 242, 126, 0.12);
        padding: 4px 10px;
        border: 1px solid rgba(58, 242, 126, 0.3);
        border-radius: 2px;
    }

    .complaint-text { 
        color: #EEE; /* Brighter complaint text */
        max-width: 400px; 
        line-height: 1.5;
        font-weight: 500;
    }

    .status-pill {
        display: inline-block;
        padding: 5px 15px;
        background: rgba(58, 242, 126, 0.1);
        border: 1px solid var(--kinetic-green);
        color: var(--kinetic-green);
        font-size: 0.7rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .date-cell { 
        color: #BBB; 
        font-size: 0.85rem; 
        font-weight: 600; 
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
           
            <h1 class="report-title">Return Report</h1>
        </div>

        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Return ID</th>
                            <th>Customer ID</th>
                            <th>Product Name</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Submission Date</th>
                            <th>Action</th>
                            <th>Action
                            </th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td class="id-badge">#<%# Eval("rid")%></td>
                    <td class="id-badge">CUST_<%# Eval("custid")%></td>
                    <td class="complaint-text"><%# Eval("prt2")%></td>
                      <td class="complaint-text"><%# Eval("reason")%></td>
                    <td>
                        <span class="status-pill"><%# Eval("status") %></span>
                    </td>
                    <td class="date-cell"><%# Eval("currentdate", "{0:MMM dd, yyyy}")%></td>
               
<td>
    <asp:Button ID="Button1" OnClick="Button1_Click"  
        CommandName='<%# Eval("rid") %>'  runat="server" Text="Approved"  
        CssClass="btn-approved" />
</td>
<td>
    <asp:Button ID="Button2" OnClick="Button2_Click"  
        CommandName='<%# Eval("rid") %>' runat="server" Text="Reject"  
        CssClass="btn-reject"/>
</td>
 </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
