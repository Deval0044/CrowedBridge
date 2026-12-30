<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="KYCVerification.aspx.cs" Inherits="CrowedBridge.Admin.KYCVerification" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>KYC Verification — CrowdBridge Admin</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; padding: 28px 48px; }
        .topbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .back { color: #71717A; text-decoration: none; font-size: 13px; font-weight: 700; }
        .brand { font-size: 18px; font-weight: 800; color: #B45309; }
        .header-row { display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 24px; }
        .title { font-size: 28px; font-weight: 800; }
        .search-box { padding: 10px 14px; border: 1px solid #E4E4E7; border-radius: 10px; width: 260px; background: #FFFFFF; }
        .grid { display: grid; grid-template-columns: 320px 1fr; gap: 24px; }
        .list-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; overflow: hidden; }
        .list-head { padding: 16px 18px; border-bottom: 1px solid #F4F4F5; display: flex; justify-content: space-between; font-weight: 700; font-size: 14px; }
        .badge-cnt { background: #FA6400; color: #FFF; padding: 2px 9px; border-radius: 12px; font-size: 11px; }
        .creator-item { display: block; padding: 16px 18px; border-bottom: 1px solid #F4F4F5; text-decoration: none; color: #18181B; border-left: 4px solid transparent; }
        .creator-item.active { background: #FFF7ED; border-left-color: #FA6400; }
        .tag { display: inline-block; border: 1px solid #E4E4E7; padding: 2px 8px; border-radius: 6px; font-size: 11px; margin-top: 8px; margin-right: 4px; background: #FFF; }
        .detail-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 28px; }
        .detail-top { display: flex; justify-content: space-between; align-items: center; padding-bottom: 22px; border-bottom: 1px solid #F4F4F5; margin-bottom: 22px; }
        .btn-rej { background: #FFFFFF; border: 1px solid #FCA5A5; color: #DC2626; padding: 9px 18px; border-radius: 8px; font-weight: 700; cursor: pointer; margin-right: 8px; }
        .btn-app { background: #FA6400; border: none; color: #FFFFFF; padding: 9px 20px; border-radius: 8px; font-weight: 700; cursor: pointer; }
        .doc-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .sub-box { border: 1px solid #E4E4E7; border-radius: 12px; padding: 16px; margin-bottom: 16px; }
        .fin-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #F4F4F5; font-size: 13px; }
        .addr-ok { background: #ECFDF5; color: #059669; padding: 8px 12px; border-radius: 8px; font-size: 12px; font-weight: 700; margin-top: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="topbar">
            <a href="AdminDashbord.aspx" class="back">&larr; Back to Admin Dashboard</a>
            <div class="brand">CrowdBridge</div>
        </div>

        <div class="header-row">
            <div>
                <h1 class="title">KYC Verification</h1>
                <p style="font-size:13px; color:#71717A; margin-top:4px;">Review and approve creator identification documents.</p>
            </div>
            <asp:TextBox ID="txtSearchCreator" runat="server" CssClass="search-box" placeholder="Search creators..." AutoPostBack="true" OnTextChanged="txtSearchCreator_TextChanged"></asp:TextBox>
        </div>

        <div class="grid">
            <div class="list-card">
                <div class="list-head">
                    <span>Pending Verification</span>
                    <span class="badge-cnt"><asp:Label ID="lblPendingBadge" runat="server" Text="0"></asp:Label></span>
                </div>
                <asp:Repeater ID="rptCreators" runat="server" OnItemCommand="rptCreators_ItemCommand">
                    <ItemTemplate>
                        <asp:LinkButton runat="server" CommandName="SelectUser" CommandArgument='<%# Eval("UserID") %>' CssClass='<%# Convert.ToInt32(Eval("UserID")) == SelectedUserId ? "creator-item active" : "creator-item" %>'>
                            <div style="display:flex; justify-content:space-between;">
                                <strong><%# Eval("FullName") %></strong>
                                <span style="font-size:11px; color:#FA6400; font-weight:700;">&#9202; Urgent</span>
                            </div>
                            <div style="font-size:12px; color:#71717A; margin-top:3px;"><%# Eval("Email") %></div>
                            <div><span class="tag">ID Doc</span><span class="tag">PAN</span></div>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="detail-card">
                <asp:Label ID="lblKycMsg" runat="server" ForeColor="#059669" Font-Bold="true" Font-Size="13px"></asp:Label>
                <div class="detail-top">
                    <div>
                        <h2 style="font-size:22px; font-weight:800;"><asp:Label ID="lblCreatorName" runat="server" Text="No Applicant Selected"></asp:Label></h2>
                        <div style="font-size:13px; color:#71717A; margin-top:4px;">
                            &#9993; <asp:Label ID="lblCreatorEmail" runat="server"></asp:Label> &nbsp;&bull;&nbsp;
                            &#128222; <asp:Label ID="lblCreatorPhone" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div>
                        <asp:Button ID="btnRejectKyc" runat="server" Text="&#10005; Reject" CssClass="btn-rej" OnClick="btnRejectKyc_Click" />
                        <asp:Button ID="btnApproveKyc" runat="server" Text="&#10003; Approve" CssClass="btn-app" OnClick="btnApproveKyc_Click" />
                    </div>
                </div>

                <div class="doc-grid">
                    <div>
                        <div style="font-size:11px; font-weight:800; color:#71717A; margin-bottom:10px;">IDENTITY DOCUMENTS</div>
                        <div class="sub-box">
                            <strong style="font-size:13px;">National ID Card (Front &amp; Back)</strong>
                            <img src="../Images/1.jpg" style="width:100%; height:110px; object-fit:cover; border-radius:8px; margin:10px 0;" />
                            <div style="display:flex; justify-content:space-between; font-size:12px;"><span>ID No:</span><strong><asp:Label ID="lblAadhaar" runat="server" Text="[ID Redacted]"></asp:Label></strong></div>
                        </div>
                        <div class="sub-box">
                            <strong style="font-size:13px;">PAN Card</strong>
                            <div style="display:flex; justify-content:space-between; font-size:12px; margin-top:10px;"><span>PAN No:</span><strong><asp:Label ID="lblPan" runat="server"></asp:Label></strong></div>
                        </div>
                    </div>

                    <div>
                        <div style="font-size:11px; font-weight:800; color:#71717A; margin-bottom:10px;">FINANCIAL DETAILS</div>
                        <div class="sub-box">
                            <div class="fin-row"><span>Bank Name</span><strong><asp:Label ID="lblBankName" runat="server"></asp:Label></strong></div>
                            <div class="fin-row"><span>Account No</span><strong><asp:Label ID="lblAccountNo" runat="server"></asp:Label></strong></div>
                            <div class="fin-row" style="border:none;"><span>IFSC Code</span><strong><asp:Label ID="lblIfsc" runat="server"></asp:Label> &#10003;</strong></div>
                        </div>
                        <div style="font-size:11px; font-weight:800; color:#71717A; margin-bottom:10px;">EXTRACTED ADDRESS</div>
                        <div class="sub-box">
                            <div style="font-size:13px; line-height:1.5;"><asp:Label ID="lblAddress" runat="server"></asp:Label></div>
                            <div class="addr-ok">&#10003; Address matches ID records</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>