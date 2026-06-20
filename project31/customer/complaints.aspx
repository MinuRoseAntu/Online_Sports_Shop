<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="complaints.aspx.cs" Inherits="project31.customer.complaints" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-gold: #d4af37; /* Metallic gold for "Support/Concierge" feel */
            --sport-black: #0a0a0a;
            --sport-input: #1a1a1a;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #fff;
        }

        .support-wrapper {
            padding: 80px 20px;
            max-width: 600px;
            margin: auto;
        }

        .support-card {
            background: linear-gradient(145deg, #111, #050505);
            padding: 50px;
            border-radius: 24px;
            border: 1px solid #222;
            box-shadow: 0 40px 100px rgba(0,0,0,0.8);
            position: relative;
            overflow: hidden;
        }

        /* Accent line at the top */
        .support-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            background: linear-gradient(90deg, transparent, var(--sport-gold), transparent);
        }

        .support-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .support-header h2 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 900;
            text-transform: uppercase;
            font-size: 2rem;
            letter-spacing: -1px;
            margin: 0;
        }

        .support-header p {
            color: #666;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 10px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            font-size: 0.7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--sport-gold);
            margin-bottom: 10px;
            display: block;
        }

        /* SportLux Input Styling */
        .form-control {
            width: 100%;
            background: var(--sport-input);
            border: 1px solid #333;
            padding: 15px;
            border-radius: 12px;
            color: #fff;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--sport-gold);
            background: #222;
            box-shadow: 0 0 15px rgba(212, 175, 55, 0.1);
        }

        /* Readonly specific styling */
        .form-control[readonly] {
            border-color: #222;
            color: #888;
            cursor: not-allowed;
            background: transparent;
        }

        .btn-submit {
            width: 100%;
            padding: 18px;
            background-color: #fff;
            color: #000;
            border: none;
            border-radius: 12px;
            font-weight: 800;
            text-transform: uppercase;
            font-size: 0.9rem;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background-color: var(--sport-gold);
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(212, 175, 55, 0.2);
        }
.footer-note {
    font-size: 0.8rem;
    color: #888; /* Changed from default to a sleek SportLux Gray */
    text-align: center;
    margin-top: 25px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
    transition: color 0.3s ease;
}

.footer-note:hover {
    color: var(--sport-neon); /* Glows Neon when the user hovers over it */
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="support-wrapper">
        <div class="support-card">
            <div class="support-header">
                <h2>Complaint Box</h2>
                <p>Submit Your Complaint</p>
            </div>

            <div class="form-group">
                <label class="form-label">Member Name</label>
                <asp:TextBox ID="txtName" runat="server" 
                    CssClass="form-control" ReadOnly="true"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Feedback Details</label>
                <asp:TextBox ID="txtComplaint" runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine" Rows="5"
                    placeholder="How can we improve your experience?"></asp:TextBox>
            </div>

           <%-- നിലവിലുള്ള ബട്ടൺ കോഡ് --%>
<asp:Button ID="btnSubmit" runat="server"
    Text="Send Message"
    CssClass="btn-submit"
    OnClick="btnSubmit_Click" />

<%-- മെസ്സേജ് കാണിക്കാൻ ഈ ലേബൽ മാത്രം ബട്ടണ് താഴെ ചേർക്കുക --%>
<div style="text-align: center; margin-top: 20px;">
    <asp:Label ID="lblMessage" runat="server" ForeColor="#3AF27E" 
        Font-Bold="true" Style="text-transform: uppercase; font-size: 0.85rem; letter-spacing: 1px;"></asp:Label>
</div>
        
        <p class="footer-note">Our SportLux support team typically responds within 24 hours.</p>
    </div>
</asp:Content>
