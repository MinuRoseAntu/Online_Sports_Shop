<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="pincode.aspx.cs" Inherits="project31.pincode" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            /* SportLux Brand Colors */
            --kinetic-green: #3AF27E; 
            --matte-black: #0D0D0D;
            --deep-gray: #1A1A1A;
            --glass: rgba(255, 255, 255, 0.03);
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-main: #FFFFFF;
            --danger: #FF3B3B;
        }

        body { 
            background-color: var(--matte-black); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            margin: 0;
            padding: 40px;
        }

        .logistics-portal { max-width: 1000px; margin: 0 auto; }

        /* Telemetry Header */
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
        .header-section p { color: #555; font-size: 0.8rem; text-transform: uppercase; margin-top: 5px; letter-spacing: 2px;}

        /* Control Panel (Form) */
        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 35px;
            margin-bottom: 40px;
            position: relative;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            align-items: flex-end;
        }

        .field-box { display: flex; flex-direction: column; gap: 8px; }
        .field-label {
            font-size: 0.65rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: #888;
        }

        /* Input Styling */
        input[type="text"] {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 15px;
            font-family: 'Inter', sans-serif;
            font-weight: 700;
            width: 100%;
            box-sizing: border-box;
            transition: all 0.3s;
        }
        input[type="text"]:focus { border-color: var(--kinetic-green); outline: none; box-shadow: 0 0 15px var(--border-glow); }

        /* Submit Button */
        .submit-trigger {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 16px 40px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 25px;
            clip-path: polygon(0 0, 100% 0, 96% 100%, 0% 100%);
            transition: 0.3s;
            width: 100%;
        }
        .submit-trigger:hover { transform: translateY(-2px); box-shadow: 0 0 20px var(--border-glow); background: #fff; }

        /* Data Stream Table */
        .data-stream { width: 100%; border-collapse: separate; border-spacing: 0 8px; margin-top: 20px; }
        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.7rem;
            text-transform: uppercase;
            color: #555;
            letter-spacing: 2px;
            border-bottom: 1px solid #333;
        }
        .data-stream tr { background: var(--glass); transition: 0.3s; }
        .data-stream tr:hover { background: rgba(58, 242, 126, 0.05); }
        .data-stream td { padding: 20px; border-top: 1px solid rgba(255,255,255,0.05); font-size: 1rem; }

        /* Action Buttons */
        .btn-delete {
            background: transparent;
            color: var(--danger);
            border: 1px solid var(--danger);
            padding: 8px 15px;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 0.7rem;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-delete:hover { background: var(--danger); color: #fff; }

        .id-cell { color: var(--kinetic-green); font-family: monospace; font-weight: 700; }
        .val-cell { font-weight: 900; }
        .error-tag { color: var(--danger); font-size: 0.6rem; font-weight: 700; margin-top: 4px; display: block; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="logistics-portal">
        <header class="header-section">
            <h1>Pincode</h1>
         
        </header>

        <section class="control-panel">
            <div class="form-grid">
                <div class="field-box">
                    <label class="field-label">Pincode</label>
                    <asp:TextBox ID="TextBox1" runat="server" ></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1" CssClass="error-tag" ErrorMessage="[DIGITS ONLY]" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                </div>

                <div class="field-box">
                    <label class="field-label">Delivery (Days)</label>
                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextBox2" CssClass="error-tag" ErrorMessage="[DIGITS ONLY]" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                </div>

                <div class="field-box">
                    <label class="field-label">Delivery Fee (₹)</label>
                    <asp:TextBox ID="TextBox3" runat="server" ></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TextBox3" CssClass="error-tag" ErrorMessage="[DIGITS ONLY]" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                </div>
            </div>
            
            <asp:Button ID="Button1" runat="server" Text="Sumbit" OnClick="Button1_Click1" CssClass="submit-trigger" />
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>Pincode _ID</th>
                                <th>PinCode</th>
                                <th>Days</th>
                                <th>Delivery Charge</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#PIN-<%# Eval("pinid") %></td>
                        <td class="val-cell"><%# Eval("pincode") %></td>
                        <td><%# Eval("days") %> <span style="color:#555; font-size:0.7rem;">DAYS</span></td>
                        <td style="color:var(--kinetic-green); font-weight:800;">$<%# Eval("delcharge") %></td>
                        <td>
                            <asp:Button ID="Button1" OnClick="btn_delete_Click" 
                                CommandName='<%# Eval("pinid") %>' runat="server" 
                                Text="Remove" CssClass="btn-delete" 
                                OnClientClick="return confirm('Erase this pincode from active service zones?');" />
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
