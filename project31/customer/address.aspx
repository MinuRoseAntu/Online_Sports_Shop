<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="address.aspx.cs" Inherits="project31.customer.address" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .address-page { padding: 50px 20px; background-color: #f8fafc; min-height: 100vh; font-family: 'Segoe UI', sans-serif; }
        .address-box {
            max-width: 550px; margin: 0 auto; background: #fff; padding: 40px;
            border-radius: 16px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); border: 1px solid #e2e8f0;
        }
        .address-header { text-align: center; margin-bottom: 20px; }
        .address-header h2 { color: #1e293b; font-size: 26px; }
        .address-header em { color: #f59e0b; font-style: normal; }
       
        /* The Divider you requested */
        .divider { display: flex; align-items: center; margin: 25px 0; gap: 15px; }
        .divider-line { flex: 1; height: 1px; background: #e2e8f0; }
        .divider-gem { color: #cbd5e1; font-size: 12px; }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 8px; color: #475569; font-size: 13px; }
        .form-group input, .form-group textarea {
            width: 100% !important; padding: 12px !important; border: 1px solid #cbd5e1 !important;
            border-radius: 8px !important; font-size: 14px;
        }
        .form-row { display: flex; gap: 20px; }
        .form-row > div { flex: 1; }

        .save-btn {
            width: 100% !important; background: #1e293b !important; color: white !important;
            padding: 15px !important; border: none !important; border-radius: 8px !important;
            font-weight: 700 !important; cursor: pointer; margin-top: 20px; transition: 0.3s;
        }
        .save-btn:hover { background: #334155 !important; }

        .trust-row { display: flex; justify-content: center; gap: 20px; margin-top: 30px; border-top: 1px solid #f1f5f9; padding-top: 20px; }
        .trust-item { font-size: 11px; color: #94a3b8; font-weight: 600; text-transform: uppercase; }
       
        .status-label { display: block; margin-top: 5px; font-weight: bold; font-size: 13px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="address-page">
        <div class="address-box">
            <div class="address-header">
                <span class="icon">📦</span>
                <h2>Delivery <em>Address</em></h2>
                <p class="address-subtitle">Where should we send your order?</p>
            </div>

            <div class="divider">
                <span class="divider-line"></span>
                <span class="divider-gem">◆</span>
                <span class="divider-line"></span>
            </div>

          <div class="form-group">
    <label>Full Name</label>
    <asp:TextBox ID="txtname" runat="server" placeholder="Enter your full name"></asp:TextBox>
    
    <asp:RequiredFieldValidator ID="rfvName" runat="server" 
        ControlToValidate="txtname" 
        ErrorMessage="⚡ Name is required" 
        ForeColor="#ef4444" 
        Display="Dynamic" 
        Font-Size="12px" />
        
    <asp:RegularExpressionValidator ID="revName" runat="server"
        ControlToValidate="txtname"
        ValidationExpression="^[a-zA-Z\s]+$"
        ErrorMessage="⚡ Only letters and spaces allowed"
        ForeColor="#ef4444"
        Display="Dynamic"
        Font-Size="12px" />
</div>

            <div class="form-group">
                <label>Mobile Number</label>
                <asp:TextBox ID="txtmobile" runat="server" placeholder="10-digit mobile number"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMobile" runat="server" 
                    ControlToValidate="txtmobile" 
                    ErrorMessage="⚡ Number required" 
                    ForeColor="#00ff88" 
                    Display="Dynamic" 
                    Font-Size="11px" />
                <asp:RegularExpressionValidator ID="revMobile" runat="server" 
                    ControlToValidate="txtmobile" 
                    ValidationExpression="^[6-9]\d{9}$" 
                    ErrorMessage="⚡ Enter valid 10-digit mobile" 
                    ForeColor="#00ff88" 
                    Display="Dynamic" 
                    Font-Size="11px" />
            </div>

            <div class="form-group">
                <label>Address</label>
                <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3" placeholder="House no, Street..."></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                    ControlToValidate="txtaddress" 
                    ErrorMessage="⚡ Address is required" 
                    ForeColor="#00ff88" 
                    Display="Dynamic" 
                    Font-Size="11px" />
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>City</label>
                    <asp:TextBox ID="txtcity" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                        ControlToValidate="txtcity" 
                        ErrorMessage="⚡ Required" 
                        ForeColor="#00ff88" 
                        Display="Dynamic" 
                        Font-Size="11px" />
                </div>
                <div class="form-group">
                    <label>Pincode</label>
                    <asp:TextBox ID="txtpincode" runat="server" AutoPostBack="true" OnTextChanged="txtpincode_TextChanged"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPincode" runat="server" 
                        ControlToValidate="txtpincode" 
                        ErrorMessage="⚡ Required" 
                        ForeColor="#00ff88" 
                        Display="Dynamic" 
                        Font-Size="11px" />
                    <asp:RegularExpressionValidator ID="revPincode" runat="server" 
                        ControlToValidate="txtpincode" 
                        ValidationExpression="^\d{4}$" 
                        ErrorMessage="⚡ 4-digit pin" 
                        ForeColor="#00ff88" 
                        Display="Dynamic" 
                        Font-Size="11px" />
                    <asp:Label ID="lblcheck" runat="server" CssClass="status-label"></asp:Label>
                </div>
            </div>

            <asp:Label ID="Label1" runat="server" Visible="false" CssClass="status-label"></asp:Label>

            <asp:Button ID="btnsave" runat="server" Text="Save & Continue to Payment" CssClass="save-btn" OnClick="btnsave_Click" />

            <div class="trust-row">
                <div class="trust-item">🔒 Secure</div>
                <div class="trust-item">🚚 Fast</div>
                <div class="trust-item">✦ 100% Safe</div>
            </div>
        </div>
    </div>
</asp:Content>