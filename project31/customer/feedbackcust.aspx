<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="feedbackcust.aspx.cs" Inherits="project31.customer.feedbackcust" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style>
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-dark-gray: #1a1a1a;
            --sport-red: #ff4d4d;
            --sport-blue: #00d4ff;
        }

        .sporlux-container { 
            padding: 60px 20px; 
            background: var(--sport-black); 
            color: #fff; 
            min-height: 100vh;
            font-family: 'Inter', sans-serif;
        }

        .header-section { margin-bottom: 40px; border-left: 5px solid var(--sport-neon); padding-left: 20px; }
        .header-section h2 { 
            font-family: 'Montserrat', sans-serif; 
            text-transform: uppercase; 
            letter-spacing: -1px; 
            margin: 0; 
            font-size: 2.2rem;
        }

        /* Modern Card List */
        .feedback-grid { display: grid; gap: 20px; margin-top: 30px; }
        
        .feedback-card { 
            background: linear-gradient(145deg, #141414, #0a0a0a);
            border: 1px solid #222;
            border-radius: 16px;
            padding: 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: 0.3s;
        }

        .feedback-card:hover { border-color: #444; transform: translateY(-3px); box-shadow: 0 10px 30px rgba(0,0,0,0.5); }

        .item-info { flex: 1; }
        .order-id { font-size: 0.7rem; color: #666; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 5px; display: block; }
        .product-name { font-size: 1.1rem; font-weight: 800; color: #fff; text-transform: uppercase; margin-bottom: 8px; display: block; }
        
        .status-badge { 
            display: inline-block; 
            padding: 4px 12px; 
            border-radius: 20px; 
            font-size: 10px; 
            font-weight: 800; 
            text-transform: uppercase; 
        }
        .status-pending { background: rgba(255, 77, 77, 0.1); color: var(--sport-red); border: 1px solid var(--sport-red); }
        .status-reviewed { background: rgba(204, 255, 0, 0.1); color: var(--sport-neon); border: 1px solid var(--sport-neon); }

        .feedback-text { color: #888; font-style: italic; margin-top: 10px; font-size: 0.9rem; border-left: 2px solid #333; padding-left: 10px; }

        /* Action Buttons */
        .action-group { display: flex; gap: 15px; align-items: center; }

        .btn-action { 
            padding: 10px 20px; 
            border-radius: 8px; 
            font-weight: 800; 
            text-transform: uppercase; 
            font-size: 0.7rem; 
            cursor: pointer; 
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-give { background: var(--sport-neon); color: #000; border: none; }
        .btn-give:hover { background: #fff; box-shadow: 0 0 20px rgba(204, 255, 0, 0.3); }

        .btn-edit { color: var(--sport-blue); border: 1px solid var(--sport-blue); background: transparent; }
        .btn-edit:hover { background: var(--sport-blue); color: #000; }

        .btn-delete { color: var(--sport-red); border: 1px solid var(--sport-red); background: transparent; }
        .btn-delete:hover { background: var(--sport-red); color: #fff; }

        /* Edit Panel Styling */
        .edit-panel { 
            background: #111; 
            border-radius: 20px; 
            border: 1px solid var(--sport-neon); 
            padding: 30px; 
            margin-top: 40px; 
            box-shadow: 0 0 40px rgba(204, 255, 0, 0.05);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="sporlux-container">
        <div class="header-section">
            <span style="color:var(--sport-neon); font-weight:800; font-size: 0.8rem; text-transform:uppercase;">Performance Center</span>
            <h2>Feedback & Reviews</h2>
        </div>

        <div class="feedback-grid">
            <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                <ItemTemplate>
                    <div class="feedback-card">
                        <div class="item-info">
                            <span class="order-id">Transaction #<%# Eval("oid") %></span>
                            <span class="product-name"><%# Eval("pname") %></span>
                            
                            <span class='status-badge <%# Eval("status").ToString() == "8" ? "status-reviewed" : "status-pending" %>'>
                                <%# Eval("status").ToString() == "8" ? "Reviewed" : "Feedback Required" %>
                            </span>

                            <div class="feedback-text">
                                <%# Eval("ftext") ?? "No feedback provided yet. Your input helps us optimize." %>
                            </div>
                        </div>

                        <div class="action-group">
                            <%-- Add Button --%>
                            <asp:Button ID="btn_add" runat="server" Text="Give Feedback" 
                                Visible='<%# Eval("status").ToString() == "5" %>'
                                CommandName="Add" CommandArgument='<%# Eval("oid") %>' CssClass="btn-action btn-give" />

                            <%-- Edit Link --%>
                            <asp:LinkButton ID="btn_edit" runat="server" Text="Edit" CssClass="btn-action btn-edit"
                                Visible='<%# Eval("status").ToString() == "8" %>'
                                CommandName="Edit" CommandArgument='<%# Eval("oid") %>' />
                            
                            <%-- Delete Link --%>
                            <asp:LinkButton ID="btn_del" runat="server" Text="Delete" CssClass="btn-action btn-delete"
                                Visible='<%# Eval("status").ToString() == "8" %>'
                                CommandName="Delete" CommandArgument='<%# Eval("oid") %>' 
                                OnClientClick="return confirm('Archive this review?');" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <%-- Updated Edit Panel --%>
        <asp:Panel ID="pnlEdit" runat="server" Visible="false" CssClass="edit-panel">
            <h4 style="color:var(--sport-neon); font-family:'Montserrat'; text-transform:uppercase;">
                Modify Performance Review: #<asp:Label ID="lblOid" runat="server" />
            </h4>
            <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" Rows="4" 
                placeholder="Update your experience details..."
                style="width:100%; margin:20px 0; background:#000; color:#fff; border:1px solid #333; border-radius:12px; padding:15px; outline:none; font-family:'Inter';"></asp:TextBox>
            
            <div style="display:flex; align-items:center;">
                <asp:Button ID="btnSave" runat="server" Text="Update Feedback" OnClick="btnSave_Click" CssClass="btn-action btn-give" style="padding:15px 30px;" />
                <asp:Button ID="btnCancel" runat="server" Text="Discard Changes" OnClick="btnCancel_Click" 
                    style="background:transparent; color:#666; border:none; margin-left:20px; cursor:pointer; font-weight:800; text-transform:uppercase; font-size:0.7rem;" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>