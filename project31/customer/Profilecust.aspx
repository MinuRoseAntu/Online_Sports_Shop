<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="Profilecust.aspx.cs" Inherits="project31.customer.Profilecust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@800;900&family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-card: #141414;
        }

        body {
            background-color: var(--sport-black);
            color: #fff;
            font-family: 'Inter', sans-serif;
        }

        .profile-wrapper {
            padding: 80px 20px;
            display: flex;
            justify-content: center;
            background: radial-gradient(circle at top right, rgba(204, 255, 0, 0.05), transparent);
        }

        .profile-card {
            width: 100%;
            max-width: 550px;
            background: linear-gradient(145deg, #1a1a1a, #0a0a0a);
            border: 1px solid #222;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.6);
            position: relative;
            z-index:1;
        }

        /* Branding Strip */
        .profile-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--sport-neon);
            border-radius: 24px 24px 0 0;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .profile-header h2 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2rem;
            letter-spacing: -1px;
            margin: 0;
        }

        .membership-tag {
            display: inline-block;
            background: rgba(204, 255, 0, 0.1);
            color: var(--sport-neon);
            padding: 6px 16px;
            border-radius: 50px;
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-top: 12px;
            border: 1px solid rgba(204, 255, 0, 0.2);
        }

        .info-group {
            margin-bottom: 30px;
        }

        .data-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background: rgba(255, 255, 255, 0.02);
            border-radius: 12px;
            margin-bottom: 12px;
            border: 1px solid #1f1f1f;
        }

        .data-label {
            font-size: 11px;
            text-transform: uppercase;
            color: #666;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .data-value {
            font-size: 1rem;
            color: #fff;
            font-weight: 600;
        }

        /* Adjusted action-bar to show both buttons nicely in one section */
        .action-bar {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-top: 20px;
        }

        .btn-profile {
            padding: 15px;
            text-align: center;
            text-decoration: none;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 12px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .btn-main {
            background: var(--sport-neon);
            color: #000;
        }

        .btn-sec {
            border: 1.5px solid #333;
            color: #fff;
        }

        .btn-profile:hover {
            transform: translateY(-3px);
            filter: brightness(1.1);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-wrapper">
        <div class="profile-card">
            <div class="profile-header">
                <h2>Athlete Profile</h2>
                <div class="membership-tag">PRO MEMBER</div>
            </div>

            <div class="info-group">
                <div class="data-row">
                    <span class="data-label">Identity</span>
                    <asp:Label ID="lblCustName" runat="server" CssClass="data-value"></asp:Label>
                </div>
                <div class="data-row">
                    <span class="data-label">Access Email</span>
                    <asp:Label ID="lblCustEmail" runat="server" CssClass="data-value"></asp:Label>
                </div>
                <div class="data-row">
                    <span class="data-label">Contact Line</span>
                    <asp:Label ID="lblCustPhone" runat="server" CssClass="data-value"></asp:Label>
                </div>
            </div>

            <div class="action-bar">
                <a href="Order_history.aspx" class="btn-profile btn-sec">Orders</a>
                <a href="home_cust2.aspx" class="btn-profile btn-main">Back to Home</a>
            </div>
        </div>
    </div>
</asp:Content>