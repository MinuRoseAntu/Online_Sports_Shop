<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="product.aspx.cs" Inherits="project31.Product" %>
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

        .dashboard-portal { max-width: 1300px; margin: 0 auto; }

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
        }

        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 35px;
            margin-bottom: 40px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            align-items: flex-start;
        }

        .field-box { display: flex; flex-direction: column; gap: 8px; }
        .field-label {
            font-size: 0.65rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: #888;
        }

        input[type="text"], select, textarea {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 12px;
            width: 100%;
            box-sizing: border-box;
        }

        .file-upload-custom {
            background: #000;
            color: #888;
            border: 1px dashed #444;
            padding: 10px;
        }

        .submit-trigger {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 15px 40px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 20px;
            clip-path: polygon(0 0, 100% 0, 96% 100%, 0% 100%);
        }

        .asset-preview-main {
            width: 100%;
            max-height: 150px;
            object-fit: contain;
            border: 1px solid #333;
            background: #000;
        }

        /* High-Visibility Data Stream Table */
        .data-stream { 
            width: 100%; 
            border-collapse: separate; 
            border-spacing: 0 8px; 
            margin-top: 20px;
        }

        /* BRIGHTENED HEADINGS */
        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 3px;
            
            /* Visibility Upgrades */
            color: #FFFFFF;            /* Pure white */
            font-weight: 900;          /* Maximum weight */
            opacity: 1;
            
            /* SportLux Kinetic Accent */
            border-bottom: 2px solid var(--kinetic-green);
            text-shadow: 0 0 10px rgba(58, 242, 126, 0.3);
        }

        .data-stream tr { 
            background: var(--glass); 
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1); 
        }

        .data-stream tr:hover { 
            background: rgba(58, 242, 126, 0.05); 
            transform: translateX(5px); /* Subtle kinetic slide on hover */
        }

        .data-stream td { 
            padding: 15px; 
            font-size: 0.9rem; 
            border-top: 1px solid rgba(255,255,255,0.02);
            border-bottom: 1px solid rgba(255,255,255,0.02);
        }
        .asset-thumb { width: 80px; height: 50px; object-fit: cover; border: 1px solid #444; }
        
        .btn-action { padding: 5px 10px; font-size: 0.7rem; font-weight: 800; cursor: pointer; }
        .btn-edit { background: var(--kinetic-green); color: #000; border: none; }
        .btn-delete { background: transparent; color: #ff3b3b; border: 1px solid #ff3b3b; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <div class="dashboard-portal">
        <header class="header-section">
            <h1>Manage Product</h1>
            <p>SportLUX</p>
        </header>

        <section class="control-panel">
            <div class="form-grid">
                <div class="field-box">
                    <label class="field-label">Product Name</label>
                    <asp:TextBox ID="txtPname" runat="server" placeholder="Enter Name"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">Brand</label>
                    <asp:TextBox ID="txtBrand" runat="server" placeholder="Enter Brand"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">SubCategory</label>
                    <asp:DropDownList ID="DropDownList1" runat="server"></asp:DropDownList>
                </div>

                <div class="field-box">
                    <label class="field-label">Purchase Price</label>
                    <asp:TextBox ID="txtPprice" runat="server"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">Selling Price</label>
                    <asp:TextBox ID="txtSprice" runat="server"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">Upload Image</label>
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="file-upload-custom" />
                </div>

                <div class="field-box" style="grid-column: span 2;">
                    <label class="field-label">Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine"></asp:TextBox>
                </div>
               
            </div>

            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Save Product" CssClass="submit-trigger" />
        </section>

        <div class="table-responsive">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream">
                        <thead>
                            <tr>
                                <th>PID</th>
                                <th>PRODUCT NAME</th>
                                <th>AMOUNT</th>
                                <th>IMAGE</th>
                                <th>ACTION</th>
                                
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td style="color:var(--kinetic-green);">#<%# Eval("pid") %></td>
                        <td style="font-weight:800;"><%# Eval("pname") %></td>
                        <td>₹<%# Eval("Sprice") %></td>
                        <td>
                            <asp:Image ID="FileUpload1" runat="server" CssClass="asset-thumb" 
                                ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("pimage")) %>' />
                        </td>
                        <td>
                            <asp:Button ID="btn_edit" OnClick="Btn_edit_Click" CommandName='<%# Eval("pid") %>' runat="server" Text="Edit" CssClass="btn-action btn-edit" />
                            <asp:Button ID="btn_delete" OnClick="Btn_delete_Click" CommandName='<%# Eval("pid") %>' runat="server" Text="Delete" CssClass="btn-action btn-delete" />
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