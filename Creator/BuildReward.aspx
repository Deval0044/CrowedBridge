<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BuildReward.aspx.cs" Inherits="CrowedBridge.Creator.BuildReward" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Build Reward Tiers — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; padding: 28px 48px; }
        .container { max-width: 1120px; margin: 0 auto; }
        .back-link { display: inline-block; color: #52525B; text-decoration: none; font-size: 13px; font-weight: 700; margin-bottom: 18px; }
        .page-title { font-size: 32px; font-weight: 800; color: #FA6400; margin-bottom: 6px; }
        .page-sub { font-size: 14px; color: #71717A; margin-bottom: 28px; }

        .split-grid { display: grid; grid-template-columns: 360px 1fr; gap: 28px; align-items: start; }
        .form-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 24px; }
        .form-card h2 { font-size: 18px; font-weight: 800; padding-bottom: 14px; border-bottom: 1px solid #F4F4F5; margin-bottom: 18px; }

        .f-group { margin-bottom: 16px; }
        .f-lbl { display: block; font-size: 12px; font-weight: 700; margin-bottom: 6px; color: #18181B; }
        .f-inp { width: 100%; padding: 10px 12px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 13px; background: #FFFFFF; }
        .f-inp:focus { outline: none; border-color: #FA6400; }

        .btn-add { width: 100%; background: #FA6400; color: #FFFFFF; border: none; padding: 12px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; margin-top: 6px; }
        .btn-add:hover { background: #E05A00; }

        .tiers-head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .tiers-head h2 { font-size: 19px; font-weight: 800; }
        .badge-active { background: #F4F4F5; color: #52525B; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 700; }

        .tier-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-left: 4px solid #FA6400; border-radius: 14px; padding: 20px 24px; margin-bottom: 16px; }
        .tier-top { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; }
        .tier-amt { font-size: 20px; font-weight: 800; color: #FA6400; }
        .tier-actions { display: flex; gap: 12px; }
        .act-btn { background: none; border: none; font-size: 13px; font-weight: 700; cursor: pointer; color: #52525B; }
        .act-btn.del { color: #DC2626; }
        .tier-title { font-size: 17px; font-weight: 800; margin-bottom: 8px; }
        .tier-desc { font-size: 13px; color: #52525B; line-height: 1.5; margin-bottom: 12px; }
        .tier-deliv { font-size: 12px; color: #71717A; font-weight: 600; }

        .msg-ok { display: block; background: #ECFDF5; color: #059669; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 700; margin-bottom: 16px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <a href="Dashboard.aspx" class="back-link">&larr; Back to Creator Dashboard</a>

            <h1 class="page-title">Build Reward Tiers</h1>
            <p class="page-sub">Create compelling reward tiers to incentivize backers. Clearly define what they get for their support.</p>

            <asp:Label ID="lblMsg" runat="server" CssClass="msg-ok" Visible="false"></asp:Label>

            <div class="split-grid">
                <!-- Left: New / Edit Reward Tier Form -->
                <div class="form-card">
                    <h2><asp:Label ID="lblFormHeading" runat="server" Text="New Reward Tier"></asp:Label></h2>
                    <asp:HiddenField ID="hfEditTierID" runat="server" Value="0" />

                    <div class="f-group">
                        <label class="f-lbl">Minimum Pledge (&#x20B9;)</label>
                        <asp:TextBox ID="txtMinPledge" runat="server" CssClass="f-inp" placeholder="1000"></asp:TextBox>
                    </div>

                    <div class="f-group">
                        <label class="f-lbl">Tier Title</label>
                        <asp:TextBox ID="txtTierTitle" runat="server" CssClass="f-inp" placeholder="e.g., Early Bird Special"></asp:TextBox>
                    </div>

                    <div class="f-group">
                        <label class="f-lbl">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="f-inp" placeholder="Detail the rewards included in this tier..."></asp:TextBox>
                    </div>

                    <div class="f-group">
                        <label class="f-lbl">Estimated Delivery</label>
                        <asp:TextBox ID="txtDelivery" runat="server" CssClass="f-inp" placeholder="e.g., Dec 2026"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnAddTier" runat="server" Text="+ Add Reward Tier" CssClass="btn-add" OnClick="btnAddTier_Click" />
                </div>

                <!-- Right: Existing Tiers List -->
                <div>
                    <div class="tiers-head">
                        <h2>Existing Tiers</h2>
                        <span class="badge-active"><asp:Label ID="lblActiveCount" runat="server" Text="0"></asp:Label> Active</span>
                    </div>

                    <asp:Repeater ID="rptTiers" runat="server" OnItemCommand="rptTiers_ItemCommand">
                        <ItemTemplate>
                            <div class="tier-card">
                                <div class="tier-top">
                                    <div class="tier-amt">&#x20B9; <%# Convert.ToDecimal(Eval("MinPledge")).ToString("N0") %></div>
                                    <div class="tier-actions">
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditTier" CommandArgument='<%# Eval("TierID") %>' CssClass="act-btn">&#9998; Edit</asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteTier" CommandArgument='<%# Eval("TierID") %>' CssClass="act-btn del">&#128465; Delete</asp:LinkButton>
                                    </div>
                                </div>
                                <div class="tier-title"><%# Eval("TierTitle") %></div>
                                <div class="tier-desc"><%# Eval("Description") %></div>
                                <div class="tier-deliv">&#128197; Est. Delivery: <%# Eval("EstDelivery") %></div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </form>
</body>
</html>