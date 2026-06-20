<%@ Page Title="My Custom Designs" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="CustomerCustomizationReport.aspx.cs" Inherits="project31.customer.CustomerCustomizationReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
    <style type="text/css">
        .custom-portal { max-width: 1100px; margin: 40px auto; padding: 0 20px; font-family: 'Inter', sans-serif; color: #fff; }
        .page-header { margin-bottom: 40px; border-left: 5px solid #ccff00; padding-left: 20px; }
        .page-header h2 { font-family: 'Montserrat', sans-serif; text-transform: uppercase; font-size: 32px; margin: 0; color: #fff; }
        
        .custom-card {
            background: #141414;
            border: 1px solid #222;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .design-specs { flex: 1; margin-left: 25px; }
        .design-specs h3 { font-family: 'Montserrat', sans-serif; font-size: 20px; margin: 0 0 10px 0; color: #ccff00; text-transform: uppercase; }
        .spec-meta { color: #aaa; font-size: 14px; line-height: 1.6; }
        .spec-meta strong { color: #fff; }
        
        .logo-box { background: #000; border: 1px solid #333; padding: 10px; border-radius: 8px; width: 100px; text-align: center; }
        .status-badge { background: rgba(204, 255, 0, 0.1); color: #ccff00; border: 1px solid #ccff00; padding: 6px 15px; font-size: 11px; font-weight: 800; text-transform: uppercase; border-radius: 20px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="custom-portal">
        <div class="page-header">
            <h2>My Custom <span style="color:#ccff00">Designs</span></h2>
            <p style="color:#666; font-size:12px; text-transform:uppercase;">നിങ്ങൾ കസ്റ്റമൈസ് ചെയ്ത പ്രൊഡക്റ്റുകളുടെ റിപ്പോർട്ട്</p>
        </div>

        <asp:Repeater ID="RepeaterCustomer" runat="server">
            <ItemTemplate>
                <div class="custom-card">
                    <!-- 1. Logo Image Preview -->
                    <div class="logo-box">
                        <span style="font-size: 9px; color: #666; display: block; margin-bottom: 5px; text-transform:uppercase;">Uploaded Logo</span>
                        <asp:Image ID="CustLogo" runat="server" Width="100%" Height="60px" Style="object-fit: contain;"
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("Logo"),0,((byte[])Eval("Logo")).Length) %>' />
                    </div>

                    <!-- 2. Custom Specifications Details -->
                    <div class="design-specs">
                        <h3><%# Eval("pname") %></h3>
                        <div class="spec-meta">
                            Order ID: <strong>#<%# Eval("oid") %></strong><br />
                            Jersey Name: <strong style="text-transform: uppercase; color:#ccff00;"><%# Eval("Name") %></strong><br />
                            Jersey Number: <strong><%# Eval("Number") %></strong><br />
                            Quantity: <strong><%# Eval("quantity") %> Pcs</strong> | Total: <strong>₹<%# Eval("total_amt") %></strong>
                        </div>
                    </div>

                    <!-- 3. Status Display -->
                    <div>
                        <span class="status-badge">Design Submitted</span>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>