<%@ Page Title="" Language="C#" MasterPageFile="~/home.Master" AutoEventWireup="true" CodeBehind="subcat2.aspx.cs" Inherits="project31.subcat2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;900&family=Inter:wght@400;600&display=swap" rel="stylesheet" />
    <style type="text/css">
        /* Page Background */
        body {
            background-color: #1a1a1a;
            color: #fff;
        }
/* Updated Container */
.subcategory-container {
    padding: 60px 20px;
    text-align: center; /* Centers the internal table */
    width: 100%;
}

/* Ensure the DataList table itself is centered */
#ContentPlaceHolder1_DataList1 {
    margin: 0 auto;
}

/* Updated Card for better spacing */
.sc-card {
    background: rgba(255, 255, 255, 0.03);
    border: 1px solid rgba(255, 255, 255, 0.08);
    border-radius: 20px;
    padding: 25px;
    text-align: center;
    width: 280px; /* Reduced slightly to ensure 3 fit across most screens */
    margin: 10px;
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    display: inline-block; /* Essential for alignment */
    vertical-align: top; /* Keeps cards aligned even if titles have different lengths */
}
        /* Glassmorphism Card */
        .sc-card {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 20px;
            padding: 25px;
            text-align: center;
            width: 300px;
            margin: 15px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
        }

        .sc-card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.06);
            border-color: #00ff88;
            box-shadow: 0 15px 35px rgba(0, 255, 136, 0.15);
        }

        /* Image Styling */
        .sc-image-box {
            width: 100%;
            height: 240px;
            border-radius: 12px;
            overflow: hidden;
            background-color: #000;
            margin-bottom: 20px;
        }

        .sc-image-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .sc-card:hover .sc-image-box img {
            transform: scale(1.1) rotate(1deg);
        }

        /* NEW: The Category Context Label */
        .sc-category-tag {
            display: block;
            font-family: 'Inter', sans-serif;
            font-size: 10px;
            font-weight: 800;
            color: #00ff88; /* Neon Brand Color */
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        /* Main Subcategory Title */
        .sc-title {
            display: block;
            color: #fff;
            font-family: 'Montserrat', sans-serif;
            font-size: 1.25rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 22px;
        }

        /* Action Button */
        .sc-btn {
            display: block;
            width: 100%;
            background-color: transparent;
            color: #fff !important;
            text-decoration: none;
            padding: 12px 0;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.85rem;
            text-transform: uppercase;
            border: 1.5px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .sc-card:hover .sc-btn {
            background-color: #00ff88;
            border-color: #00ff88;
            color: #111 !important;
            box-shadow: 0 5px 15px rgba(0, 255, 136, 0.3);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="subcategory-container">
        <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="3" RepeatLayout="Table">
            <ItemTemplate>
                <div class="sc-card">
                    <div class="sc-image-box">
                        <asp:Image ID="Image1" runat="server" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("scimage")) %>' />
                    </div>

                    <div class="sc-content">
                        <span class="sc-category-tag"></span>
                        
                        <asp:Label ID="Label1" runat="server" CssClass="sc-title" 
                            Text='<%# Eval("sname") %>'></asp:Label>
                        
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="sc-btn" 
                            OnClick="LinkButton1_Click" CommandArgument='<%# Eval("scid") %>'>
                            Explore Gear
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>