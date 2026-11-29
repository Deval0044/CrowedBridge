<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDirectory.aspx.cs" Inherits="CrowedBridge.Admin.UserDirectory" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Directory — CrowdBridge Admin</title>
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

        /* Main Area */
        .main { margin-left: 245px; flex: 1; padding: 28px 44px; }
        .back-link { display: inline-block; color: #3F3F46; text-decoration: none; font-size: 13px; font-weight: 600; margin-bottom: 18px; }
        .top-row { display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 22px; }
        .page-title { font-size: 30px; font-weight: 800; }
        .page-sub { font-size: 13px; color: #71717A; margin-top: 4px; }
        .btn-outline { background: #FFFFFF; border: 1px solid #E4E4E7; padding: 9px 16px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; margin-right: 8px; color: #18181B; }
        .btn-orange { background: #FA6400; border: none; color: #FFFFFF; padding: 9px 18px; border-radius: 9px; font-size: 13px; font-weight: 700; cursor: pointer; }

        /* Add User Drawer */
        .add-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 20px 24px; margin-bottom: 20px; }
        .add-grid { display: grid; grid-template-columns: 1.2fr 1.4fr 1fr 0.9fr auto; gap: 12px; align-items: end; }
        .inp { width: 100%; padding: 9px 12px; border: 1px solid #D4D4D8; border-radius: 8px; font-size: 13px; }

        /* Filter Bar Card */
        .filter-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 14px 20px; display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; }
        .pill-group { display: flex; gap: 8px; }
        .pill-tab { padding: 7px 16px; border-radius: 20px; font-size: 13px; font-weight: 700; border: 1px solid #E4E4E7; background: #FFFFFF; color: #3F3F46; cursor: pointer; }
        .pill-tab.active { background: #FA6400; color: #FFFFFF; border-color: #FA6400; }
        .search-wrap { display: flex; gap: 8px; }
        .search-inp { padding: 8px 14px; border: 1px solid #E4E4E7; border-radius: 9px; width: 240px; font-size: 13px; }

        /* Table Card */
        .table-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; overflow: hidden; }
        table.dir-table { width: 100%; border-collapse: collapse; }
        table.dir-table th { background: #FAF9F6; text-align: left; padding: 13px 18px; font-size: 12px; font-weight: 700; color: #71717A; border-bottom: 1px solid #E4E4E7; }
        table.dir-table td { padding: 14px 18px; border-bottom: 1px solid #F4F4F5; font-size: 13px; vertical-align: middle; }
        .user-cell { display: flex; align-items: center; gap: 12px; }
        .avatar { width: 38px; height: 38px; border-radius: 50%; background: #E7E5E4; color: #44403C; font-weight: 800; font-size: 12px; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
        .u-name { font-weight: 700; color: #18181B; font-size: 14px; }
        .u-email { font-size: 12px; color: #71717A; }

        .role-backer { background: #F4F4F5; color: #3F3F46; padding: 4px 10px; border-radius: 6px; font-size: 11px; font-weight: 700; }
        .role-creator { background: #FFEDD5; color: #C2410C; padding: 4px 10px; border-radius: 6px; font-size: 11px; font-weight: 700; }
        .role-admin { background: #DBEAFE; color: #1D4ED8; padding: 4px 10px; border-radius: 6px; font-size: 11px; font-weight: 700; }

        .status-active { background: #ECFDF5; color: #059669; padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .status-verified { background: #D1FAE5; color: #047857; padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }

        .act-link { font-size: 12px; font-weight: 700; text-decoration: none; margin-right: 10px; }
        .act-edit { color: #B45309; }
        .act-del { color: #DC2626; }

        .pager-bar { padding: 14px 20px; display: flex; justify-content: space-between; align-items: center; font-size: 13px; color: #71717A; }
        .pg-btn { background: #FFFFFF; border: 1px solid #E4E4E7; padding: 6px 12px; border-radius: 7px; font-size: 12px; font-weight: 700; cursor: pointer; margin-left: 6px; color: #18181B; }
    </style>
    <script>
function toggleAddUser() {
    var el = document.getElementById('pnlAddUser');
    el.style.display = (el.style.display === 'none') ? 'block' : 'none';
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

                <a href="AdminDashbord.aspx" class="nav-item">&#9638; Dashboard</a>
                <a href="UserDirectory.aspx" class="nav-item active">&#128101; User Directory</a>
                <a href="ProjectModeration.aspx" class="nav-item">&#9745; Project Moderation</a>
                <a href="KYCVerification.aspx" class="nav-item">&#128737; KYC Verification</a>
                <a href="Reports.aspx" class="nav-item">&#128202; Reports</a>
            </div>
            <a href="../Default.aspx" class="signout-btn">&#8594; Sign Out</a>
        </aside>

        <!-- Main Content -->
        <main class="main">
            <a href="AdminDashbord.aspx" class="back-link">&larr; Back to Admin Dashboard</a>

            <div class="top-row">
                <div>
                    <h1 class="page-title">User Directory</h1>
                    <p class="page-sub">Manage and monitor all platform participants.</p>
                </div>
                <div>
                    <asp:Button ID="btnExportCsv" runat="server" Text="&#8681; Export CSV" CssClass="btn-outline" OnClick="btnExportCsv_Click" />
                    <button type="button" class="btn-orange" onclick="toggleAddUser()">+ Add User</button>
                </div>
            </div>

            <!-- Collapsible + Add User Bar -->
            <div id="pnlAddUser" class="add-card" style="display:none;">
                <div style="font-size:14px; font-weight:800; margin-bottom:12px;">Create New Platform User</div>
                <div class="add-grid">
                    <div><label style="font-size:11px; font-weight:700;">Full Name</label><asp:TextBox ID="txtNewName" runat="server" CssClass="inp" placeholder="e.g. Aarav Sharma"></asp:TextBox></div>
                    <div><label style="font-size:11px; font-weight:700;">Email</label><asp:TextBox ID="txtNewEmail" runat="server" CssClass="inp" placeholder="aarav@crowdbridge.in"></asp:TextBox></div>
                    <div><label style="font-size:11px; font-weight:700;">Mobile</label><asp:TextBox ID="txtNewMobile" runat="server" CssClass="inp" placeholder="9876543210"></asp:TextBox></div>
                    <div>
                        <label style="font-size:11px; font-weight:700;">Role</label>
                        <asp:DropDownList ID="ddlNewRole" runat="server" CssClass="inp">
                            <asp:ListItem Text="Backer" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Creator" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="1"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <asp:Button ID="btnCreateUser" runat="server" Text="Save User" CssClass="btn-orange" OnClick="btnCreateUser_Click" />
                </div>
            </div>

            <!-- Filter Pills & Search -->
            <div class="filter-card">
                <div class="pill-group">
                    <asp:Button ID="btnFilterAll" runat="server" Text="All Users" CssClass="pill-tab active" OnClick="Filter_Click" CommandArgument="ALL" />
                    <asp:Button ID="btnFilterBackers" runat="server" Text="Backers" CssClass="pill-tab" OnClick="Filter_Click" CommandArgument="3" />
                    <asp:Button ID="btnFilterCreators" runat="server" Text="Creators" CssClass="pill-tab" OnClick="Filter_Click" CommandArgument="2" />
                </div>
                <div class="search-wrap">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-inp" placeholder="Search users..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-outline" style="margin:0;" OnClick="btnSearch_Click" />
                </div>
            </div>

            <!-- Directory Table -->
            <div class="table-card">
                <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" DataKeyNames="UserID"
                    CssClass="dir-table" GridLines="None" AllowPaging="True" PageSize="8"
                    OnPageIndexChanging="gvUsers_PageIndexChanging"
                    OnRowEditing="gvUsers_RowEditing"
                    OnRowCancelingEdit="gvUsers_RowCancelingEdit"
                    OnRowUpdating="gvUsers_RowUpdating"
                    OnRowDeleting="gvUsers_RowDeleting">
                    <PagerSettings Visible="False" />
                    <Columns>
                        <asp:TemplateField HeaderText="User">
                            <ItemTemplate>
                                <div class="user-cell">
                                    <div class="avatar"><%# GetInitials(Eval("FullName").ToString()) %></div>
                                    <div>
                                        <div class="u-name"><%# Eval("FullName") %></div>
                                        <div class="u-email"><%# Eval("Email") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("FullName") %>' CssClass="inp" style="margin-bottom:4px;"></asp:TextBox>
                                <asp:TextBox ID="txtEditEmail" runat="server" Text='<%# Bind("Email") %>' CssClass="inp"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Role">
                            <ItemTemplate>
                                <span class='<%# GetRoleClass(Convert.ToInt32(Eval("RoleID"))) %>'>
                                    <%# GetRoleName(Convert.ToInt32(Eval("RoleID"))) %>
                                </span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlEditRole" runat="server" SelectedValue='<%# Bind("RoleID") %>' CssClass="inp">
                                    <asp:ListItem Text="Admin" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Creator" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Backer" Value="3"></asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Joined Date">
                            <ItemTemplate>
                                <%# Eval("CreatedAt") != DBNull.Value ? Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") : "Oct 12, 2026" %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Total Pledges (₹)">
                            <ItemTemplate>
                                <strong>&#x20B9;<%# Convert.ToDecimal(Eval("TotalPledges")).ToString("N0") %></strong>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# Convert.ToInt32(Eval("RoleID")) == 2 ? "status-verified" : "status-active" %>'>
                                    &#9679; <%# Convert.ToInt32(Eval("RoleID")) == 2 ? "Verified" : "Active" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Edit" CssClass="act-link act-edit" Text="Edit" />
                                <asp:LinkButton runat="server" CommandName="Delete" CssClass="act-link act-del" Text="Delete" OnClientClick="return confirm('Delete this user and their records?');" />
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Update" CssClass="act-link act-edit" Text="Save" />
                                <asp:LinkButton runat="server" CommandName="Cancel" CssClass="act-link" style="color:#71717A;" Text="Cancel" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <div class="pager-bar">
                    <div><asp:Label ID="lblPagingInfo" runat="server" Text="Showing 1 to 8 entries"></asp:Label></div>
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