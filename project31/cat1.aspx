<%@ Page Title="SportLux - Categories" Language="C#" MasterPageFile="~/home.Master" AutoEventWireup="true" CodeBehind="cat1.aspx.cs" Inherits="project31.cat1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        body {
            background-color: #0f0f0f; /* Deeper black for better contrast */
            color: #ffffff;
            font-family: 'Montserrat', sans-serif;
        }

       /* Updated Container */
.category-container {
    text-align: center; /* Centers the DataList table */
    padding: 60px 20px;
    width: 100%;
}

/* Ensure the DataList table itself is centered */
#ContentPlaceHolder1_DataList1 {
    margin: 0 auto;
}

.product-card {
    background: #1a1a1a;
    border: 1px solid #2a2a2a;
    border-radius: 12px;
    padding: 24px;
    text-align: center;
    transition: all 0.3s ease-in-out;
    width: 240px; /* Slightly reduced to fit 4 columns better */
    margin: 10px; /* Reduced margin for better spacing */
    box-shadow: 0 4px 15px rgba(0,0,0,0.5);
    display: inline-block; /* Helps with internal alignment */
}

        /* Refined Glow on Hover */
        .product-card:hover {
            transform: translateY(-8px);
            border-color: #00ff88;
            box-shadow: 0 12px 40px rgba(0, 255, 136, 0.15);
        }

        .image-wrapper {
            width: 100%;
            height: 180px;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 20px;
            background: #000;
        }

        .image-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: contain; /* Changed to contain to keep logos from cropping */
            padding: 10px;
            transition: transform 0.5s ease;
        }

        .product-card:hover .image-wrapper img {
            transform: scale(1.05);
        }

        .product-title {
            display: block;
            font-weight: 800;
            font-size: 1.1rem;
            color: #ffffff;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-bottom: 20px;
        }

        /* Matching the Logo's Neon Green */
        .view-btn {
            display: inline-block;
            background-color: transparent;
            color: #00ff88 !important;
            border: 1.5px solid #00ff88;
            text-decoration: none;
            padding: 12px 20px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.2s ease;
        }

        .view-btn:hover {
            background-color: #00ff88;
            color: #000 !important;
            box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
            text-decoration: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="category-container">
    <asp:DataList ID="DataList1" runat="server" 
        RepeatDirection="Horizontal" 
        RepeatColumns="4" 
        RepeatLayout="Table" 
        CellPadding="10">
        <ItemTemplate>
            <div class="product-card">
                <div class="image-wrapper">
                    <asp:Image ID="Image1" runat="server" 
                        ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("cimage"),0,((byte[])Eval("cimage")).Length) %>' />
                </div>
                <div class="card-content">
                    <asp:Label ID="Label1" runat="server" CssClass="product-title" Text='<%# Eval("cname") %>'></asp:Label>
                    <br /> <asp:LinkButton ID="LinkButton1" runat="server" CssClass="view-btn" 
                        OnClick="LinkButton1_Click" CommandArgument='<%# Eval("cid") %>'>
                        Explore View
                    </asp:LinkButton>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</div>
</asp:Content>