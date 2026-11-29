<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditProfile.aspx.cs" Inherits="CrowedBridge.Backers.EditProfile" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Backer Profile Settings — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; flex-direction: column; min-height: 100vh; }

        .top-bar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 14px 48px; }
        .back-link { color: #18181B; text-decoration: none; font-size: 13px; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; }

        .main { flex: 1; max-width: 720px; width: 100%; margin: 40px auto; padding: 0 20px; }
        .page-title { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .page-sub { font-size: 13px; color: #71717A; margin-bottom: 26px; }

        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 32px; }

        /* Photo Row */
        .photo-row { display: flex; align-items: center; gap: 20px; padding-bottom: 24px; border-bottom: 1px solid #F4F4F5; margin-bottom: 24px; }
        .avatar-preview { width: 84px; height: 84px; border-radius: 50%; object-fit: cover; background: #EFECE6; border: 2px solid #E4E4E7; }
        .btn-photo { display: inline-block; background: #FFFFFF; border: 1px solid #E4E4E7; padding: 8px 16px; border-radius: 8px; font-size: 13px; font-weight: 700; cursor: pointer; color: #18181B; }
        .btn-photo:hover { background: #FAF9F6; }
        .photo-hint { font-size: 11px; color: #71717A; margin-top: 6px; }

        /* Form Fields */
        .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; margin-bottom: 18px; }
        .f-group { margin-bottom: 18px; }
        .lbl-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; }
        .f-lbl { font-size: 13px; font-weight: 700; color: #18181B; }
        .f-req { font-size: 11px; color: #71717A; }
        .f-inp { width: 100%; padding: 11px 14px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 13px; color: #18181B; background: #FFFFFF; }
        .f-inp:focus { outline: none; border-color: #FA6400; }
        .f-inp:read-only { background: #FAF9F6; color: #52525B; }

        .phone-wrap { display: flex; align-items: center; border: 1px solid #E4E4E7; border-radius: 9px; overflow: hidden; background: #FFFFFF; }
        .phone-prefix { padding: 11px 12px; font-size: 13px; font-weight: 600; color: #71717A; background: #FAF9F6; border-right: 1px solid #E4E4E7; }
        .phone-inp { border: none; padding: 11px 14px; font-size: 13px; flex: 1; outline: none; }

        .btn-row { display: flex; justify-content: flex-end; gap: 12px; padding-top: 22px; border-top: 1px solid #F4F4F5; margin-top: 8px; }
        .btn-cancel { background: #FFFFFF; border: 1px solid #E4E4E7; color: #18181B; padding: 10px 20px; border-radius: 9px; font-size: 13px; font-weight: 700; text-decoration: none; }
        .btn-save { background: #FA6400; border: none; color: #FFFFFF; padding: 10px 22px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; }
        .btn-save:hover { background: #E05A00; }

        .msg-ok { display: block; background: #ECFDF5; color: #059669; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 700; margin-bottom: 18px; }

        /* Footer */
        .footer { background: #FFFFFF; border-top: 1px solid #E4E4E7; padding: 26px 48px; display: flex; justify-content: space-between; align-items: center; margin-top: 48px; }
        .f-brand { font-size: 18px; font-weight: 800; color: #B45309; margin-bottom: 4px; }
        .f-copy { font-size: 12px; color: #71717A; }
        .f-links a { margin-left: 20px; text-decoration: none; color: #52525B; font-size: 13px; }
    </style>
    <script>
        function previewAvatar(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById('<%= imgAvatarPreview.ClientID %>').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; flex-direction:column; min-height:100vh;">
        <div class="top-bar">
            <a href="UserProfile.aspx" class="back-link">&larr; Back to Previous Page</a>
        </div>

        <main class="main">
            <h1 class="page-title">Backer Profile Settings</h1>
            <p class="page-sub">Manage your personal information and shipping details for smoother campaign fulfillment.</p>

            <div class="card">
                <asp:Label ID="lblMsg" runat="server" CssClass="msg-ok" Visible="false"></asp:Label>

                <!-- Avatar Upload Row -->
                <div class="photo-row">
                    <asp:Image ID="imgAvatarPreview" runat="server" CssClass="avatar-preview" ImageUrl="../Images/1.jpg" />
                    <div>
                        <label for="<%= fuAvatar.ClientID %>" class="btn-photo">Change Photo</label>
                        <asp:FileUpload ID="fuAvatar" runat="server" accept="image/*" onchange="previewAvatar(this)" style="display:none;" />
                        <div class="photo-hint">JPG, GIF or PNG. Max size of 2MB.</div>
                    </div>
                </div>

                <!-- Full Name & Email Address -->
                <div class="two-col">
                    <div>
                        <div class="lbl-row"><label class="f-lbl">Full Name</label></div>
                        <asp:TextBox ID="txtName" runat="server" CssClass="f-inp" placeholder="e.g. Ananya Sharma"></asp:TextBox>
                    </div>
                    <div>
                        <div class="lbl-row"><label class="f-lbl">Email Address</label></div>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="f-inp" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>

                <!-- Mobile Number -->
                <div class="f-group">
                    <div class="lbl-row"><label class="f-lbl">Mobile Number</label></div>
                    <div class="phone-wrap">
                        <span class="phone-prefix">+91</span>
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="phone-inp" placeholder="98765 43210"></asp:TextBox>
                    </div>
                </div>

                <!-- Default Shipping Address -->
                <div class="f-group">
                    <div class="lbl-row">
                        <label class="f-lbl">Default Shipping Address</label>
                        <span class="f-req">Required for physical rewards</span>
                    </div>
                    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="f-inp"
                        placeholder="Enter your full street address, apartment/suite number, landmark, city, and pincode..."></asp:TextBox>
                </div>

                <div class="btn-row">
                    <a href="UserProfile.aspx" class="btn-cancel">Cancel</a>
                    <asp:Button ID="btnSave" runat="server" Text="&#128190; Save Profile" CssClass="btn-save" OnClick="btnSave_Click" />
                </div>
            </div>
        </main>

        <footer class="footer">
            <div>
                <div class="f-brand">CrowdBridge</div>
                <div class="f-copy">&copy; 2026 CrowdBridge India. Empowering communities together.</div>
            </div>
            <div class="f-links">
                <a href="../Home/LearnMore.aspx">Support</a>
                <a href="../Home/LearnMore.aspx">About Us</a>
            </div>
        </footer>
    </form>
</body>
</html>