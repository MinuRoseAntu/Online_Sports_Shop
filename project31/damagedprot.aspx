<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="damagedprot.aspx.cs" Inherits="project31.damagedprot" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-card: #141414;
            --sport-border: #222;
            --sport-danger: #ff3333;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #fff;
        }

        .report-container { padding: 50px 30px; max-width: 800px; margin: auto; }

        .report-header {
            margin-bottom: 40px;
            border-left: 6px solid var(--sport-danger);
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

        /* Detail Card Grid */
        .detail-card {
            background: var(--sport-card);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid var(--sport-border);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            margin-bottom: 30px;
        }

        .info-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .info-box {
            border-bottom: 1px solid #1f1f1f;
            padding-bottom: 15px;
        }

        .info-box.full-width {
            grid-column: span 2;
        }

        .info-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #666;
            margin-bottom: 5px;
            display: block;
        }

        .info-value {
            font-size: 1.1rem;
            color: #fff;
            font-weight: 600;
        }

        .highlight-neon { color: var(--sport-neon); }
        .id-badge { font-family: monospace; font-weight: bold; color: #888; }

        /* Action Button Layout */
        .action-area {
            text-align: right;
        }

        .action-btn {
            background: var(--sport-danger);
            color: #000;
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            border: none;
            padding: 15px 35px;
            font-size: 1rem;
            letter-spacing: 1px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(255, 51, 51, 0.3);
        }

        .action-btn:hover {
            background: #fff;
            box-shadow: 0 5px 20px rgba(255, 255, 255, 0.4);
            transform: translateY(-2px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
            <p class="report-subtitle">Quality Control</p>
            <h1 class="report-title">Process Damaged Item</h1>
        </div>

        <div class="detail-card">
            <div class="info-group">
                <div class="info-box">
                    <span class="info-label">Return ID</span>
                    <span class="info-value id-badge">#<asp:Label ID="Label5" runat="server"></asp:Label></span>
                </div>
                <div class="info-box">
                    <span class="info-label">Log Date</span>
                    <span class="info-value"><asp:Label ID="Label4" runat="server"></asp:Label></span>
                </div>
                <div class="info-box full-width">
                    <span class="info-label">Product Name</span>
                    <span class="info-value highlight-neon"><asp:Label ID="Label1" runat="server"></asp:Label></span>
                </div>
                <div class="info-box">
                    <span class="info-label">Damaged Quantity</span>
                    <span class="info-value"><asp:Label ID="Label2" runat="server"></asp:Label> Pcs</span>
                </div>
                <div class="info-box full-width">
                    <span class="info-label">Damage & Return Reason</span>
                    <span class="info-value" style="font-style: italic; color: #aaa;">
                        "<asp:Label ID="Label3" runat="server"></asp:Label>"
                    </span>
                </div>
            </div>
        </div>

        <div class="action-area">
            <asp:Button ID="Button1" OnClick="Button1_Click" runat="server" Text="Approve & Log Damaged Product" CssClass="action-btn" />
        </div>
    </div>
</asp:Content>
