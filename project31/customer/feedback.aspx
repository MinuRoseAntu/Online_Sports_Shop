
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="project31.customer.feedback" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Elite Feedback | SportLux</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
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
            max-width: 400px;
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

        .form-container input:focus, 
        .form-container textarea:focus {
            outline: none;
            border-color: var(--sport-neon);
            background: #222;
            box-shadow: 0 0 15px rgba(204, 255, 0, 0.1);
        }

        .star-rating {
            display: flex;
            flex-direction: row-reverse;
            justify-content: flex-end;
            gap: 10px;
            margin-bottom: 10px;
        }

        .star-rating input {
            display: none;
        }

        .star-rating label {
            font-size: 32px;
            color: #333;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .star-rating label:hover,
        .star-rating label:hover ~ label,
        .star-rating input:checked ~ label {
            color: var(--sport-neon);
            text-shadow: 0 0 15px rgba(204, 255, 0, 0.4);
        }

        .btn-submit {
            width: 100%;
            padding: 18px;
            background: var(--sport-neon);
            color: #000;
            border: none;
            border-radius: 12px;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background: #fff;
            box-shadow: 0 10px 20px rgba(204, 255, 0, 0.2);
            transform: translateY(-2px);
        }

        /* --- New Back to Home Button Style --- */
        .btn-home {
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

        .btn-home:hover {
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
        <h2>Feedback</h2>
        <form id="feedbackForm" runat="server">
            <div class="input-group">
                <label for="txtName">Elite Member Name</label>
                <input type="text" id="txtName" runat="server" placeholder="Enter your name" required />
            </div>

            <div class="input-group">
                <label for="txtFeedback">Performance Review</label>
                <textarea id="txtFeedback" runat="server" placeholder="How was your experience?" rows="4" required></textarea>
            </div>

            <div class="input-group">
                <label>Experience Rating</label>
                <div class="star-rating">
                    <input type="radio" id="star1" name="rating" value="5" runat="server" />
                    <label for="star1">&#9733;</label>
                    <input type="radio" id="star2" name="rating" value="4" runat="server" />
                    <label for="star2">&#9733;</label>
                    <input type="radio" id="star3" name="rating" value="3" runat="server" />
                    <label for="star3">&#9733;</label>
                    <input type="radio" id="star4" name="rating" value="4" runat="server" />
                    <label for="star4">&#9733;</label>
                    <input type="radio" id="star5" name="rating" value="1" runat="server" />
                    <label for="star5">&#9733;</label>
                </div>
            </div>

            <button type="submit" runat="server" onserverclick="SubmitFeedback" class="btn-submit">
                Transmit Feedback
            </button>

            <%-- Added Back to Home Link --%>
            <asp:LinkButton ID="lnkHome" runat="server" PostBackUrl="home_cust2.aspx" CssClass="btn-home">
                ← Return to Dashboard
            </asp:LinkButton>

            <div class="info-text">
                Your data is used to optimize the SportLux ecosystem.
            </div>
        </form>
    </div>

</body>
</html>
