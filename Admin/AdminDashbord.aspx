<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashbord.aspx.cs" Inherits="CrowedBridge.Admin.AdminDashbord" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Console — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; min-height: 100vh; }

        /* Left Sidebar */
        .sidebar { width: 245px; background: #FFFFFF; border-right: 1px solid #E4E4E7; padding: 28px 18px; display: flex; flex-direction: column; justify-content: space-between; position: fixed; top: 0; bottom: 0; left: 0; }
        .brand-title { font-size: 21px; font-weight: 800; color: #B45309; padding: 0 10px; }
        .brand-sub { font-size: 12px; color: #71717A; padding: 3px 10px 26px; }
        .nav-item { display: flex; align-items: center; gap: 10px; padding: 11px 14px; border-radius: 10px; text-decoration: none; color: #3F3F46; font-size: 14px; font-weight: 600; margin-bottom: 6px; }
        .nav-item:hover { background: #F4F4F5; }
        .nav-item.active { background: #FA6400; color: #FFFFFF; }
        .signout-btn { display: flex; align-items: center; gap: 10px; padding: 10px 14px; color: #3F3F46; text-decoration: none; font-size: 14px; font-weight: 600; border-radius: 8px; }
        .signout-btn:hover { background: #FEF2F2; color: #DC2626; }

        /* Main Area */
        .main { margin-left: 245px; flex: 1; padding: 28px 44px; }
        .back-link { display: inline-block; color: #3F3F46; text-decoration: none; font-size: 13px; font-weight: 600; margin-bottom: 18px; }
        .page-title { font-size: 30px; font-weight: 800; margin-bottom: 24px; }

        /* 3 KPI Cards */
        .kpi-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 22px; margin-bottom: 28px; }
        .kpi-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 24px 26px; }
        .kpi-lbl { font-size: 13px; color: #52525B; font-weight: 600; margin-bottom: 10px; }
        .kpi-val { font-size: 36px; font-weight: 800; color: #18181B; margin-bottom: 10px; }
        .kpi-val.orange { color: #C2410C; }
        .kpi-sub-green { font-size: 12px; color: #059669; font-weight: 600; }
        .kpi-sub-muted { font-size: 12px; color: #52525B; font-weight: 500; }

        /* Bottom 2-Column Layout */
        .content-grid { display: grid; grid-template-columns: 1.65fr 1fr; gap: 26px; align-items: start; }
        .card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 24px; }
        .card-head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px; }
        .card-title { font-size: 19px; font-weight: 800; }
        .view-all { color: #B45309; font-size: 13px; font-weight: 700; text-decoration: none; background: none; border: none; cursor: pointer; }

        /* Activity Rows */
        .act-row { display: flex; align-items: center; gap: 14px; padding: 15px 4px; border-top: 1px solid #F4F4F5; }
        .act-icon { width: 38px; height: 38px; border-radius: 10px; background: #FFF7ED; color: #FA6400; display: flex; align-items: center; justify-content: center; font-size: 16px; flex-shrink: 0; }
        .act-text { font-size: 14px; font-weight: 700; color: #18181B; }
        .act-time { font-size: 12px; color: #71717A; margin-top: 2px; }

        /* Quick Actions 2x2 Grid */
        .qa-heading { font-size: 19px; font-weight: 800; margin-bottom: 14px; }
        .qa-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 18px; }
        .qa-tile { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 22px 14px; text-align: center; cursor: pointer; text-decoration: none; color: #18181B; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 8px; font-size: 13px; font-weight: 700; }
        .qa-tile:hover { border-color: #FA6400; background: #FFF7ED; }
        .qa-ico { font-size: 20px; }

        /* Add Admin Form Card */
        .admin-form-box { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 20px; margin-bottom: 18px; }
        .f-group { margin-bottom: 12px; }
        .f-lbl { display: block; font-size: 12px; font-weight: 700; margin-bottom: 4px; }
        .f-inp { width: 100%; padding: 9px 12px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 13px; }
        .btn-orange { width: 100%; padding: 11px; border: none; border-radius: 8px; background: #FA6400; color: #FFFFFF; font-weight: 700; font-size: 13px; cursor: pointer; }

        /* System Status Card */
        .status-box { background: #EFECE6; border-radius: 14px; padding: 18px 20px; }
        .status-row { display: flex; align-items: center; gap: 10px; font-size: 14px; font-weight: 700; color: #18181B; }
        .dot-green { width: 9px; height: 9px; border-radius: 50%; background: #10B981; display: inline-block; }
        .status-sub { font-size: 12px; color: #71717A; margin-top: 6px; padding-left: 19px; }
    </style>
    <script>
function toggleAddAdmin() {
    var box = document.getElementById('pnlAdminForm');
    box.style.display = (box.style.display === 'none') ? 'block' : 'none';
        }
    </script>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; width:100%;">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div>
                <div class="brand-title">Admin Console</div>
                <div class="brand-sub">Platform Oversight</div>

                <a href="AdminDashbord.aspx" class="nav-item active">&#9638; Dashboard</a>
                <a href="UserDirectory.aspx" class="nav-item">&#128101; User Directory</a>
                <a href="ProjectModeration.aspx" class="nav-item">&#9745; Project Moderation</a>
                <a href="KYCVerification.aspx" class="nav-item">&#128737; KYC Verification</a>
                <a href="Reports.aspx" class="nav-item">&#128202; Reports</a>
            </div>

            <a href="../Default.aspx" class="signout-btn">&#8594; Sign Out</a>
        </aside>

        <!-- Main Content -->
        <main class="main">
            <a href="../Default.aspx" class="back-link">&larr; Back to Main Platform</a>
            <h1 class="page-title">Platform Overview</h1>

            <!-- 3 KPI Cards -->
            <div class="kpi-grid">
                <div class="kpi-card">
                    <div class="kpi-lbl">Total Volume</div>
                    <div class="kpi-val orange">&#x20B9;<asp:Label ID="lblTotalVolume" runat="server" Text="0"></asp:Label></div>
                    <div class="kpi-sub-green">&#8599; +12% this month</div>
                </div>

                <div class="kpi-card">
                    <div class="kpi-lbl">Live Projects</div>
                    <div class="kpi-val"><asp:Label ID="lblTotalProjects" runat="server" Text="0"></asp:Label></div>
                    <div class="kpi-sub-muted">&#128226; <asp:Label ID="lblPendingCount" runat="server" Text="0"></asp:Label> pending review</div>
                </div>

                <div class="kpi-card">
                    <div class="kpi-lbl">Total Users</div>
                    <div class="kpi-val"><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></div>
                    <div class="kpi-sub-green">&#128100; +84 new this week</div>
                </div>
            </div>

            <!-- Bottom Section: Recent Activity + Quick Actions -->
            <div class="content-grid">
                <div class="card">
                    <div class="card-head">
                        <div class="card-title">Recent Activity</div>
                        <asp:Button ID="btnViewAll" runat="server" Text="View All" CssClass="view-all" OnClick="btnViewAll_Click" />
                    </div>

                    <asp:Repeater ID="rptActivity" runat="server">
                        <ItemTemplate>
                            <div class="act-row">
                                <div class="act-icon">&#128276;</div>
                                <div>
                                    <div class="act-text"><%# Eval("Action") %></div>
                                    <div class="act-time"><%# Eval("ActorName") %> &bull; <%# Convert.ToDateTime(Eval("LogDate")).ToString("dd MMM, hh:mm tt") %></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div>
                    <div class="qa-heading">Quick Actions</div>
                    <div class="qa-grid">
                        <button type="button" class="qa-tile" onclick="toggleAddAdmin()">
                            <span class="qa-ico">&#128737;</span>
                            <span>Add Admin</span>
                        </button>
                        <asp:LinkButton ID="btnExportQuick" runat="server" CssClass="qa-tile" OnClick="btnExportQuick_Click">
                            <span class="qa-ico">&#128196;</span>
                            <span>Export Data</span>
                        </asp:LinkButton>
                        <a href="KYCVerification.aspx" class="qa-tile">
                            <span class="qa-ico">&#9881;</span>
                            <span>Platform Settings</span>
                        </a>
                        <a href="ProjectModeration.aspx" class="qa-tile">
                            <span class="qa-ico">&#127911;</span>
                            <span>Support Inbox</span>
                        </a>
                    </div>

                    <!-- Collapsible Invite Admin Form (Opens when clicking Add Admin) -->
                    <div id="pnlAdminForm" class="admin-form-box" style="display:none;">
                        <div style="font-size:15px; font-weight:800; margin-bottom:12px;">Invite Admin Member</div>
                        <asp:Label ID="lblAdminMsg" runat="server" ForeColor="#059669" Font-Bold="true" Font-Size="12px"></asp:Label>
                        <div class="f-group">
                            <label class="f-lbl">Full Name</label>
                            <asp:TextBox ID="txtAdminName" runat="server" CssClass="f-inp" placeholder="e.g. Priya Shah"></asp:TextBox>
                        </div>
                        <div class="f-group">
                            <label class="f-lbl">Email Address</label>
                            <asp:TextBox ID="txtAdminEmail" runat="server" CssClass="f-inp" placeholder="priya@crowdbridge.in"></asp:TextBox>
                        </div>
                        <div class="f-group">
                            <label class="f-lbl">Admin Role</label>
                            <asp:DropDownList ID="ddlAdminRole" runat="server" CssClass="f-inp">
                                <asp:ListItem Text="Super Admin" Value="Super Admin"></asp:ListItem>
                                <asp:ListItem Text="Compliance Officer" Value="Compliance Officer"></asp:ListItem>
                                <asp:ListItem Text="Campaign Moderator" Value="Campaign Moderator"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <asp:Button ID="btnAddAdmin" runat="server" Text="Add Admin Member" CssClass="btn-orange" OnClick="btnAddAdmin_Click" />
                    </div>

                    <!-- System Status Box -->
                    <div class="status-box">
                        <div class="status-row"><span class="dot-green"></span> System Status: All Systems Operational</div>
                        <div class="status-sub">Last updated: Just now</div>
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>