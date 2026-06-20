<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="customizationvalidation.aspx.cs" Inherits="project31.customer.customizationvalidation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%--<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Inter', sans-serif; background: linear-gradient(to right,#fdf0e6,#f8ede3); }
        .container-box { max-width: 1000px; margin: 50px auto; display: flex; gap: 30px; }
        .right-form { flex: 1; background: white; border-radius: 20px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.06); }
        .form-group { margin-bottom: 18px; }
        .form-group label { font-size: 13px; color: #7f5539; display: block; margin-bottom: 5px; font-weight: 600; }
        .form-control { width: 100%; padding: 10px; border-radius: 10px; border: 1px solid #eee; background: #fafafa; box-sizing: border-box; }
        
        .model-container { display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin-bottom: 20px; }
        .model-card { border: 2px solid #eee; padding: 10px; border-radius: 12px; text-align: center; transition: 0.3s; cursor: pointer; }
        .model-card img { width: 100%; border-radius: 8px; margin-bottom: 10px; }
        .model-card:hover { border-color: #d4a373; }
        .selected-card { border-color: #d4a373; background: #fff5ec; }

        .btn-container { display: flex; gap: 15px; margin-top: 20px; }
        .btn { flex: 1; padding: 12px; border-radius: 25px; border: none; background: #d4a373; color: white; cursor: pointer; font-weight: 500; }
        .btn:hover { background: #b5835a; }
        .error-msg { font-size: 11px; color: red; display: block; margin-top: 5px; font-weight: 500; }
    </style>

    <script type="text/javascript">
        function selectModel(card, modelId) {
            var cards = document.getElementsByClassName('model-card');
            for (var i = 0; i < cards.length; i++) {
                cards[i].classList.remove('selected-card');
            }
            card.classList.add('selected-card');
            document.getElementById('<%= HiddenModelId.ClientID %>').value = modelId;
            
            // ASP.NET വാലിഡേഷൻ മെസ്സേജ് തനിയെ മാറാൻ വേണ്ടി
            if (typeof(Page_ClientValidate) == 'function') {
                Page_ClientValidate('vgCustom');
            }
        }
    </script>--%>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <%-- <div class="container-box">
        <div class="right-form">
            <h2 style="color:#9c6644;">Customization Details</h2>

            <div class="form-group">
                <label>Select Design Model</label>
                <asp:HiddenField ID="HiddenModelId" runat="server" />--%>
                
                <%-- Model Selection Validator --%>
               <%-- <asp:RequiredFieldValidator ID="rfvModel" runat="server" ControlToValidate="HiddenModelId"
                    ErrorMessage="⚠️ Please select a design model from below!" ForeColor="Red" Display="Dynamic" 
                    CssClass="error-msg" ValidationGroup="vgCustom"></asp:RequiredFieldValidator>

                <div class="model-container">
                    <asp:Repeater ID="RepeaterModels" runat="server">
                        <ItemTemplate>
                            <div class="model-card" onclick="selectModel(this, '<%# Eval("modelid") %>')">
                                <img src='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("modelimg")) %>' />
                                <p>ID: <%# Eval("modelid") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

           <div style="display:flex; gap:20px;">
                <div class="form-group" style="flex:1;">
                    <label>Jersey Color</label>
                    <asp:TextBox ID="txtColor" runat="server" type="color" CssClass="form-control" style="height:45px;"></asp:TextBox>
                </div>
                <div class="form-group" style="flex:1;">
                    <label>Quantity</label>
                    <asp:TextBox ID="TextBox3" runat="server" Text="1" CssClass="form-control"></asp:TextBox>
                </div>
           </div>

            <div style="display:flex; gap:20px;">
                <div class="form-group" style="flex:1;">
                    <label>Custom Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. ROONEY"></asp:TextBox>--%>
                    
                    <%-- Name Validator --%>
                   <%-- <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                        ErrorMessage="⚠️ Custom Name is required" ForeColor="Red" Display="Dynamic" 
                        CssClass="error-msg" ValidationGroup="vgCustom"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group" style="flex:1;">
                    <label>Player Number</label>
                    <asp:TextBox ID="txtNumber" runat="server" CssClass="form-control" placeholder="e.g. 10" MaxLength="3"></asp:TextBox>--%>
                    
                    <%-- Number Required Validator --%>
                    <%--<asp:RequiredFieldValidator ID="rfvNumber" runat="server" ControlToValidate="txtNumber"
                        ErrorMessage="⚠️ Jersey Number is required" ForeColor="Red" Display="Dynamic" 
                        CssClass="error-msg" ValidationGroup="vgCustom"></asp:RequiredFieldValidator>--%>
                    
                    <%-- Only Numbers Allowed Validator --%>
                   <%-- <asp:RegularExpressionValidator ID="revNumber" runat="server" ControlToValidate="txtNumber"
                        ValidationExpression="^\d{1,3}$" ErrorMessage="⚠️ Enter a valid number (1-3 digits)" 
                        ForeColor="Red" Display="Dynamic" CssClass="error-msg" ValidationGroup="vgCustom"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="form-group">
                <label>Custom Logo (Optional)</label>
                <asp:FileUpload ID="FileUploadLogo" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <label>Printing Charge (Total)</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" Text="200" ReadOnly="true"></asp:TextBox>
            </div>

            <div class="btn-container">
                <asp:Button ID="btnBack" runat="server" Text="Back to Home" CssClass="btn" OnClick="btnBack_Click" CausesValidation="false" />
                <asp:Button ID="btnConfirm" runat="server" Text="Confirm Customization" CssClass="btn" OnClick="btnConfirm_Click" ValidationGroup="vgCustom" />
                <asp:Button ID="Button1" runat="server" Text="ADD TO CART " CssClass="btn" OnClick="btnaddcart_Click" ValidationGroup="vgCustom" />
            </div>
        </div>
    </div>--%>
</asp:Content>
