<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="retreason1.aspx.cs" Inherits="project31.customer.retreason1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Return Request | SportLux</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet" />
    <style>
    :root {
        --sport-neon: #ccff00;
        --sport-black: #0a0a0a;
        --sport-dark-gray: #1a1a1a;
        --sport-red: #ff4d4d;
    }

    body {
        background-color: var(--sport-black);
        font-family: 'Inter', sans-serif;
        color: #fff;
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        margin: 0;
        background-image: radial-gradient(circle at 50% 50%, rgba(204, 255, 0, 0.02) 0%, transparent 50%);
    }

    .form-container {
        width: 100%;
        max-width: 450px;
        background: linear-gradient(145deg, #141414, #0a0a0a);
        padding: 40px;
        border-radius: 24px;
        border: 1px solid #222;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
    }

    h2 {
        font-family: 'Montserrat', sans-serif;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: -1.5px;
        font-size: 2rem;
        margin-bottom: 30px;
        color: #fff;
        border-left: 5px solid var(--sport-neon);
        padding-left: 15px;
    }

    .input-group {
        margin-bottom: 25px;
    }

    .input-group label {
        display: block;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 1.5px;
        color: #888;
        margin-bottom: 8px;
        font-weight: 700;
    }

    .form-container input[type="text"], 
    .form-container textarea {
        width: 100%;
        padding: 15px;
        background: #1a1a1a;
        border: 1px solid #333;
        border-radius: 12px;
        color: #fff;
        font-family: 'Inter', sans-serif;
        font-size: 1rem;
        transition: all 0.3s;
        box-sizing: border-box;
    }

    /* --- ADDED: ReadOnly Styling for Selected Product --- */
    .form-container input[readonly] {
        background: #0f0f0f;
        border-color: #222;
        color: var(--sport-neon);
        font-weight: 800;
        cursor: not-allowed;
    }

    .form-container input:focus, 
    .form-container textarea:focus {
        outline: none;
        border-color: var(--sport-neon);
        background: #222;
        box-shadow: 0 0 15px rgba(204, 255, 0, 0.1);
    }

    .btn-submit {
        width: 100%;
        padding: 18px;
        background: transparent;
        color: var(--sport-red);
        border: 1px solid var(--sport-red);
        border-radius: 12px;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 1px;
        cursor: pointer;
        transition: all 0.3s;
        margin-top: 10px;
    }

    .btn-submit:hover {
        background: var(--sport-red);
        color: #fff;
        box-shadow: 0 10px 20px rgba(255, 77, 77, 0.2);
        transform: translateY(-2px);
    }

    .btn-back {
        display: block;
        width: 100%;
        text-align: center;
        margin-top: 20px;
        color: #666;
        text-decoration: none;
        font-size: 0.8rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
        transition: color 0.3s;
    }

    .btn-back:hover {
        color: var(--sport-neon);
    }

    .info-text {
        font-size: 0.7rem;
        color: #444;
        margin-top: 25px;
        text-align: center;
        border-top: 1px solid #222;
        padding-top: 15px;
    }
</style>
</head>
<body>
   <div class="form-container">
    <h2>Return Item</h2>
    <form id="feedbackForm" runat="server">
        <div class="input-group">
            <label for="txtProductName">Selected Product</label>
            <%-- The Product Name is shown here automatically from Page_Load --%>
            <asp:TextBox ID="txtProductName" runat="server" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="input-group">
            <label for="TextBox1">Reason for Return</label>
            <asp:TextBox ID="TextBox1" runat="server" TextMode="MultiLine" Rows="4" placeholder="Describe the issue..."></asp:TextBox>
        </div>

        <%-- This is your main submit button --%>
        <asp:Button ID="Button1" runat="server" Text="Confirm Return Request" OnClick="btnSubmit_Click" CssClass="btn-submit" />
        
        
        
        <div class="info-text">
            Need help? Contact our elite support team.
        </div>
    </form>
</div>
</body>
</html>