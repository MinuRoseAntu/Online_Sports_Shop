<%@ Page Title="" Language="C#" MasterPageFile="~/customer/Site1.Master" AutoEventWireup="true" CodeBehind="CustomerFeedReport.aspx.cs" Inherits="project31.CustomerFeedReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&family=Montserrat:wght@900&display=swap" rel="stylesheet">
    <style type="text/css">
        :root {
            --sport-neon: #ccff00;
            --sport-black: #0a0a0a;
            --sport-card: #141414;
            --sport-border: #222;
        }

        body { 
            background-color: var(--sport-black); 
            font-family: 'Inter', sans-serif; 
            color: #fff; 
        }
        
        .portal-container { padding: 50px 20px; max-width: 1100px; margin: auto; }
        
        /* Header Setup */
        .report-header { margin-bottom: 40px; border-left: 5px solid var(--sport-neon); padding-left: 20px; }
        .report-header h2 { font-family: 'Montserrat', sans-serif; text-transform: uppercase; letter-spacing: -1px; margin: 0; font-size: 2.2rem; }
        .report-header p { color: #666; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; margin-top: 5px; }

        /* Report Log Display */
        .history-grid { display: grid; gap: 20px; }
        
        .history-card { 
            background: linear-gradient(145deg, #141414, #0a0a0a);
            border: 1px solid var(--sport-border);
            border-radius: 16px;
            padding: 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .meta-group { flex: 1; }
        .txn-lbl { font-size: 0.75rem; color: #555; font-family: monospace; text-transform: uppercase; letter-spacing: 1px; display: block; margin-bottom: 5px; }
        .prod-title { font-size: 1.1rem; font-weight: 800; color: #fff; text-transform: uppercase; margin-bottom: 12px; display: block; }
        
        .review-quote { 
            color: #b3b3b3; 
            font-style: italic; 
            font-size: 0.95rem; 
            border-left: 2px solid var(--sport-neon); 
            padding-left: 15px; 
            margin: 5px 0;
            line-height: 1.5;
        }

        .badge-verified { 
            background: rgba(204, 255, 0, 0.08); 
            color: var(--sport-neon); 
            border: 1px solid rgba(204, 255, 0, 0.3); 
            padding: 6px 14px; 
            border-radius: 20px; 
            font-size: 11px; 
            font-weight: 800; 
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-container">
        <div class="report-header">
            <h2>My Review History</h2>
            <p>Verified Performance Feedback Logs</p>
        </div>

        <div class="history-grid">
            <asp:Repeater ID="RepeaterHistory" runat="server">
                <ItemTemplate>
                    <div class="history-card">
                        <div class="meta-group">
                            <span class="txn-lbl">Receipt Link: #TXN_<%# Eval("oid") %></span>
                            <span class="prod-title"><%# Eval("pname") %></span>
                            
                            <div class="review-quote">
                                "<%# Eval("ftext") %>"
                            </div>
                        </div>

                        <div>
                            <span class="badge-verified">Published</span>
                        </div>
                    </div>
                </ItemTemplate>
                <FooterTemplate>
                    <asp:Panel ID="pnlEmpty" runat="server" Visible='<%# RepeaterHistory.Items.Count == 0 %>' Style="text-align: center; padding: 40px; color: #444;">
                        <p style="text-transform: uppercase; letter-spacing: 1px; font-size: 0.85rem;">No submitted product reviews found in your registry log.</p>
                    </asp:Panel>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
