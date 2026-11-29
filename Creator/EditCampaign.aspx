<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditCampaign.aspx.cs" Inherits="CrowedBridge.Creator.EditCampaign" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Campaign — CrowdBridge Creator Hub</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; }
        .top-bar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 15px 48px; display: flex; justify-content: space-between; align-items: center; }
        .back-link { color: #18181B; text-decoration: none; font-size: 13px; font-weight: 700; }
        .status-badge { background: #FFF7ED; color: #C2410C; border: 1px solid #FED7AA; padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 700; }

        .main { max-width: 780px; margin: 36px auto; padding: 0 20px; }
        .page-title { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .page-sub { font-size: 14px; color: #71717A; margin-bottom: 24px; }

        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 32px; }
        .f-group { margin-bottom: 18px; }
        .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; margin-bottom: 18px; }
        .f-lbl { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; }
        .req { color: #FA6400; }
        .f-inp { width: 100%; padding: 11px 14px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 14px; background: #FFFFFF; }
        .f-inp:focus { outline: none; border-color: #FA6400; }

        .banner-wrap { border: 1px solid #E4E4E7; border-radius: 12px; padding: 16px; background: #FAF9F6; display: flex; gap: 18px; align-items: center; }
        .banner-img { width: 180px; height: 110px; border-radius: 10px; object-fit: cover; background: #E4E4E7; flex-shrink: 0; }
        .btn-pick { display: inline-block; background: #FFFFFF; border: 1px solid #D4D4D8; padding: 8px 14px; border-radius: 8px; font-size: 12px; font-weight: 700; cursor: pointer; }
        .hint { font-size: 11px; color: #71717A; margin-top: 6px; }

        .btn-row { display: flex; justify-content: space-between; align-items: center; padding-top: 22px; border-top: 1px solid #F4F4F5; margin-top: 12px; }
        .right-btns { display: flex; gap: 12px; }
        .btn-cancel { background: #FFFFFF; border: 1px solid #E4E4E7; color: #18181B; padding: 11px 20px; border-radius: 9px; font-size: 13px; font-weight: 700; text-decoration: none; }
        .btn-save { background: #FA6400; border: none; color: #FFFFFF; padding: 11px 24px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; }
        .btn-save:hover { background: #E05A00; }
        .msg-ok { display: block; background: #ECFDF5; color: #059669; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 700; margin-bottom: 18px; }
    </style>
    <script>
function previewBanner(input) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
                    document.getElementById('<%= imgCurrentBanner.ClientID %>').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-bar">
            <a href="Dashboard.aspx" class="back-link">&larr; Back to Creator Dashboard</a>
            <span class="status-badge">Status: <asp:Label ID="lblCurrentStatus" runat="server" Text="Approved"></asp:Label></span>
        </div>

        <main class="main">
            <h1 class="page-title">Edit Campaign</h1>
            <p class="page-sub">Update your campaign details, funding goal, or banner image.</p>

            <div class="card">
                <asp:Label ID="lblMsg" runat="server" CssClass="msg-ok" Visible="false"></asp:Label>

                <div class="f-group">
                    <label class="f-lbl">Campaign Title <span class="req">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="f-inp"></asp:TextBox>
                </div>

                <div class="two-col">
                    <div>
                        <label class="f-lbl">Category <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="f-inp"></asp:DropDownList>
                    </div>
                    <div>
                        <label class="f-lbl">Location / City <span class="req">*</span></label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="f-inp" placeholder="e.g., Ahmedabad"></asp:TextBox>
                    </div>
                </div>

                <div class="two-col">
                    <div>
                        <label class="f-lbl">Goal Amount (&#x20B9;) <span class="req">*</span></label>
                        <asp:TextBox ID="txtGoal" runat="server" CssClass="f-inp"></asp:TextBox>
                    </div>
                    <div>
                        <label class="f-lbl">Campaign Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="f-inp">
                            <asp:ListItem Text="Pending Review" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Approved / Live" Value="Approved"></asp:ListItem>
                            <asp:ListItem Text="Draft" Value="Draft"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Banner</label>
                    <div class="banner-wrap">
                        <asp:Image ID="imgCurrentBanner" runat="server" CssClass="banner-img" ImageUrl="../Images/1.jpg" />
                        <div>
                            <label for="<%= fuBanner.ClientID %>" class="btn-pick">&#128247; Change Banner Image</label>
                            <asp:FileUpload ID="fuBanner" runat="server" accept="image/*" onchange="previewBanner(this)" style="display:none;" />
                            <div class="hint">PNG, JPG, or WebP up to 10MB (16:9 ratio recommended)</div>
                        </div>
                    </div>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Pitch &amp; Story <span class="req">*</span></label>
                    <asp:TextBox ID="txtPitch" runat="server" TextMode="MultiLine" Rows="5" CssClass="f-inp"></asp:TextBox>
                </div>

                <div class="btn-row">
                    <a href="Dashboard.aspx" class="btn-cancel">Cancel</a>
                    <div class="right-btns">
                        <asp:Button ID="btnUpdate" runat="server" Text="Save Campaign Changes" CssClass="btn-save" OnClick="btnUpdate_Click" />
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>