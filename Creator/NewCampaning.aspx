<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NewCampaning.aspx.cs" Inherits="CrowedBridge.Creator.NewCampaning" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Start New Campaign — Creator Hub</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #F8F8F6; padding: 40px 20px; color: #18181B; }
        .card { max-width: 600px; margin: 0 auto; background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 36px; }
        .title { font-size: 24px; font-weight: 800; margin: 12px 0 6px; }
        .sub { font-size: 13px; color: #71717A; margin-bottom: 24px; }
        .group { margin-bottom: 16px; }
        .label { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; }
        .input { width: 100%; padding: 10px 12px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 14px; }
        .btn { width: 100%; padding: 12px; border: none; border-radius: 8px; background: #FA6400; color: #FFFFFF; font-weight: 700; font-size: 15px; cursor: pointer; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <a href="Dashboard.aspx" style="font-size:13px; font-weight:600; color:#52525B; text-decoration:none;">&larr; Back to Creator Hub</a>
            <h1 class="title">Create New Campaign</h1>
            <p class="sub">Submit your project for Admin review and community funding.</p>

            <div class="group">
                <label class="label">Campaign Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="input" placeholder="e.g. Solar Microgrid Initiative"></asp:TextBox>
            </div>
            <div class="group">
                <label class="label">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input"></asp:DropDownList>
            </div>
            <div class="group">
                <label class="label">City / Location</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="input" placeholder="e.g. Ahmedabad"></asp:TextBox>
            </div>
            <div class="group">
                <label class="label">Target Goal (&#x20B9;)</label>
                <asp:TextBox ID="txtTarget" runat="server" CssClass="input" placeholder="250000"></asp:TextBox>
            </div>
            <div class="group">
                <label class="label">Project Description</label>
                <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="4" CssClass="input" placeholder="Describe your impact and how funds will be used..."></asp:TextBox>
            </div>

            <asp:Button ID="btnLaunch" runat="server" Text="Submit Campaign" CssClass="btn" OnClick="btnLaunch_Click" />
        </div>
    </form>
</body>
</html>