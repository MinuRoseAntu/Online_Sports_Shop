<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ManageSize.aspx.cs" Inherits="project31.ManageSize" %>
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

        .matrix-portal { max-width: 1200px; margin: 0 auto; }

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

        /* Logic Panel (Form) */
        .control-panel {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 35px;
            margin-bottom: 40px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 25px;
        }

        .field-box { display: flex; flex-direction: column; gap: 8px; }
        .field-label {
            font-size: 0.65rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: #888;
        }

        /* Input & Select Styling */
        input[type="text"], select {
            background: #000;
            border: 1px solid #333;
            color: var(--kinetic-green);
            padding: 12px;
            font-family: 'Inter', sans-serif;
            font-weight: 700;
            width: 100%;
            box-sizing: border-box;
            transition: all 0.3s;
        }
        input[type="text"]:focus, select:focus { 
            border-color: var(--kinetic-green); 
            outline: none; 
            box-shadow: 0 0 15px var(--border-glow); 
        }

        /* Save Button */
        .btn-save {
            background: var(--kinetic-green);
            color: #000;
            border: none;
            padding: 16px 40px;
            font-weight: 900;
            text-transform: uppercase;
            cursor: pointer;
            clip-path: polygon(0 0, 100% 0, 96% 100%, 0% 100%);
            transition: 0.3s;
            width: 100%;
        }
        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 0 20px var(--border-glow); background: #fff; }

        /* Data Stream Table */
        .table-container {
            background: var(--deep-gray);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 10px;
        }
        .data-stream { width: 100%; border-collapse: separate; border-spacing: 0 8px; }
        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.65rem;
            text-transform: uppercase;
            color: #555;
            letter-spacing: 2px;
            border-bottom: 1px solid #333;
        }
        /* High-Visibility Data Stream Headings */
        .data-stream th {
            text-align: left;
            padding: 15px 20px;
            font-size: 0.75rem; /* Slightly larger for readability */
            text-transform: uppercase;
            letter-spacing: 3px;
            
            /* Brightness & Weight Upgrades */
            color: #FFFFFF;            /* Pure white for maximum contrast */
            font-weight: 900;          /* Extra bold */
            opacity: 1;                /* Removes any transparency */
            
            /* Kinetic Accent - Green underline to separate headers from data */
            border-bottom: 2px solid var(--kinetic-green);
            text-shadow: 0 0 10px rgba(58, 242, 126, 0.3); /* Subtle neon glow */
        }

        /* Adjusting TD to ensure rows look clean under the bright header */
        .data-stream td { 
            padding: 18px 20px; 
            border-top: 1px solid rgba(255,255,255,0.02); 
            font-size: 0.9rem; 
        }

        /* Status & Actions */
        .status-pill { font-size: 0.7rem; font-weight: 900; padding: 4px 10px; border: 1px solid; text-transform: uppercase;}
        .status-active { color: var(--kinetic-green); border-color: var(--kinetic-green); }
        
        .btn-action {
            background: transparent;
            padding: 6px 12px;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 0.7rem;
            cursor: pointer;
            transition: 0.2s;
        }
        .btn-edit { color: var(--kinetic-green); border: 1px solid var(--kinetic-green); margin-right: 5px; }
        .btn-edit:hover { background: var(--kinetic-green); color: #000; }
        .btn-delete { color: #FF3B3B; border: 1px solid #FF3B3B; }
        .btn-delete:hover { background: #FF3B3B; color: #fff; }
        
        .id-cell { color: var(--kinetic-green); font-family: monospace; font-weight: 700; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="matrix-portal">
        <header class="header-section">
            <h1>Manage Size </h1>
           
        </header>

        <section class="control-panel">
            <div class="form-grid">
                <div class="field-box">
                    <label class="field-label">Category</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="true" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged"></asp:DropDownList>
                </div>
                <div class="field-box">
                    <label class="field-label">Sub-Category</label>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged" AppendDataBoundItems="true"></asp:DropDownList>
                </div>
                <div class="field-box">
                    <label class="field-label">Product </label>
                    <asp:DropDownList ID="DropDownList3" runat="server" AppendDataBoundItems="true"></asp:DropDownList>
                </div>
                <div class="field-box">
                    <label class="field-label">Size Specification</label>
                    <asp:TextBox ID="TextBox1" runat="server" ></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label">Stock Quantity</label>
                    <asp:TextBox ID="TextBox2" runat="server" placeholder="0"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label class="field-label"></label>
                    <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" CssClass="btn-save" />
                </div>
            </div>
        </section>

        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="data-stream" id="example">
                        <thead>
                            <tr>
                                <th>Size ID</th>
                                <th>Product_Name</th>
                                <th>Size</th>
                                <th>StockQty</th>
                                <th>Status</th>
                                <th style="text-align:right;">ACTION ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="id-cell">#SZ-<%# Eval("sizeid")%></td>
                        <td style="font-weight:800; text-transform:uppercase;"><%# Eval("pname")%></td>
                        <td style="font-weight:700;"><%# Eval("size")%></td>
                        <td><%# Eval("stockqty")%> <span style="color:#555; font-size:0.7rem;"></span></td>
                        <td><span class="status-pill status-active"><%# Eval("status")%></span></td>
                        <td style="text-align:right;">
                            <asp:Button ID="Btn_edit" OnClick="Btn_edit_Click" CommandName='<%# Eval("sizeid") %>' runat="server" Text="Edit" CssClass="btn-action btn-edit" />
                            <asp:Button ID="Btn_delete" OnClick="Btn_delete_Click" CommandName='<%# Eval("sizeid") %>' runat="server" Text="Delete" CssClass="btn-action btn-delete" />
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
