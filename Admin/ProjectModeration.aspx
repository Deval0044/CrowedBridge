<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProjectModeration.aspx.cs" Inherits="CrowedBridge.Admin.ProjectModeration" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Project Moderation — CrowdBridge Admin</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; min-height: 100vh; }

        .sidebar { width: 245px; background: #FFFFFF; border-right: 1px solid #E4E4E7; padding: 28px 18px; display: flex; flex-direction: column; justify-content: space-between; position: fixed; top: 0; bottom: 0; left: 0; }
        .brand-title { font-size: 21px; font-weight: 800; color: #B45309; padding: 0 10px; }
        .brand-sub { font-size: 12px; color: #71717A; padding: 3px 10px 26px; }
        .nav-item { display: flex; align-items: center; gap: 10px; padding: 11px 14px; border-radius: 10px; text-decoration: none; color: #3F3F46; font-size: 14px; font-weight: 600; margin-bottom: 6px; }
        .nav-item:hover { background: #F4F4F5; }
        .nav-item.active { background: #FA6400; color: #FFFFFF; }
        .signout-btn { display: flex; align-items: center; gap: 10px; padding: 10px 14px; color: #3F3F46; text-decoration: none; font-size: 14px; font-weight: 600; }

        .main { margin-left: 245px; flex: 1; padding: 28px 44px; }
        .back-link { display: inline-block; color: #3F3F46; text-decoration: none; font-size: 13px; font-weight: 600; margin-bottom: 18px; }
        .page-title { font-size: 30px; font-weight: 800; }
        .page-sub { font-size: 13px; color: #71717A; margin: 4px 0 22px; }

        .tab-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #E4E4E7; margin-bottom: 20px; }
        .tabs { display: flex; gap: 32px; }
        .tab-btn { background: none; border: none; border-bottom: 3px solid transparent; padding: 10px 4px; font-size: 14px; font-weight: 700; color: #71717A; cursor: pointer; }
        .tab-btn.active { color: #FA6400; border-bottom-color: #FA6400; }
        .btn-orange { background: #FA6400; color: #FFFFFF; border: none; padding: 10px 18px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; margin-bottom: 8px; }

        .add-box { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 20px; margin-bottom: 20px; }
        .add-grid { display: grid; grid-template-columns: 1.5fr 1fr 1fr 1fr auto; gap: 12px; align-items: end; }
        .inp { width: 100%; padding: 9px 12px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 13px; }

        .table-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; overflow: hidden; }
        table.mod-table { width: 100%; border-collapse: collapse; }
        table.mod-table th { background: #FAF9F6; text-align: left; padding: 14px 18px; font-size: 11px; font-weight: 700; color: #71717A; text-transform: uppercase; border-bottom: 1px solid #E4E4E7; }
        table.mod-table td { padding: 16px 18px; border-bottom: 1px solid #F4F4F5; font-size: 13px; vertical-align: middle; }
        .proj-cell { display: flex; align-items: center; gap: 12px; }
        .proj-ico { width: 38px; height: 38px; border-radius: 10px; background: #FFF7ED; color: #FA6400; display: flex; align-items: center; justify-content: center; font-weight: 800; }
        .btn-approve { background: #10B981; color: #FFFFFF; border: none; padding: 7px 14px; border-radius: 7px; font-size: 12px; font-weight: 700; cursor: pointer; margin-right: 6px; }
        .btn-reject { background: #B91C1C; color: #FFFFFF; border: none; padding: 7px 14px; border-radius: 7px; font-size: 12px; font-weight: 700; cursor: pointer; }
        .pager-bar { padding: 14px 20px; display: flex; justify-content: space-between; align-items: center; font-size: 13px; color: #71717A; }
        .pg-btn { background: #FFFFFF; border: 1px solid #E4E4E7; padding: 6px 12px; border-radius: 7px; font-size: 12px; font-weight: 700; cursor: pointer; margin-left: 6px; }
    </style>
    <script>
function toggleNewProj() {
    var p = document.getElementById('pnlNewProject');
    p.style.display = (p.style.display === 'none') ? 'block' : 'none';
        }
    </script>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; width:100%;">
        <aside class="sidebar">
            <div>
                <div class="brand-title">Admin Console</div>
                <div class="brand-sub">Platform Oversight</div>
                <a href="AdminDashbord.aspx" class="nav-item">&#9638; Dashboard</a>
                <a href="UserDirectory.aspx" class="nav-item">&#128101; User Directory</a>
                <a href="ProjectModeration.aspx" class="nav-item active">&#9745; Project Moderation</a>
                <a href="KYCVerification.aspx" class="nav-item">&#128737; KYC Verification</a>
                <a href="Reports.aspx" class="nav-item">&#128202; Reports</a>
            </div>
            <a href="../Default.aspx" class="signout-btn">&#8594; Sign Out</a>
        </aside>

        <main class="main">
            <a href="AdminDashbord.aspx" class="back-link">&larr; Back to Admin Dashboard</a>
            <h1 class="page-title">Project Moderation</h1>
            <p class="page-sub">Review and manage community funding initiatives.</p>

            <div class="tab-header">
                <div class="tabs">
                    <asp:Button ID="btnTabPending" runat="server" Text="Pending" CssClass="tab-btn active" OnClick="Tab_Click" CommandArgument="Pending" />
                    <asp:Button ID="btnTabLive" runat="server" Text="Live" CssClass="tab-btn" OnClick="Tab_Click" CommandArgument="Approved" />
                    <asp:Button ID="btnTabRejected" runat="server" Text="Rejected" CssClass="tab-btn" OnClick="Tab_Click" CommandArgument="Rejected" />
                </div>
                <button type="button" class="btn-orange" onclick="toggleNewProj()">+ Add New Project</button>
            </div>

            <!-- Add New Project Form (Assigns selected Creator properly) -->
            <div id="pnlNewProject" class="add-box" style="display:none;">
                <div style="font-size:14px; font-weight:800; margin-bottom:12px;">Add New Campaign</div>
                <div class="add-grid">
                    <div><label style="font-size:11px; font-weight:700;">Project Title</label><asp:TextBox ID="txtTitle" runat="server" CssClass="inp" placeholder="e.g. Rural Education Fund"></asp:TextBox></div>
                    <div>
                        <label style="font-size:11px; font-weight:700;">Creator</label>
                        <asp:DropDownList ID="ddlCreator" runat="server" CssClass="inp"></asp:DropDownList>
                    </div>
                    <div><label style="font-size:11px; font-weight:700;">Location</label><asp:TextBox ID="txtLocation" runat="server" CssClass="inp" placeholder="Ahmedabad"></asp:TextBox></div>
                    <div><label style="font-size:11px; font-weight:700;">Goal (&#x20B9;)</label><asp:TextBox ID="txtGoal" runat="server" CssClass="inp" placeholder="500000"></asp:TextBox></div>
                    <asp:Button ID="btnSaveProject" runat="server" Text="Create" CssClass="btn-orange" style="margin:0;" OnClick="btnSaveProject_Click" />
                </div>
            </div>

            <div class="table-card">
                <asp:GridView ID="gvModeration" runat="server" AutoGenerateColumns="False" DataKeyNames="ProjectID"
                    CssClass="mod-table" GridLines="None" AllowPaging="True" PageSize="8"
                    OnRowCommand="gvModeration_RowCommand">
                    <PagerSettings Visible="False" />
                    <Columns>
                        <asp:TemplateField HeaderText="PROJECT TITLE">
                            <ItemTemplate>
                                <div class="proj-cell">
                                    <div class="proj-ico">&#127891;</div>
                                    <div>
                                        <strong><%# Eval("Title") %></strong>
                                        <div style="font-size:12px; color:#71717A;"><%# Eval("CategoryName") %> &bull; <%# Eval("Location") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="CreatorName" HeaderText="CREATOR" />
                        <asp:TemplateField HeaderText="GOAL (₹)">
                            <ItemTemplate><strong>&#x20B9;<%# Convert.ToDecimal(Eval("TargetAmount")).ToString("N0") %></strong></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="RAISED (₹)">
                            <ItemTemplate>&#x20B9;<%# Convert.ToDecimal(Eval("RaisedAmount")).ToString("N0") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="SUBMISSION DATE">
                            <ItemTemplate><%# Eval("CreatedAt") != DBNull.Value ? Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") : "Oct 24, 2026" %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ACTIONS">
                            <ItemTemplate>
                                <asp:Button runat="server" Text="Approve" CommandName="ApproveProj" CommandArgument='<%# Eval("ProjectID") %>' CssClass="btn-approve" />
                                <asp:Button runat="server" Text="Reject" CommandName="RejectProj" CommandArgument='<%# Eval("ProjectID") %>' CssClass="btn-reject" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <div class="pager-bar">
                    <div><asp:Label ID="lblModCount" runat="server"></asp:Label></div>
                    <div>
                        <asp:Button ID="btnPrev" runat="server" Text="&lsaquo; Prev" CssClass="pg-btn" OnClick="btnPrev_Click" />
                        <asp:Button ID="btnNext" runat="server" Text="Next &rsaquo;" CssClass="pg-btn" OnClick="btnNext_Click" />
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>