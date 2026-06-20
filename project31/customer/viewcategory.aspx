<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="viewcategory.aspx.cs" Inherits="project31.customer.viewcategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <style>
    /* Main container background to match Master Page */
    body {
        background-color: #1a1a1a;
        color: #fff;
    }

    /* Modern Dark Card Design */
    .product-card {
        background: #222; /* Slightly lighter than the background */
        border: 1px solid #333;
        border-radius: 15px;
        padding: 20px;
        text-align: center;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        width: 260px;
        margin: 15px;
        position: relative;
        overflow: hidden;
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
        height: 200px;
        border-radius: 10px;
        overflow: hidden;
        margin-bottom: 15px;
        background: #111;
    }

    .image-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }

    .product-card:hover .image-wrapper img {
        transform: scale(1.1);
    }

    /* Text Styling */
    .product-title {
        display: block;
        font-family: 'Montserrat', sans-serif;
        font-weight: 700;
        font-size: 1.2rem;
        color: #fff;
        text-transform: uppercase;
        letter-spacing: 1px;
        margin-bottom: 15px;
    }

    /* Neon Button to match Logo */
    .view-btn {
        display: inline-block;
        background-color: transparent;
        color: #00ff88 !important;
        border: 2px solid #00ff88;
        text-decoration: none;
        padding: 10px 25px;
        border-radius: 5px;
        font-size: 0.85rem;
        font-weight: 700;
        text-transform: uppercase;
        transition: all 0.3s ease;
        cursor: pointer;
    }

    .view-btn:hover {
        background-color: #00ff88;
        color: #111 !important;
        box-shadow: 0 0 15px rgba(0, 255, 136, 0.4);
        text-decoration: none;
    }

    /* DataList centering */
    #DataList1 {
        margin: 40px auto;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="display: flex; justify-content: center; padding: 40px 0;">
        <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" CellPadding="10">
            <ItemTemplate>
                <div class="product-card">
                    <div class="image-wrapper">
                        <asp:Image ID="Image1" runat="server" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("cimage"),0,((byte[])Eval("cimage")).Length) %>' />
                    </div>
                    <div class="card-content">
                        <asp:Label ID="Label1" runat="server" CssClass="product-title" Text='<%# Eval("cname") %>'></asp:Label>
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="view-btn" 
                            OnClick="LinkButton1_Click" CommandArgument='<%# Eval("cid") %>'>
                            Explore View
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>