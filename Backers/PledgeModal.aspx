<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PledgeModal.aspx.cs" Inherits="CrowedBridge.Backers.PledgeModal" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Back This Project — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #F7F7F5; color: #18181B; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 24px; }
        .modal-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; max-width: 520px; width: 100%; padding: 32px; box-shadow: 0 12px 32px rgba(0,0,0,0.06); }
        .back-link { color: #B45309; font-weight: 700; text-decoration: none; font-size: 13px; display: inline-block; margin-bottom: 14px; }
        .title { font-size: 24px; font-weight: 800; margin-bottom: 4px; }
        .sub { font-size: 13px; color: #71717A; margin-bottom: 22px; }
        .tier-box { border: 1.5px solid #E4E4E7; border-radius: 12px; padding: 14px 16px; margin-bottom: 12px; cursor: pointer; display: flex; justify-content: space-between; align-items: center; }
        .tier-box:hover { border-color: #FA6400; background: #FFF7ED; }
        .tier-amt { font-size: 16px; font-weight: 800; color: #FA6400; }
        .group { margin: 18px 0; }
        .label { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; }
        .input { width: 100%; padding: 11px 14px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 15px; font-weight: 700; }
        .btn-pay { width: 100%; padding: 13px; border: none; border-radius: 10px; background: #FA6400; color: #FFFFFF; font-size: 15px; font-weight: 700; cursor: pointer; }
        .btn-pay:hover { background: #E05A00; }
    </style>
    <script>
        function setAmt(v) { document.getElementById('<%= txtAmount.ClientID %>').value = v; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="modal-card">
            <a href="AuthenticatedHomepage.aspx" class="back-link">&larr; Back to Campaigns</a>
            <h1 class="title">Support <asp:Label ID="lblProjectTitle" runat="server" Text="Campaign"></asp:Label></h1>
            <p class="sub">Select a reward tier or enter a custom contribution amount.</p>

            <div class="tier-box" onclick="setAmt(2500)">
                <div><strong>Supporter Pack</strong><div style="font-size:12px; color:#71717A;">Digital shoutout &amp; founder thank you note</div></div>
                <div class="tier-amt">&#x20B9;2,500</div>
            </div>
            <div class="tier-box" onclick="setAmt(10000)">
                <div><strong>Early Adopter Bundle</strong><div style="font-size:12px; color:#71717A;">First-gen product + launch event invite</div></div>
                <div class="tier-amt">&#x20B9;10,000</div>
            </div>

            <div class="group">
                <label class="label">Pledge Amount (&#x20B9;)</label>
                <asp:TextBox ID="txtAmount" runat="server" CssClass="input" Text="2500"></asp:TextBox>
            </div>

            <div class="group">
                <label class="label">Payment Method</label>
                <asp:DropDownList ID="ddlMethod" runat="server" CssClass="input" style="font-weight:500;">
                    <asp:ListItem Text="UPI (GPay / PhonePe / Paytm)" Value="UPI"></asp:ListItem>
                    <asp:ListItem Text="NetBanking / NEFT" Value="NetBanking"></asp:ListItem>
                    <asp:ListItem Text="Debit / Credit Card" Value="Card"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnConfirmPledge" runat="server" Text="Confirm & Complete Pledge" CssClass="btn-pay" OnClick="btnConfirmPledge_Click" />
        </div>
    </form>
</body>
</html>