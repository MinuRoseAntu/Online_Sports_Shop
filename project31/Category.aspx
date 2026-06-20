<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="project31.Category" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            /* Exact Kinetic Green from SportLux Logo */
            --kinetic-green: #3AF27E; 
            --matte-black: #0D0D0D;
            --deep-gray: #1A1A1A;
            --glass: rgba(255, 255, 255, 0.03);
            --border-glow: rgba(58, 242, 126, 0.3);
            --text-main: #FFFFFF;
        }

        body { 
            background-color: var(--matte-black); 
            font-family: 'Inter', sans-serif; 
            color: var(--text-main);
            margin: 0;
            padding: 40px;
            letter-spacing: -0.02em;
        }

        /* Dashboard Container */
        .dashboard-portal {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Editorial Header - Telemetry Style */
        .header-section {
            border-left: 4px solid var(--kinetic-green);
            padding-left: 20px;
            margin-bottom: 50px;
        }

        .header-section h1 {
            font-family: 'Syncopate', sans-serif;
            font-size: 2.5rem;
            text-transform: uppercase;
            margin: 0;
            color: var(--text-main);
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .header-section span {
            font-size: 0.8rem;
            font-family: 'Inter';
            background: var(--kinetic-green);
            color: var(--matte-black);
            padding: 4px 8px;
            letter-spacing: 2px;
        }

        /* Technical Input Card */
        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 30px;
            position: relative;
            margin-bottom: 40px;
            overflow: hidden;
        }

        .control-panel::before {
            content: "DATA_INPUT_01";
            position: absolute;
            top: 10px;
            right: 15px;
            font-size: 0.6rem;
            color: var(--kinetic-green);
            opacity: 0.5;
            font-family: monospace;
        }

        .input-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }

        .field-box { display: flex; flex-direction: column; gap: 12px; }

        .field-label {
            font-size: 0.75rem;
            font-weight: 900;
            text-transform: uppercase;
            color: #888;
            letter-spacing: 2px;
        }

        /* ASP Controls Styling */
        input[type="text"], .file-input-style {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 15px;
            font-family: 'Inter', sans-serif;
            font-weight: 700;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: var(--kinetic-green);
            box-shadow: 0 0 15px var(--border-glow);
        }

        /* Action Trigger Button */
        .submit-trigger {
            background: var(--kinetic-green);
            color: var(--matte-black);
            border: none;
            padding: 18px 45px;
            font-weight: 900;
            text-transform: uppercase;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            margin-top: 30px;
            clip-path: polygon(0 0, 100% 0, 95% 100%, 0% 100%); /* Slight slanted athletic edge */
            transition: all 0.2s ease;
        }

        .submit-trigger:hover {
            transform: scale(1.05);
            background: #fff;
            box-shadow: 0 0 25px var(--kinetic-green);
        }

        /* Sleek Athletic Table */
        .data-stream {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
            margin-top: 20px;
        }

        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            color: #555;
            border-bottom: 1px solid #333;
        }

       /* Sleek Athletic Table - Brightened Headings */
        .data-stream {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
            margin-top: 20px;
        }

        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            color: #FFFFFF; /* High contrast white */
            font-weight: 900;
            border-bottom: 1px solid #444;
        }
/* EXPANDED ASSET VISIBILITY */
        .cat-img {
            border-radius: 2px;
            filter: saturate(0.5) brightness(0.8); /* Muted by default for tech look */
            border: 1px solid #333;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
            object-fit: cover;
            display: block;
            /* Increased Base Size */
            width: 140px; 
            height: 80px;
        }

        /* Hover expansion - Row triggers image focus */
        .data-stream tr:hover .cat-img {
            filter: saturate(1.2) brightness(1.1);
            border-color: var(--kinetic-green);
            transform: scale(1.4); /* Expands out of the cell */
            box-shadow: 0 0 30px rgba(58, 242, 126, 0.2);
            z-index: 10;
            position: relative;
        }

        /* Ensure table cell can handle the expansion overflow */
        .data-stream td {
            padding: 25px 20px;
            overflow: visible; 
        }

        /* Mini Action Buttons */
        .mini-btn {
            padding: 8px 15px;
            font-size: 0.7rem;
            font-weight: 900;
            text-transform: uppercase;
            border: 1px solid #444;
            background: transparent;
            color: #fff;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-edit:hover { background: var(--kinetic-green); color: #000; border-color: var(--kinetic-green); }
        .btn-del:hover { background: #FF3B3B; border-color: #FF3B3B; }

        .error-tag {
            color: #FF3B3B;
            font-size: 0.65rem;
            font-weight: 700;
            margin-top: 5px;
            display: block;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="dashboard-portal">
        <header class="header-section">
            <h1>Manage Category <span></span></h1>
            <p style="color:#555; margin-top:5px; font-size:0.8rem; text-transform:uppercase;"></p>
        </header>

        <section class="control-panel">
            <div class="input-grid">
                <div class="field-box">
                    <label class="field-label">Category Name</label>
                    <asp:TextBox ID="TextBox1" runat="server" placeholder="Enter category"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                        ControlToValidate="TextBox1" CssClass="error-tag"
                        ErrorMessage="!! INPUT_ERROR: ALPHA_ONLY" ValidationExpression="[a-z A-Z ]*$"></asp:RegularExpressionValidator>
                </div>

                <div class="field-box">
                    <label class="field-label">image upload</label>
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="file-input-style" />
                </div>
            </div>
            
            <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" CssClass="submit-trigger" />
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream">
                        <thead>
                            <tr>
                                <th>CID</th>
                                <th>CNAME</th>
                                <th>IMAGE</th>
                                <th>ACTION</th>
                                <th>ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td style="color:var(--kinetic-green); font-family:monospace;">#0<%# Eval("cid")%></td>
                        <td style="font-weight:900;"><%# Eval("cname")%></td>
                        <td>
                            <asp:Image ID="Image2" runat="server" CssClass="cat-img" Height="50px" Width="90px"
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("cimage"),0,((byte[])Eval("cimage")).Length) %>' />
                        </td>
                        <td>
                            <asp:Button ID="Btn_edit" OnClick="Btn_edit_Click" CommandName='<%# Eval("cid") %>' 
                                runat="server" Text="Modify" CssClass="mini-btn btn-edit" />
                        </td>
                        <td>
                            <asp:Button ID="Btn_delete" OnClick="Btn_delete_Click" CommandName='<%# Eval("cid") %>' 
                                runat="server" Text="Delete" CssClass="mini-btn btn-del" />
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
