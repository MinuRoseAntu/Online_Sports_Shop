<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="admin_dashboard.aspx.cs" Inherits="project31.admin_dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@300;400;700;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --neon: #3AF27E; /* Kinetic Green */
            --dark-bg: #050505;
            --card-bg: rgba(26, 26, 26, 0.6);
            --text-dim: #777;
            --accent-gradient: linear-gradient(135deg, #3AF27E 0%, #29b862 100%);
        }

        body { background-color: var(--dark-bg); }
        /* --- ADD THE NEW CLASS HERE --- */
        .revenue-cell {
            font-weight: 900;
            color: var(--neon);
        }
        .dashboard-wrapper { 
            padding: 40px; 
            font-family: 'Inter', sans-serif; 
            background: radial-gradient(circle at 10% 20%, rgba(58, 242, 126, 0.05) 0%, transparent 40%),
                        radial-gradient(circle at 90% 80%, rgba(58, 242, 126, 0.03) 0%, transparent 40%);
            min-height: 100vh; 
            color: white; 
        }
        
        /* Header Upgrade */
        .header-area { 
            margin-bottom: 50px; 
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .header-title h2 { 
            font-family: 'Syncopate', sans-serif;
            font-size: 2rem;
            text-transform: uppercase; 
            letter-spacing: -1px; 
            margin: 0;
            background: var(--accent-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Stats Grid - Ultra Glassmorphism */
        .stats-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); 
            gap: 30px; 
            margin-bottom: 50px; 
        }

        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 2px; /* Sharp, aggressive athletic edges */
            display: flex;
            align-items: center;
            justify-content: space-between;
            border: 1px solid rgba(255,255,255,0.08);
            position: relative;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        }

        .stat-card::before {
            content: "";
            position: absolute;
            top: 0; left: 0; width: 3px; height: 100%;
            background: var(--neon);
            opacity: 0;
            transition: 0.3s;
        }

        .stat-card:hover { 
            transform: translateY(-10px); 
            border-color: var(--neon);
            background: rgba(58, 242, 126, 0.03);
        }

        .stat-card:hover::before { opacity: 1; }

        .stat-icon { 
            width: 60px; height: 60px; 
            display: flex; align-items: center; justify-content: center; 
            font-size: 28px; 
            color: var(--neon);
            text-shadow: 0 0 15px rgba(58, 242, 126, 0.5);
        }

        .stat-value { 
            font-size: 40px; 
            font-weight: 900; 
            display: block; 
            margin-top: 5px; 
            letter-spacing: -2px;
        }
        
        .stat-label { 
            font-size: 11px; 
            text-transform: uppercase; 
            color: var(--text-dim); 
            letter-spacing: 2px; 
            font-weight: 800; 
        }

        /* Recent Activity - Dark Aesthetic */
        .recent-section { 
            background: var(--card-bg); 
            backdrop-filter: blur(10px);
            border-radius: 4px; 
            border: 1px solid rgba(255,255,255,0.05); 
        }

        .section-header { 
            padding: 30px; 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            border-bottom: 1px solid rgba(255,255,255,0.05); 
        }
        
        .section-header h3 {
            font-family: 'Syncopate', sans-serif;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .order-table { width: 100%; border-collapse: collapse; }
        .order-table th { 
            background: rgba(0,0,0,0.4); 
            text-align: left; 
            padding: 20px 30px; 
            font-size: 10px; 
            text-transform: uppercase; 
            color: var(--neon); 
            letter-spacing: 2px;
        }
        .order-table td { 
            padding: 20px 30px; 
            border-bottom: 1px solid rgba(255,255,255,0.03); 
            font-size: 14px; 
            font-weight: 500;
        }
        
        .order-table tr:hover { background: rgba(255,255,255,0.02); }

        .status-badge { 
            padding: 6px 16px; 
            border-radius: 2px; 
            font-size: 10px; 
            font-weight: 900; 
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .status-5 { background: var(--neon); color: black; } 
        .status-1 { background: transparent; border: 1px solid #3b82f6; color: #3b82f6; }

        .btn-view { 
            color: var(--neon); 
            text-decoration: none; 
            font-weight: 900; 
            font-size: 11px; 
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 10px 20px;
            border: 1px solid var(--neon);
            transition: 0.3s;
        }
        .btn-view:hover { background: var(--neon); color: black; }

        /* Modern Scrollbar */
        ::-webkit-scrollbar { width: 8px; }
        ::-webkit-scrollbar-track { background: var(--dark-bg); }
        ::-webkit-scrollbar-thumb { background: #222; border-radius: 10px; }
        ::-webkit-scrollbar-thumb:hover { background: var(--neon); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="dashboard-wrapper">
        <div class="header-area">
            <div class="header-title">
                <h2>DashBoard</h2>
                <p style="color: var(--text-dim); margin-top: 5px; font-weight: 600; font-size: 12px; text-transform: uppercase; letter-spacing: 1px;">
                    Operational Status: <span style="color: var(--neon);">Peak Performance</span>
                </p>
            </div>
            <div class="header-action">
                <div style="text-align: right">
                    <span style="display:block; font-size: 10px; color: var(--text-dim); text-transform: uppercase;">Current Session</span>
                    <span style="font-weight: 800; font-size: 14px;"><%= DateTime.Now.ToString("dd MMM yyyy") %></span>
                </div>
            </div>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div>
                    <span class="stat-label">Categories</span>
                    <asp:Label ID="lblCat" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                </div>
                <div class="stat-icon"><i class="fas fa-layer-group"></i></div>
            </div>

            <div class="stat-card">
                <div>
                    <span class="stat-label">Active Stock</span>
                    <asp:Label ID="lblPrd" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                </div>
                <div class="stat-icon"><i class="fas fa-bolt"></i></div>
            </div>

            <div class="stat-card">
                <div>
                    <span class="stat-label">Registered Customers</span>
                    <asp:Label ID="lblCust" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                </div>
                <div class="stat-icon"><i class="fas fa-user-astronaut"></i></div>
            </div>

            <div class="stat-card">
                <div>
                    <span class="stat-label">Total Dispatch</span>
                    <asp:Label ID="lblSales" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                </div>
                <div class="stat-icon"><i class="fas fa-box-open"></i></div>
            </div>
        </div>

        <div class="recent-section">
            <div class="section-header">
                <h3>Live Feed: Recent Activity</h3>
               
            </div>
            <asp:GridView ID="gvRecent" runat="server" AutoGenerateColumns="False" CssClass="order-table" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="oid" HeaderText="Order ID" ItemStyle-CssClass="id-column" />
                    <asp:BoundField DataField="pname" HeaderText="Product Name" />
                   <asp:BoundField DataField="total_amt" HeaderText="Total_Amount" DataFormatString="₹{0}" ItemStyle-CssClass="revenue-cell" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='status-badge status-<%# Eval("status") %>'>
                                <%# Eval("status").ToString() == "5" ? "Delivered" : "In Transit" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>