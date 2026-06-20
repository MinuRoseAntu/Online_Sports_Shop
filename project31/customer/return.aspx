<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="return.aspx.cs" Inherits="project31.customer._return" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-dark-gray: #141414;
            --sport-red: #ff4d4d;
            --glass: rgba(255, 255, 255, 0.03);
        }

        body { background-color: var(--sport-black); font-family: 'Inter', sans-serif; color: #fff; }

        .return-wrapper { padding: 60px 20px; max-width: 1200px; margin: auto; }
        
        .page-header { 
            margin-bottom: 50px;
            border-left: 6px solid var(--sport-neon);
            padding-left: 20px;
        }

        .page-header h1 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2.8rem;
            letter-spacing: -2px;
            margin: 0;
        }

        .header-sub { color: #666; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 2px; font-weight: 700; }

        /* The Box/Grid Layout */
        .return-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
        }

        .return-card {
            background: linear-gradient(145deg, #1a1a1a, #0d0d0d);
            border: 1px solid #222;
            border-radius: 24px;
            padding: 30px;
            position: relative;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .return-card::before {
            content: "";
            position: absolute;
            top: 0; left: 0; width: 100%; height: 4px;
            background: var(--sport-neon);
            opacity: 0;
            transition: 0.3s;
        }

        .return-card:hover {
            transform: translateY(-10px);
            border-color: #333;
            box-shadow: 0 20px 40px rgba(0,0,0,0.6);
        }

        .return-card:hover::before { opacity: 1; }

        .oid-badge {
            font-family: monospace;
            color: var(--sport-neon);
            font-size: 0.75rem;
            background: rgba(204, 255, 0, 0.1);
            padding: 4px 10px;
            border-radius: 6px;
            display: inline-block;
            margin-bottom: 15px;
        }

        .pname {
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            font-size: 1.3rem;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: block;
            line-height: 1.2;
        }

        .meta-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #222;
        }

        .date-box { color: #555; font-size: 0.75rem; font-weight: 600; text-transform: uppercase; }

        /* Elegant Box Button */
        .btn-initiate {
            display: inline-block;
            background: transparent;
            color: var(--sport-red);
            border: 1px solid var(--sport-red);
            padding: 12px 20px;
            border-radius: 12px;
            text-transform: uppercase;
            font-weight: 800;
            font-size: 0.7rem;
            letter-spacing: 1px;
            text-decoration: none;
            transition: all 0.3s;
        }

        .btn-initiate:hover {
            background: var(--sport-red);
            color: #fff;
            box-shadow: 0 8px 20px rgba(255, 77, 77, 0.3);
        }

        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 100px;
            background: var(--glass);
            border-radius: 30px;
            border: 2px dashed #222;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="return-wrapper">
        <header class="page-header">
            <span class="header-sub">Customer Support Portal</span>
            <h1>Returns &<br />Exchanges</h1>
        </header>

        <div class="return-grid">
            <asp:Repeater ID="Repeater1" runat="server">
                <ItemTemplate>
                    <div class="return-card">
                        <span class="oid-badge">ORDER #<%# Eval("oid") %></span>
                        <span class="pname"><%# Eval("pname") %></span>
                        
                        <div class="meta-info">
                            <div class="date-box">
                                Purchased<br />
                                <span style="color:#aaa;"><%# Eval("odate", "{0:dd MMM yyyy}") %></span>
                            </div>
                            
                            <asp:LinkButton ID="btnInitiateReturn" runat="server" 
                                PostBackUrl='<%# "retreason1.aspx?oid=" + Eval("oid") + "&pid=" + Eval("pid") + "&pname=" + Server.UrlEncode(Eval("pname").ToString()) %>' 
                                CssClass="btn-initiate" 
                                CausesValidation="false">
                                Return Item
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <%-- PlaceHolder for Empty State --%>
            <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <h2 style="color:#333; text-transform:uppercase;">No Eligible Items</h2>
                    <p style="color:#555;">Items delivered within the last 30 days will appear here.</p>
                </div>
            </asp:PlaceHolder>
        </div>
    </div>
</asp:Content>