<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="CrowedBridge.Backers.UserProfile" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CrowdBridge — Profile &amp; Contributions</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; padding: 32px 48px; }
        .container { max-width: 1120px; margin: 0 auto; }
        .back-link { display: inline-block; color: #52525B; text-decoration: none; font-size: 13px; font-weight: 700; margin-bottom: 22px; }

        .top-cards { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 22px; margin-bottom: 28px; }
        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 26px; }
        .profile-card { text-align: center; }
        .avatar { width: 92px; height: 92px; border-radius: 50%; object-fit: cover; border: 3px solid #FA6400; margin-bottom: 12px; background: #FFF7ED; }
        .p-name { font-size: 20px; font-weight: 800; }
        .p-bio { font-size: 12px; color: #71717A; margin: 4px 0 16px; }
        .btn-edit { display: block; width: 100%; padding: 9px; border: 1px solid #E4E4E7; border-radius: 9px; text-decoration: none; color: #18181B; font-size: 13px; font-weight: 700; }
        .btn-edit:hover { background: #FAF9F6; }

        .stat-ico { font-size: 22px; color: #FA6400; margin-bottom: 12px; }
        .stat-lbl { font-size: 13px; color: #71717A; margin-bottom: 8px; }
        .stat-val { font-size: 36px; font-weight: 800; }

        .hist-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 24px; }
        .hist-head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .search-inp { padding: 8px 14px; border: 1px solid #E4E4E7; border-radius: 9px; font-size: 13px; width: 230px; }
        .btn-find { padding: 8px 14px; border: 1px solid #E4E4E7; background: #FAF9F6; border-radius: 9px; font-size: 12px; font-weight: 700; cursor: pointer; }

        table.hist-tbl { width: 100%; border-collapse: collapse; }
        table.hist-tbl th { text-align: left; padding: 12px 14px; font-size: 12px; color: #71717A; border-bottom: 1px solid #E4E4E7; }
        table.hist-tbl td { padding: 14px; border-bottom: 1px solid #F4F4F5; font-size: 13px; vertical-align: middle; }
        .proj-cell { display: flex; align-items: center; gap: 12px; font-weight: 700; }
        .thumb { width: 38px; height: 38px; border-radius: 8px; object-fit: cover; }
        .badge-ok { background: #ECFDF5; color: #059669; padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .receipt-link { color: #B45309; font-weight: 700; text-decoration: none; font-size: 12px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <a href="AuthenticatedHomepage.aspx" class="back-link">&larr; Back to Previous Page</a>

            <div class="top-cards">
                <div class="card profile-card">
                    <asp:Image ID="imgUserAvatar" runat="server" CssClass="avatar" ImageUrl="../Images/1.jpg" />
                    <div class="p-name"><asp:Label ID="lblProfileName" runat="server" Text="Backer"></asp:Label></div>
                    <div class="p-bio"><asp:Label ID="lblProfileBio" runat="server" Text="Philanthropist & Community Supporter"></asp:Label></div>
                    <a href="EditProfile.aspx" class="btn-edit">Edit Profile</a>
                </div>

                <div class="card">
                    <div class="stat-ico">&#128077;</div>
                    <div class="stat-lbl">Total Pledges</div>
                    <div class="stat-val"><asp:Label ID="lblTotalPledges" runat="server" Text="0"></asp:Label></div>
                </div>

                <div class="card">
                    <div class="stat-ico">&#128179;</div>
                    <div class="stat-lbl">Total Contributed</div>
                    <div class="stat-val">&#x20B9;<asp:Label ID="lblTotalContributed" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>

            <div class="hist-card">
                <div class="hist-head">
                    <h2 style="font-size:19px; font-weight:800;">Contribution History</h2>
                    <div>
                        <asp:TextBox ID="txtSearchPledges" runat="server" CssClass="search-inp" placeholder="Search pledges..."></asp:TextBox>
                        <asp:Button ID="btnSearchPledges" runat="server" Text="Search" CssClass="btn-find" OnClick="btnSearchPledges_Click" />
                    </div>
                </div>

                <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="False" CssClass="hist-tbl" GridLines="None">
                    <Columns>
                        <asp:TemplateField HeaderText="Project Name">
                            <ItemTemplate>
                                <div class="proj-cell">
                                    <img src='../<%# Eval("ImageUrl").ToString().TrimStart('/') %>' class="thumb" alt="Project" />
                                    <span><%# Eval("ProjectTitle") %></span>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Date">
                            <ItemTemplate><%# Convert.ToDateTime(Eval("ContributionDate")).ToString("dd/MM/yyyy") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Amount">
                            <ItemTemplate><strong>&#x20B9;<%# Convert.ToDecimal(Eval("Amount")).ToString("N0") %></strong></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate><span class="badge-ok">Success</span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <a href='DownloadReceipt.aspx?id=<%# Eval("ContributionID") %>' class="receipt-link">&#128190; Receipt</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>