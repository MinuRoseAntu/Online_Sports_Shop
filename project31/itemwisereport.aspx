<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="itemwisereport.aspx.cs" Inherits="project31.itemwisereport" %>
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
        font-family: 'Inter', sans-serif; 
        color: var(--text-main);
        margin: 0;
        padding: 40px;
        -webkit-font-smoothing: antialiased;
    }

    .report-portal { max-width: 1100px; margin: 0 auto; }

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

    /* KINETIC NEON GREEN HEADINGS */
    .data-stream th {
        text-align: left;
        padding: 20px;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 3px;
        font-weight: 900;
        
        /* High Brightness Neon Text */
        color: var(--kinetic-green); 
        border-bottom: 2px solid var(--kinetic-green);
        
        /* Layered Glow Effect */
        text-shadow: 
            0 0 5px rgba(58, 242, 126, 0.6), 
            0 0 10px rgba(58, 242, 126, 0.3), 
            0 0 20px rgba(58, 242, 126, 0.1);
    }

    /* Data Container */
    .table-container {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.08);
        padding: 10px;
        position: relative;
        box-shadow: 0 20px 50px rgba(0,0,0,0.5);
    }

    .data-stream {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 12px;
    }

    .data-stream tr {
        background: var(--glass);
        transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), background 0.3s;
    }

    .data-stream tr:hover {
        background: rgba(255, 255, 255, 0.08);
        transform: scale(1.01); /* Subtle lift */
        box-shadow: inset 4px 0 0 var(--kinetic-green);
    }

    /* BRIGHTER BODY DATA */
    .data-stream td {
        padding: 20px;
        border-top: 1px solid rgba(255,255,255,0.03);
        font-size: 1rem;
        color: #FFFFFF; /* High Brightness White */
    }

    /* Highlight Styling */
    .pid-label { 
        font-family: monospace; 
        color: var(--kinetic-green); 
        font-weight: 700;
        background: rgba(58, 242, 126, 0.1);
        padding: 4px 10px;
        border: 1px solid rgba(58, 242, 126, 0.3);
    }
    
    .product-label { 
        font-weight: 900; 
        text-transform: uppercase; 
        letter-spacing: 1px;
        color: #FFFFFF;
    }

    .quantity-value { 
        color: var(--kinetic-green); 
        font-weight: 900; 
        font-size: 1.4rem; 
        font-family: 'Syncopate', sans-serif;
        text-shadow: 0 0 10px rgba(58, 242, 126, 0.3);
    }
    
    .status-tag {
        font-size: 0.7rem;
        color: #888;
        text-transform: uppercase;
        margin-left: 15px;
        font-weight: 700;
        letter-spacing: 1px;
    }

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="report-portal">
        <header class="header-section">
            <h1>Product-Wise Report</h1>
          
        </header>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>PID</th>
                                <th>PNAME</th>
                                <th>TOTAL QUANTITY</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="pid-label"><%# Eval("pid") %></td>
                        <td class="product-label"><%# Eval("pname") %></td>
                        <td class="quantity-value">
                            <%# Eval("s") %> <span class="status-tag">Units Dispatched</span>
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