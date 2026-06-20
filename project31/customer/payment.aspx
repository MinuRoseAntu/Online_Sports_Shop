<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="project31.customer.payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Payment</title>
<style>
        body{
            font-family: Arial, Helvetica, sans-serif;
            background:#f3f3f3;
        }
        .checkout-container{
            width:1000px;
            margin:30px auto;
            background:#fff;
            padding:40px 60px;
            border-radius:6px;
        }
        h2{ font-weight:600; margin-bottom:30px; }

        /* payment boxes */
        .payment-methods{
            display:flex;
            gap:40px;
            margin-bottom:40px;
        }
        .pay-box{
            flex:1;
            border:1px solid #ddd;
            border-radius:6px;
            padding:25px;
            text-align:center;
        }
        .pay-box-header{
            display:flex;
            align-items:center;
            justify-content:center;
            gap:15px;
            margin-bottom:15px;
        }
        .pay-box-header img{ height:34px; }
        .pay-box-header span{
            font-size:15px;
            color:#444;
        }

        /* form */
        .form-row{
            display:flex;
            gap:60px;
            margin-bottom:25px;
        }
        .form-group{ flex:1; position:relative; }
        .form-group.small{ flex:0.6; }
        .form-group label{
            font-size:13px;
            color:#9a9a9a;
        }
        .form-group input{
            width:100%;
            padding:12px 40px 12px 12px;
            margin-top:6px;
            border:1px solid #ddd;
            border-radius:4px;
            font-size:14px;
        }
        .icon{
            position:absolute;
            right:12px;
            top:38px;
            color:#999;
            font-size:16px;
        }

        .note{ font-size:12px; color:#999; margin-top:6px; }

        /* buttons */
        .actions{
            display:flex;
            justify-content:space-between;
            margin-top:40px;
        }
        .btn-back{
            padding:10px 35px;
            border:none;
            background:#eee;
            border-radius:25px;
            color:#555;
            cursor:pointer;
        }
        .btn-pay{
            padding:12px 45px;
            border:none;
            background:#e53935;
            color:#fff;
            border-radius:25px;
            font-size:15px;
            cursor:pointer;
        }
    </style>
</head>
<body>
   <form runat="server">
    <div class="checkout-container">
        <h1>Payment</h1>

        <div class="payment-methods">
            <!-- Card box -->
            <div class="pay-box">
                <div class="pay-box-header">
                    <input type="radio" name="pay" checked />
                    <img src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png" />
                    <img src="https://upload.wikimedia.org/wikipedia/commons/0/04/Mastercard-logo.png" />
                </div>
                <span>Pay with credit card</span>
            </div>

            <!-- PayPal box -->
            <div class="pay-box">
                <div class="pay-box-header">
                    <input type="radio" name="pay" />
                    <img src="https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg" />
                </div>
                <span>Pay with PayPal</span>
            </div>
        </div>

      <div class="form-row">
    <div class="form-group">
        <label>Cardholder's Name</label>
        <asp:TextBox ID="txtName" runat="server" />
       
        <!-- Required -->
        <asp:RequiredFieldValidator 
    ID="RequiredFieldValidator1" 
    runat="server" 
    ControlToValidate="txtName" 
    ErrorMessage="Amount is required"></asp:RequiredFieldValidator>

        <!-- Only letters -->
        <asp:RegularExpressionValidator
            ID="revName"
            runat="server"
            ControlToValidate="txtName"
            ValidationExpression="^[a-zA-Z\s]+$"
            ErrorMessage="Only letters allowed"
            ForeColor="Red" />
    </div>

    <div class="form-group">
        <label>Card Number</label>
        <asp:TextBox ID="txtCard" runat="server" MaxLength="16" />

        <!-- Required -->
        <asp:RequiredFieldValidator
            ID="rfvCard"
            runat="server"
            ControlToValidate="txtCard"
            ErrorMessage="Card number is required"
            ForeColor="Red" />

        <!-- Exactly 16 digits -->
        <asp:RegularExpressionValidator
            ID="revCard"
            runat="server"
            ControlToValidate="txtCard"
            ValidationExpression="^\d{16}$"
            ErrorMessage="Card must be 16 digits"
            ForeColor="Red" />
    </div>
</div>

<div class="form-row">
    <div class="form-group small">
        <label>Valid thru</label>
        <asp:TextBox ID="txtMM" runat="server" placeholder="MM" MaxLength="2" />

        <!-- Required -->
        <asp:RequiredFieldValidator
            ID="rfvMM"
            runat="server"
            ControlToValidate="txtMM"
            ErrorMessage="MM required"
            ForeColor="Red" />

        <!-- 01–12 -->
        <asp:RegularExpressionValidator
            ID="revMM"
            runat="server"
            ControlToValidate="txtMM"
            ValidationExpression="^(0[1-9]|1[0-2])$"
            ErrorMessage="Invalid month"
            ForeColor="Red" />
    </div>

    <div class="form-group small">
        <label>&nbsp;</label>
        <asp:TextBox ID="txtYY" runat="server" placeholder="YY" MaxLength="2" />

        <!-- Required -->
        <asp:RequiredFieldValidator
            ID="rfvYY"
            runat="server"
            ControlToValidate="txtYY"
            ErrorMessage="YY required"
            ForeColor="Red" />

        <!-- 2 digit year -->
        <asp:RegularExpressionValidator
            ID="revYY"
            runat="server"
            ControlToValidate="txtYY"
            ValidationExpression="^\d{2}$"
            ErrorMessage="Invalid year"
            ForeColor="Red" />
    </div>

    <div class="form-group small">
        <label>CVV / CVC *</label>
        <asp:TextBox ID="txtCVV" runat="server" TextMode="Password" MaxLength="3" />

        <!-- Required -->
        <asp:RequiredFieldValidator
            ID="rfvCVV"
            runat="server"
            ControlToValidate="txtCVV"
            ErrorMessage="CVV required"
            ForeColor="Red" />

        <!-- 3 digits -->
        <asp:RegularExpressionValidator
            ID="revCVV"
            runat="server"
            ControlToValidate="txtCVV"
            ValidationExpression="^\d{3}$"
            ErrorMessage="CVV must be 3 digits"
            ForeColor="Red" />
    </div>
</div>

<!-- Amount -->
Total Amount :
<asp:TextBox ID="txtTotalAmount" runat="server" />

<asp:RequiredFieldValidator
    ID="rfvAmount"
    runat="server"
    ControlToValidate="txtTotalAmount"
    ErrorMessage="Amount required"
    ForeColor="Red" />

<asp:RegularExpressionValidator
    ID="revAmount"
    runat="server"
    ControlToValidate="txtTotalAmount"
    ValidationExpression="^\d+(\.\d{1,2})?$"
    ErrorMessage="Enter valid amount"
    ForeColor="Red" /> 
        </div>

        <div class="actions">
            <asp:Button ID="btnBack" OnClick="btnBack_Click" runat="server" Text="Back" CssClass="btn-back" />
            <asp:Button ID="btnPay" OnClick="btnPay_Click" runat="server" Text="Pay" CssClass="btn-pay" />
        </div>
</form>
</body>

</html>
