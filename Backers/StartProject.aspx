<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartProject.aspx.cs" Inherits="CrowedBridge.Backers.StartProject" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Start a New Campaign — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; flex-direction: column; min-height: 100vh; }

        .top-bar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 15px 48px; display: flex; justify-content: space-between; align-items: center; }
        .brand { font-size: 20px; font-weight: 800; color: #FA6400; text-decoration: none; }
        .back-link { color: #3F3F46; text-decoration: none; font-size: 13px; font-weight: 700; }

        .main { flex: 1; max-width: 820px; width: 100%; margin: 36px auto; padding: 0 20px; }
        .hero-head { margin-bottom: 24px; }
        .pill-badge { display: inline-block; background: #FFF7ED; color: #C2410C; font-size: 12px; font-weight: 700; padding: 4px 12px; border-radius: 20px; margin-bottom: 8px; }
        .page-title { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .page-sub { font-size: 14px; color: #71717A; }

        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 32px; }
        .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; margin-bottom: 18px; }
        .f-group { margin-bottom: 18px; }
        .f-lbl { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; }
        .f-inp { width: 100%; padding: 11px 14px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 14px; background: #FFFFFF; }
        .f-inp:focus { outline: none; border-color: #FA6400; }

        .banner-drop { border: 2px dashed #D4D4D8; border-radius: 12px; padding: 20px; text-align: center; background: #FAF9F6; }
        .banner-prev { width: 100%; max-height: 210px; object-fit: cover; border-radius: 10px; margin-bottom: 12px; }
        .btn-pick { display: inline-block; background: #FFFFFF; border: 1px solid #D4D4D8; padding: 8px 16px; border-radius: 8px; font-size: 13px; font-weight: 700; cursor: pointer; }

        .btn-row { display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px; padding-top: 20px; border-top: 1px solid #F4F4F5; }
        .btn-cancel { background: #FFFFFF; border: 1px solid #E4E4E7; color: #18181B; padding: 11px 20px; border-radius: 9px; font-size: 13px; font-weight: 700; text-decoration: none; }
        .btn-launch { background: #FA6400; border: none; color: #FFFFFF; padding: 11px 24px; border-radius: 9px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .btn-launch:hover { background: #E05A00; }

        .alert-success { background: #ECFDF5; border: 1px solid #A7F3D0; color: #065F46; padding: 16px 20px; border-radius: 12px; margin-bottom: 20px; font-size: 14px; }
    </style>
    <script>
function previewBanner(input) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
                    document.getElementById('<%= imgBannerPreview.ClientID %>').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-bar">
            <a href="AuthenticatedHomepage.aspx" class="brand">CrowdBridge</a>
            <a href="AuthenticatedHomepage.aspx" class="back-link">&larr; Back to Explore</a>
        </div>

        <main class="main">
            <div class="hero-head">
                <span class="pill-badge">Creator Launchpad</span>
                <h1 class="page-title">Start a Grassroots Campaign</h1>
                <p class="page-sub">Launching as <strong><asp:Label ID="lblCreatorDisplay" runat="server" Text="Community Creator"></asp:Label></strong> &bull; Verified KYC Eligible</p>
            </div>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert-success">
                <strong>Campaign Submitted Successfully!</strong> Your project is now live in the Admin Moderation queue and linked to your profile.
                <div style="margin-top:10px;">
                    <a href="AuthenticatedHomepage.aspx" style="color:#059669; font-weight:800;">&larr; Return to Backer Home</a>
                </div>
            </asp:Panel>

            <div class="card">
                <div class="f-group">
                    <label class="f-lbl">Campaign Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="f-inp" placeholder="e.g. Solar Micro-Irrigation Network for Kutch Farmers"></asp:TextBox>
                </div>

                <div class="two-col">
                    <div>
                        <label class="f-lbl">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="f-inp"></asp:DropDownList>
                    </div>
                    <div>
                        <label class="f-lbl">City / District Location</label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="f-inp" placeholder="e.g. Ahmedabad"></asp:TextBox>
                    </div>
                </div>

                <div class="two-col">
                    <div>
                        <label class="f-lbl">Funding Goal (&#x20B9; INR)</label>
                        <asp:TextBox ID="txtGoal" runat="server" CssClass="f-inp" placeholder="250000"></asp:TextBox>
                    </div>
                    <div>
                        <label class="f-lbl">Campaign Duration</label>
                        <asp:DropDownList ID="ddlDuration" runat="server" CssClass="f-inp">
                            <asp:ListItem Text="30 Days" Value="30"></asp:ListItem>
                            <asp:ListItem Text="45 Days" Value="45"></asp:ListItem>
                            <asp:ListItem Text="60 Days" Value="60"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Story &amp; Community Impact</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="f-inp"
                        placeholder="Describe the problem you are solving, how funds will be utilized, and the direct community impact..."></asp:TextBox>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Cover Image</label>
                    <div class="banner-drop">
                        <asp:Image ID="imgBannerPreview" runat="server" CssClass="banner-prev" ImageUrl="../Images/1.jpg" />
                        <div>
                            <label for="<%= fuCover.ClientID %>" class="btn-pick">&#128247; Upload Campaign Photo</label>
                            <asp:FileUpload ID="fuCover" runat="server" accept="image/*" onchange="previewBanner(this)" style="display:none;" />
                        </div>
                    </div>
                </div>

                <div class="btn-row">
                    <a href="AuthenticatedHomepage.aspx" class="btn-cancel">Cancel</a>
                    <asp:Button ID="btnSubmitProject" runat="server" Text="Submit Campaign for Review &rarr;" CssClass="btn-launch" OnClick="btnSubmitProject_Click" />
                </div>
            </div>
        </main>
    </form>
</body>
</html>