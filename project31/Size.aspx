<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Size.aspx.cs" Inherits="project31.Size" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            /* Exact Kinetic Green from SportLux Branding */
            --kinetic-green: #3AF27E; 
            --matte-black: #0D0D0D;
            --deep-gray: #1A1A1A;
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-main: #FFFFFF;
        }

        body { 
            background-color: var(--matte-black); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            margin: 0;
            padding: 40px;
        }

        .dashboard-portal { 
            max-width: 900px; 
            margin: 0 auto; 
        }

        /* Technical Editorial Header */
        .header-section {
            border-left: 4px solid var(--kinetic-green);
            padding-left: 20px;
            margin-bottom: 40px;
        }
        .header-section h1 {
            font-family: 'Syncopate', sans-serif;
            font-size: 2.2rem;
            text-transform: uppercase;
            margin: 0;
            letter-spacing: -1px;
        }
        .header-section p { 
            color: #555; 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            margin-top: 5px; 
            letter-spacing: 2px;
        }

        /* Control Panel / Form Area */
        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 40px;
            position: relative;
            overflow: hidden;
        }

        /* Technical Grid Layout */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            align-items: flex-end;
        }

        .field-box { display: flex; flex-direction: column; gap: 10px; }
        
        /* Full width for the Stock row */
        .full-width { grid-column: span 2; }

        .field-label {
            font-size: 0.65rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #888;
        }

        /* Inputs & Selects */
        input[type="text"], select {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 15px;
            font-family: 'Inter', sans-serif;
            font-weight: 700;
            font-size: 1rem;
            width: 100%;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, select:focus {
            outline: none;
            border-color: var(--kinetic-green);
            box-shadow: 0 0 15px var(--border-glow);
        }

        /* The Submit Trigger (Assuming you have a button) */
        .submit-btn {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 18px 45px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 30px;
            clip-path: polygon(0 0, 100% 0, 96% 100%, 0% 100%);
            transition: 0.2s;
        }

        .submit-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 0 20px var(--kinetic-green);
        }

        .error-tag {
            color: #FF3B3B;
            font-size: 0.65rem;
            font-weight: 700;
            margin-top: 5px;
            text-transform: uppercase;
        }

        /* Decorative Telemetry Text */
        .control-panel::after {
            content: "SIZE_MATRIX_v1.08";
            position: absolute;
            bottom: 10px;
            right: 15px;
            font-size: 0.5rem;
            color: var(--kinetic-green);
            opacity: 0.3;
            font-family: monospace;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="dashboard-portal">
        <header class="header-section">
            <h1>Manage Size <span>SPL</span></h1>
      
        </header>

        <section class="control-panel">
            <div class="form-grid">
                
                <div class="field-box">
                    <label class="field-label">Scale Dimension (Size)</label>
                    <asp:DropDownList ID="DropDownList1" runat="server">
                        <asp:ListItem>5</asp:ListItem>
                        <asp:ListItem>6</asp:ListItem>
                        <asp:ListItem>7</asp:ListItem>
                        <asp:ListItem>8</asp:ListItem>
                        <asp:ListItem>9</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator8" runat="server" 
                        ControlToValidate="TextBox1" CssClass="error-tag" 
                        ErrorMessage="!! FORMAT_ERROR: DIGITS_ONLY" ValidationExpression="[0-9]*$"></asp:RegularExpressionValidator>
                </div>

                <div class="field-box">
                    <label class="field-label">Unit Valuation (Price)</label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="0.00"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" 
                        ControlToValidate="TextBox1" CssClass="error-tag" 
                        ErrorMessage="!! FORMAT_ERROR: DIGITS_ONLY" ValidationExpression="[0-9]*$"></asp:RegularExpressionValidator>
                </div>

                <div class="field-box full-width">
                    <label class="field-label">Inventory Threshold (Stock Qty)</label>
                    <asp:TextBox ID="TextBox2" runat="server" placeholder="Enter quantity in units..."></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" 
                        ControlToValidate="TextBox2" CssClass="error-tag" 
                        ErrorMessage="!! FORMAT_ERROR: DIGITS_ONLY" ValidationExpression="[0-9]*$"></asp:RegularExpressionValidator>
                </div>

            </div>
            
            <div style="text-align: right;">
                 <asp:Button ID="btnSubmit" runat="server" Text="Update Dimension Data" CssClass="submit-btn" />
            </div>
        </section>
    </div>
</asp:Content>
