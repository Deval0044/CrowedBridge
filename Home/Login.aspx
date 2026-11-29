<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CrowedBridge.Home.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign In — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #F8F8F6; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; width: 100%; max-width: 420px; padding: 36px; box-shadow: 0 10px 30px rgba(0,0,0,0.04); }
        .brand { font-size: 22px; font-weight: 800; color: #E65100; text-decoration: none; display: block; margin-bottom: 8px; }
        .title { font-size: 24px; font-weight: 800; color: #18181B; margin-bottom: 6px; }
        .sub { font-size: 13px; color: #71717A; margin-bottom: 24px; }
        .group { margin-bottom: 16px; }
        .label { display: block; font-size: 13px; font-weight: 700; color: #3F3F46; margin-bottom: 6px; }
        .input { width: 100%; padding: 11px 14px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 14px; }
        .input:focus { outline: none; border-color: #FA6400; }
        .btn { width: 100%; padding: 12px; border: none; border-radius: 8px; background: #FA6400; color: #FFFFFF; font-size: 15px; font-weight: 700; cursor: pointer; margin-top: 6px; }
        .btn:hover { background: #E05A00; }
        .err-box { background: #FEF2F2; border: 1px solid #FECACA; color: #B91C1C; padding: 12px; border-radius: 8px; font-size: 13px; margin-bottom: 16px; }
        .links { margin-top: 20px; text-align: center; font-size: 13px; color: #52525B; line-height: 1.8; }
        .links a { color: #FA6400; font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <a href="../Default.aspx" class="brand">CrowdBridge</a>
            <h1 class="title">Sign In to Your Account</h1>
            <p class="sub">One unified login for Backers, Creators, and Admins.</p>

            <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="err-box">
                <asp:Label ID="lblError" runat="server"></asp:Label><br />
                <a href="UserRegister.aspx" style="color:#B91C1C; font-weight:800; text-decoration:underline;">Not registered yet? Create an account &rarr;</a>
            </asp:Panel>

            <div class="group">
                <label class="label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="you@example.com"></asp:TextBox>
            </div>
            <div class="group">
                <label class="label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" placeholder="Enter your password"></asp:TextBox>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn" OnClick="btnLogin_Click" />

            <div class="links">
                New to CrowdBridge? <a href="UserRegister.aspx">Register Now</a><br />
                <a href="../Default.aspx" style="color:#71717A; font-weight:600;">&larr; Back to Home</a>
            </div>
        </div>
    </form>
</body>
</html>