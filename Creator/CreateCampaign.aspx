<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateCampaign.aspx.cs" Inherits="CrowedBridge.Creator.CreateCampaign" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Create New Campaign — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; }
        .top-bar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 15px 48px; }
        .back-link { color: #18181B; text-decoration: none; font-size: 13px; font-weight: 700; }

        .main { max-width: 780px; margin: 36px auto; padding: 0 20px; }
        .page-title { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .page-sub { font-size: 14px; color: #71717A; margin-bottom: 24px; }

        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 32px; }
        .f-group { margin-bottom: 18px; }
        .two-col { display: grid; grid-template-columns: 1.4fr 1fr; gap: 18px; margin-bottom: 18px; }
        .f-lbl { display: block; font-size: 13px; font-weight: 700; margin-bottom: 6px; }
        .req { color: #FA6400; }
        .f-inp { width: 100%; padding: 11px 14px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 14px; background: #FFFFFF; }
        .hint { font-size: 11px; color: #71717A; margin-top: 4px; }

        .upload-box { border: 2px dashed #E4E4E7; border-radius: 12px; padding: 28px; text-align: center; background: #FAF9F6; }
        .upload-link { color: #FA6400; font-weight: 700; cursor: pointer; }

        .btn-row { display: flex; justify-content: flex-end; gap: 12px; padding-top: 20px; border-top: 1px solid #F4F4F5; margin-top: 12px; }
        .btn-draft { background: #FFFFFF; border: 1px solid #E4E4E7; color: #18181B; padding: 11px 20px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; }
        .btn-submit { background: #FA6400; border: none; color: #FFFFFF; padding: 11px 24px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-bar">
            <a href="Dashboard.aspx" class="back-link">&larr; Back to Creator Dashboard</a>
        </div>

        <main class="main">
            <h1 class="page-title"><asp:Label ID="lblHeading" runat="server" Text="Create New Campaign"></asp:Label></h1>
            <p class="page-sub">Fill in the details below to launch your project and start gathering support.</p>

            <div class="card">
                <div class="f-group">
                    <label class="f-lbl">Campaign Title <span class="req">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="f-inp" placeholder="Give your project a clear, memorable title"></asp:TextBox>
                </div>

                <div class="two-col">
                    <div>
                        <label class="f-lbl">Category <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="f-inp"></asp:DropDownList>
                    </div>
                    <div>
                        <label class="f-lbl">Duration (Days) <span class="req">*</span></label>
                        <asp:TextBox ID="txtDuration" runat="server" CssClass="f-inp" placeholder="e.g., 30"></asp:TextBox>
                        <div class="hint">Recommended: 30-45 days</div>
                    </div>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Goal Amount (&#x20B9;) <span class="req">*</span></label>
                    <asp:TextBox ID="txtGoal" runat="server" CssClass="f-inp" placeholder="100000"></asp:TextBox>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Banner <span class="req">*</span></label>
                    <div class="upload-box">
                        <label for="<%= fuBanner.ClientID %>" class="upload-link">&#9729; Upload a file</label> or choose image
                        <asp:FileUpload ID="fuBanner" runat="server" accept="image/*" style="display:block; margin:10px auto 0;" />
                        <div class="hint">PNG, JPG, GIF up to 10MB (16:9 ratio recommended)</div>
                    </div>
                </div>

                <div class="f-group">
                    <label class="f-lbl">Campaign Pitch <span class="req">*</span></label>
                    <asp:TextBox ID="txtPitch" runat="server" TextMode="MultiLine" Rows="5" CssClass="f-inp"
                        placeholder="Tell your story. Explain why you are raising funds, how the money will be used, and the impact it will create..."></asp:TextBox>
                </div>

                <div class="btn-row">
                    <asp:Button ID="btnDraft" runat="server" Text="Save Draft" CssClass="btn-draft" OnClick="btnDraft_Click" />
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Campaign for Review" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                </div>
            </div>
        </main>
    </form>
</body>
</html>