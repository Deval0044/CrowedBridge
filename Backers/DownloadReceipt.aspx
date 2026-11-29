<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DownloadReceipt.aspx.cs" Inherits="CrowedBridge.Backers.DownloadReceipt" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tax &amp; Pledge Receipt — CrowdBridge</title>
    <style>
        body { background: #FAF9F6; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; padding: 40px; }
        .receipt { max-width: 600px; margin: 0 auto; background: #FFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 36px; }
        .row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #F4F4F5; font-size: 14px; }
        .btn-print { background: #FA6400; color: #FFF; border: none; padding: 11px 20px; border-radius: 8px; font-weight: 700; cursor: pointer; margin-top: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="receipt">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
                <strong style="font-size:22px; color:#B45309;">CrowdBridge Receipt</strong>
                <span style="background:#ECFDF5; color:#059669; padding:4px 12px; border-radius:20px; font-size:12px; font-weight:700;">VERIFIED PAYMENT</span>
            </div>
            <div class="row"><span>Receipt Number</span><strong><asp:Label ID="lblReceiptNo" runat="server"></asp:Label></strong></div>
            <div class="row"><span>Backer Name</span><strong><asp:Label ID="lblBacker" runat="server"></asp:Label></strong></div>
            <div class="row"><span>Campaign Supported</span><strong><asp:Label ID="lblProject" runat="server"></asp:Label></strong></div>
            <div class="row"><span>Pledge Date</span><strong><asp:Label ID="lblDate" runat="server"></asp:Label></strong></div>
            <div class="row" style="border:none; font-size:18px;"><span>Total Amount Paid</span><strong style="color:#FA6400;">&#x20B9;<asp:Label ID="lblAmount" runat="server"></asp:Label></strong></div>

            <button type="button" class="btn-print" onclick="window.print()">Print / Save as PDF</button>
            <a href="BackerDashboard.aspx" style="margin-left:14px; color:#3F3F46; font-size:13px; font-weight:600; text-decoration:none;">&larr; Back to Dashboard</a>
        </div>
    </form>
</body>
</html>