<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminCustomization.aspx.cs" Inherits="project31.AdminCustomization" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
    :root {
        --kinetic-green: #3AF27E; 
        --matte-black: #050505; /* Deeper black for more contrast */
        --deep-gray: #111111;
        --glass: rgba(255, 255, 255, 0.05);
        --text-main: #FFFFFF;    /* Pure White */
        --text-dim: #BBBBBB;     /* Bright Gray for secondary text */
        --danger: #FF3B3B;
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
    .header-section span {
        font-size: 0.8rem;
        background: var(--kinetic-green);
        color: #000;
        padding: 5px 12px;
        margin-left: 15px;
        font-weight: 900;
        border-radius: 2px;
    }

    /* Elegant Data Container */
    .table-container {
        background: var(--deep-gray);
        border: 1px solid rgba(255,255,255,0.08);
        padding: 5px;
        border-radius: 4px;
        box-shadow: 0 20px 50px rgba(0,0,0,0.5);
    }

    /* KINETIC NEON GREEN HEADINGS */
    .data-stream th {
        text-align: left;
        padding: 20px;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 3px;
        font-weight: 900;
        
        /* THE NEON EFFECT */
        color: var(--kinetic-green); /* Base Neon Green */
        border-bottom: 2px solid var(--kinetic-green);
        
        /* Layered glow: 1. Core sharpness, 2. Mid glow, 3. Outer atmospheric glow */
        text-shadow: 
            0 0 5px rgba(58, 242, 126, 0.5), 
            0 0 10px rgba(58, 242, 126, 0.3), 
            0 0 20px rgba(58, 242, 126, 0.1);
            
        /* Optional: High-gloss finish */
        -webkit-font-smoothing: antialiased;
    }

    /* Keep the hover state feeling fast and responsive */
    .data-stream tr:hover th {
        color: #FFFFFF; /* Flickers to white on row hover for extra drama */
        text-shadow: 0 0 15px var(--kinetic-green);
        transition: 0.2s ease-in-out;
    }

    /* Specialty Cells */
    .id-cell { font-family: monospace; color: var(--kinetic-green); font-weight: 700; font-size: 1rem; }
    .name-cell { font-weight: 900; text-transform: uppercase; color: #fff; letter-spacing: 1px; }
    .logo-text { color: var(--text-dim); font-weight: 600; }

    /* Elegant Image Styles */
    .cat-img {
        border: 1px solid #333;
        border-radius: 4px;
        transition: 0.3s;
        background: #000;
    }
    .cat-img:hover {
        border-color: var(--kinetic-green);
        transform: scale(1.5);
        z-index: 10;
        position: relative;
    }

    /* Elegant Action Buttons */
    .btn-approved, .btn-reject {
        padding: 12px 20px;
        font-weight: 900;
        text-transform: uppercase;
        font-size: 0.7rem;
        cursor: pointer;
        transition: 0.3s;
        border-radius: 0;
        letter-spacing: 1px;
    }

    .btn-approved {
        background: var(--kinetic-green);
        color: #000;
        border: none;
        clip-path: polygon(0 0, 100% 0, 92% 100%, 0% 100%);
    }
    .btn-approved:hover {
        background: #fff;
        box-shadow: 0 0 20px var(--kinetic-green);
    }

    .btn-reject {
        background: transparent;
        color: var(--danger);
        border: 1px solid var(--danger);
        clip-path: polygon(8% 0, 100% 0, 100% 100%, 0% 100%);
    }
    .btn-reject:hover {
        background: var(--danger);
        color: #fff;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="dashboard-portal">
        <header class="header-section">
            <h1>Customization <span>SportLUX</span></h1>
            <p style="color:#555; margin-top:5px; font-size:0.8rem; text-transform:uppercase; letter-spacing: 2px;">
               
            </p>
        </header>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>CUSTOM ID</th>
                                <th>Name</th>
                                <th>NUMBER</th>
                                <th>COLOUR</th>
                                 <th>OID</th>
                                  <th>ODATE</th>
                                   <th>CUSTOMER ID</th>
                                    <th>SIZE ID</th>
                                    <th>PRODUCT ID</th>
                                    <th>PRODUCT NAME</th>
                                    <th>QUANTITY</th>
                                     <th>PRICE</th>
                                      <th>TOTAL AMOUNT</th>
                                       <th>STATUS</th>
                                          <th>LOGO</th>
                                <th>ACTION</th>
                                <th>ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#CUST-<%# Eval("custmid") %></td>
                        <td class="name-cell"><%# Eval("Name") %></td>
                        <td class="number-cell"><%# Eval("Number") %></td>
                        <td class="logo-text"><%# Eval("Logo") %></td>
                       
                        <td class="logo-text"><%# Eval("oid") %></td>
                         <td class="logo-text"><%# Eval("odate") %></td>
                          <td class="logo-text"><%# Eval("custid") %></td>
                           <td class="logo-text"><%# Eval("sizeid") %></td>
                            <td class="logo-text"><%# Eval("pid") %></td>
                             <td class="logo-text"><%# Eval("pname") %></td>
                              <td class="logo-text"><%# Eval("quantity") %></td>
                               <td class="logo-text"><%# Eval("price") %></td>
                                <td class="logo-text"><%# Eval("total_amt") %></td>
                                <td class="logo-text"><%# Eval("status") %></td>
                          <td>
      <asp:Image ID="Image2" runat="server" CssClass="cat-img" Height="50px" Width="90px"
          ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("Logo"),0,((byte[])Eval("Logo")).Length) %>' />
  </td>
                        <td>
                            <asp:Button ID="Button1" OnClick="btn_approved_Click"  
                                CommandName='<%# Eval("oid") %>' CommandArgument='<%# Eval("custmid") %>' runat="server" Text="Approved"  
                                CssClass="btn-approved" OnClientClick="return confirm('Mark this order as APPROVED?');" />
                        </td>
                        <td>
                            <asp:Button ID="Button2" OnClick="btn_reject_Click"  
                                CommandName='<%# Eval("oid") %>' runat="server" Text="Reject"  
                                CssClass="btn-reject" OnClientClick="return confirm('Mark this order as REJECTED?');" />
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
