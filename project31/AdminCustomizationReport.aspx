<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminCustomizationReport.aspx.cs" Inherits="project31.AdminCustomizationReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght=700&family=Inter:wght=400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --kinetic-green: #3AF27E; 
            --matte-black: #050505; 
            --deep-gray: #111111;
            --glass: rgba(255, 255, 255, 0.05);
            --text-main: #FFFFFF;
            --text-dim: #BBBBBB;
            --border-glow: rgba(58, 242, 126, 0.4);
        }

        body { 
            background-color: var(--matte-black); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            margin: 0;
            padding: 40px;
            -webkit-font-smoothing: antialiased;
        }

        .dashboard-portal { max-width: 1400px; margin: 0 auto; }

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

        .table-container {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.08);
            padding: 5px;
            border-radius: 4px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        .data-stream th {
            text-align: left;
            padding: 20px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-weight: 900;
            color: var(--kinetic-green); 
            border-bottom: 2px solid var(--kinetic-green);
            text-shadow: 0 0 5px rgba(58, 242, 126, 0.5);
        }

        .data-stream td {
            padding: 15px 20px;
            font-size: 0.9rem;
        }

        .id-cell { font-family: monospace; color: var(--kinetic-green); font-weight: 700; }
        .name-cell { font-weight: 900; text-transform: uppercase; color: #fff; }
        .data-cell-value { color: var(--text-dim); font-weight: 600; }

        .cat-img {
            border: 1px solid #333;
            border-radius: 4px;
            background: #000;
        }

        .status-pill-approved {
            background: rgba(58, 242, 126, 0.12);
            color: var(--kinetic-green);
            border: 1px solid rgba(58, 242, 126, 0.4);
            padding: 4px 10px;
            font-size: 0.75rem;
            font-weight: 900;
            text-transform: uppercase;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="dashboard-portal">
        <header class="header-section">
            <h1>Customization Report</h1>
            <p style="color:#555; margin-top:5px; font-size:0.8rem; text-transform:uppercase; letter-spacing: 2px;">
               Approved Production Logs
            </p>
        </header>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" style="width: 100%; border-collapse: collapse;">
                        <thead>
                            <tr>
                                <th>Custom ID</th>
                                <th>Name</th>
                                <th>Number</th>
                                <th>Order ID</th>
                                <th>Product Name</th>
                                <th>Quantity</th>
                                <th>Total Amount</th>
                                <th>Logo Insignia</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr style="border-bottom: 1px solid #1f1f1f;">
                        <td class="id-cell">#CUST-<%# Eval("custmid") %></td>
                        <td class="name-cell"><%# Eval("Name") %></td>
                        <td class="id-cell"><%# Eval("Number") %></td>
                        <td class="data-cell-value"><%# Eval("oid") %></td>
                        <td class="name-cell"><%# Eval("pname") %></td>
                        <td class="data-cell-value"><%# Eval("quantity") %> Pcs</td>
                        <td style="color: var(--kinetic-green); font-weight:900;">₹<%# Eval("total_amt") %></td>
                        <td>
                            <asp:Image ID="Image2" runat="server" CssClass="cat-img" Height="40px" Width="70px"
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("Logo"),0,((byte[])Eval("Logo")).Length) %>' />
                        </td>
                        <td>
                            <span class="status-pill-approved">customized</span>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
