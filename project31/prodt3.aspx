<%@ Page Title="" Language="C#" MasterPageFile="~/home.Master" AutoEventWireup="true" CodeBehind="prodt3.aspx.cs" Inherits="project31.prodt3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700;800&family=Inter:wght@400;600&display=swap" rel="stylesheet" />
    <style type="text/css">
        /* Main container matching Master Page & Category style */
        .page-wrapper {
            background-color: #1a1a1a;
            padding: 60px 5%;
            min-height: 100vh;
        }

       /* Updated Container */
.product-grid-container {
    text-align: center; /* Centers the DataList table */
    width: 100%;
}

/* Ensure the DataList internal table is centered */
#ContentPlaceHolder1_DataList1 {
    margin: 0 auto;
}

.product-card {
    background: #222; 
    border: 1px solid #333;
    border-radius: 15px;
    width: 260px; /* Adjusted width to fit 4-columns comfortably */
    margin: 10px;
    padding: 20px;
    text-align: left; 
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    display: inline-block; /* Crucial for horizontal alignment */
    vertical-align: top;   /* Keeps cards aligned even if titles vary in length */
}
        /* Neon glow effect on hover */
        .product-card:hover {
            transform: translateY(-10px);
            border-color: #00ff88;
            box-shadow: 0 10px 30px rgba(0, 255, 136, 0.2);
        }

        /* Image Styling */
        .image-wrapper {
            width: 100%;
            height: 220px;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 15px;
            background: #111;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .image-wrapper img {
            max-width: 90%;
            max-height: 90%;
            object-fit: contain;
            transition: transform 0.5s ease;
        }

        .product-card:hover .image-wrapper img {
            transform: scale(1.1);
        }

        /* Rating Badge (Reference UI element) */
        .rating-badge {
            position: absolute;
            bottom: 10px;
            left: 10px;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2px 8px;
            font-size: 11px;
            font-weight: 600;
            color: #00ff88;
            border-radius: 4px;
        }

        /* Typography */
        .brand-label {
            display: block;
            font-family: 'Montserrat', sans-serif;
            font-weight: 800;
            font-size: 14px;
            color: #00ff88; /* Neon brand accent */
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }

        .product-title {
            display: block;
            font-family: 'Inter', sans-serif;
            font-weight: 600;
            font-size: 1.1rem;
            color: #fff;
            margin-bottom: 15px;
            height: 44px;
            overflow: hidden;
            line-height: 1.4;
        }

        /* Pricing Style */
        .price-row {
            display: flex;
            align-items: baseline;
            gap: 10px;
            margin-bottom: 20px;
        }

        .price-new {
            font-size: 1.3rem;
            font-weight: 700;
            color: #fff;
        }

        .price-old {
            font-size: 0.9rem;
            color: #777;
            text-decoration: line-through;
        }

        /* Neon Button (Identical to Category) */
        .view-btn {
            display: block;
            width: 100%;
            background-color: transparent;
            color: #00ff88 !important;
            border: 2px solid #00ff88;
            text-decoration: none;
            padding: 12px 0;
            border-radius: 5px;
            font-size: 0.85rem;
            font-weight: 700;
            text-transform: uppercase;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .view-btn:hover {
            background-color: #00ff88;
            color: #111 !important;
            box-shadow: 0 0 15px rgba(0, 255, 136, 0.4);
            text-decoration: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-wrapper">
        <div class="product-grid-container">
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" RepeatLayout="Table">
                <ItemTemplate>
                    <div class="product-card">
                        <div class="image-wrapper">
                            <asp:Image ID="Image1" runat="server" 
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("pimage")) %>' />
                            
                            <div class="rating-badge">
                                ★ 4.5 | 1.2k
                            </div>
                        </div>

                        <div class="card-content">
                            <span class="brand-label">SPORTLUX</span>
                            
                            <asp:Label ID="Label1" runat="server" CssClass="product-title" 
                                Text='<%# Eval("pname") %>'></asp:Label>
                            
                            <div class="price-row">
                                <span class="price-new">₹<%# Eval("pprice") %></span>
                                <span class="price-old">₹<%# Convert.ToDouble(Eval("pprice")) + 200 %></span>
                            </div>

                            <asp:LinkButton ID="LinkButton1" runat="server" CssClass="view-btn" 
                                OnClick="LinkButton1_Click" CommandArgument='<%# Eval("pid") %>'>
                                View Details
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>