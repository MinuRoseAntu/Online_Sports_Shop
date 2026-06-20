<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="subcategory1.aspx.cs" Inherits="project31.subcategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Syncopate:wght@700&family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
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
        }

        .dashboard-portal { max-width: 1200px; margin: 0 auto; }

        /* Header Section */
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
        }
        .header-section span {
            font-size: 0.8rem;
            background: var(--kinetic-green);
            color: #000;
            padding: 4px 8px;
            vertical-align: middle;
        }

        /* Control Panel / Form */
        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 40px;
            margin-bottom: 40px;
            position: relative;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            align-items: flex-end;
        }

        .field-box { display: flex; flex-direction: column; gap: 10px; }
        .field-label {
            font-size: 0.7rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #888;
        }

        /* Inputs */
        .custom-input, .custom-select {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 15px;
            font-weight: 700;
            width: 100%;
            box-sizing: border-box;
        }
        .custom-input:focus { border-color: var(--kinetic-green); outline: none; }

        /* Submit Button */
        .btn-submit {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 18px 40px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            clip-path: polygon(0 0, 100% 0, 95% 100%, 0% 100%);
            transition: 0.3s;
        }
        .btn-submit:hover { transform: scale(1.05); box-shadow: 0 0 20px var(--border-glow); }

        /* Brightened Data Stream Table Headings */
        .data-stream { width: 100%; border-collapse: separate; border-spacing: 0 10px; }

        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            
            /* BRIGHTNESS UPDATES */
            color: #FFFFFF;          
            font-weight: 900;         
            opacity: 1;           
            
            /* Technical Detail: Kinetic Green bottom border for the headers */
            border-bottom: 2px solid var(--kinetic-green); 
            text-shadow: 0 0 10px rgba(58, 242, 126, 0.3); 
        }

        .data-stream tr { background: var(--glass); transition: 0.3s; }
        .data-stream tr:hover { background: rgba(58, 242, 126, 0.05); }
        .data-stream td { padding: 20px; border-top: 1px solid rgba(255,255,255,0.05); }

        /* EXPANDED IMAGE VISIBILITY */
        .img-expanded {
            border: 2px solid #333;
            border-radius: 4px;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            object-fit: cover;
            cursor: zoom-in;
            background: #000;
        }
        .img-expanded:hover {
            transform: scale(2.5); /* Massive expansion on hover */
            border-color: var(--kinetic-green);
            z-index: 100;
            position: relative;
            box-shadow: 0 10px 30px rgba(0,0,0,0.8);
        }

        /* Action Buttons */
        .mini-btn {
            padding: 8px 15px;
            font-size: 0.7rem;
            font-weight: 900;
            text-transform: uppercase;
            border: 1px solid #444;
            background: transparent;
            color: #fff;
            cursor: pointer;
        }
        .btn-edit:hover { background: var(--kinetic-green); color: #000; }
        .btn-delete:hover { background: #FF3B3B; color: #fff; border-color: #FF3B3B; }

        .id-cell { font-family: monospace; color: var(--kinetic-green); font-weight: bold; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div class="dashboard-portal">
        <header class="header-section">
            <h1> Manage Sub-Categories <span>sportlux</span></h1>
            <p style="color:#555; font-size:0.8rem; text-transform:uppercase; margin-top:5px;"></p>
        </header>

        <section class="control-panel">
            <div class="form-grid">
                <div class="field-box">
                    <label class="field-label">Category</label>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="custom-input"></asp:DropDownList>
                </div>
                <div class="field-box">
                    <label class="field-label">Subcategory Name</label>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="custom-input" ></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">Image</label>
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="custom-input" />
                </div>
                <div class="field-box">
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" CssClass="btn-submit" />
                </div>
            </div>
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream">
                        <thead>
                            <tr>
                                <th>SCID</th>
                                <th>SNAME</th>
                                <th>CID</th>
                                <th>IMAGE</th>
                                <th>ACTION</th>
                               
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#SC-0<%# Eval("scid")%></td>
                        <td><strong style="font-size:1.1rem;"><%# Eval("sname")%></strong></td>
                        <td><span style="color:#888;">CID_</span><%# Eval("cid")%></td>
                        <td>
                            <asp:Image ID="Image2" runat="server" CssClass="img-expanded" 
                                Height="60px" Width="110px"
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("scimage")) %>' />
                        </td>
                        <td>
                            <asp:Button ID="Btn_edit" OnClick="Btn_edit_Click" CommandName='<%# Eval("scid") %>' runat="server" Text="Edit" CssClass="mini-btn btn-edit" />
                            <asp:Button ID="Btn_delete" OnClick="Btn_delete_Click" CommandName='<%# Eval("scid") %>' runat="server" Text="Delete" CssClass="mini-btn btn-delete" />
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
