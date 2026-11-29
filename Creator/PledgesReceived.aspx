<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PledgesReceived.aspx.cs" Inherits="CrowedBridge.Creator.PledgesReceived" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pledges Received — CrowdBridge Creator Hub</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; display: flex; min-height: 100vh; }

        /* Left Sidebar */
        .sidebar { width: 240px; background: #FFFFFF; border-right: 1px solid #E4E4E7; padding: 24px 16px; display: flex; flex-direction: column; justify-content: space-between; }
        .hub-title { font-size: 20px; font-weight: 800; color: #B45309; padding: 0 12px; }
        .hub-sub { font-size: 11px; color: #71717A; padding: 2px 12px 24px; }
        .nav-item { display: flex; align-items: center; gap: 10px; padding: 11px 14px; border-radius: 10px; text-decoration: none; color: #3F3F46; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .nav-item.active { background: #FFF7ED; color: #C2410C; font-weight: 800; }
        .signout-link { display: block; padding: 10px 14px; color: #52525B; text-decoration: none; font-size: 13px; font-weight: 600; }

        /* Main Content */
        .main { flex: 1; padding: 32px 44px; }
        .back-link { color: #52525B; text-decoration: none; font-size: 13px; font-weight: 700; display: inline-block; margin-bottom: 14px; }
        .top-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; gap: 16px; }
        .page-title { font-size: 28px; font-weight: 800; }

        .search-wrap { display: flex; align-items: center; gap: 8px; }
        .search-inp { width: 290px; padding: 10px 14px; border: 1px solid #E4E4E7; border-radius: 10px; font-size: 13px; background: #FFFFFF; }
        .search-inp:focus { outline: none; border-color: #FA6400; }
        .btn-search { background: #FA6400; color: #FFFFFF; border: none; padding: 10px 16px; border-radius: 10px; font-size: 13px; font-weight: 700; cursor: pointer; }
        .btn-reset { background: #FFFFFF; color: #52525B; border: 1px solid #E4E4E7; padding: 10px 14px; border-radius: 10px; font-size: 13px; font-weight: 700; cursor: pointer; }

        .table-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; overflow: hidden; }
        table.pledge-tbl { width: 100%; border-collapse: collapse; }
        table.pledge-tbl th { text-align: left; padding: 14px 18px; font-size: 12px; color: #71717A; background: #FAF9F6; border-bottom: 1px solid #E4E4E7; }
        table.pledge-tbl td { padding: 16px 18px; border-bottom: 1px solid #F4F4F5; font-size: 13px; vertical-align: middle; }

        .backer-cell { display: flex; align-items: center; gap: 12px; font-weight: 700; }
        .initials { width: 34px; height: 34px; border-radius: 50%; background: #FFEDD5; color: #C2410C; display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 800; flex-shrink: 0; }
        .amt-cell { font-weight: 800; color: #C2410C; }
        .tier-pill { display: inline-block; background: #F4F4F5; color: #3F3F46; padding: 4px 10px; border-radius: 8px; font-size: 11px; font-weight: 700; }
        .tier-pill.vip { background: #C2410C; color: #FFFFFF; }
        .tbl-foot { padding: 14px 18px; font-size: 12px; color: #71717A; background: #FFFFFF; }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="display:flex; width:100%;">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div>
                <div class="hub-title">Creator Hub</div>
                <div class="hub-sub">Manage Campaigns</div>
                <a href="Dashboard.aspx" class="nav-item">&#128202; Hub Dashboard</a>
                <a href="BuildReward.aspx" class="nav-item">&#127873; Build Reward</a>
                <a href="PledgesReceived.aspx" class="nav-item active">&#128179; Pledges Received</a>
                <a href="Payouts.aspx" class="nav-item">&#127974; Payouts</a>
            </div>
            <a href="../Home/Login.aspx" class="signout-link">&rarr; Sign Out</a>
        </aside>

        <!-- Main Area -->
        <main class="main">
            <a href="Dashboard.aspx" class="back-link">&larr; Back to Creator Dashboard</a>

            <div class="top-row">
                <h1 class="page-title">Pledges Received</h1>
                <div class="search-wrap">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-inp"
                        placeholder="Search backers by name, email, or project..."
                        AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnClear_Click" />
                </div>
            </div>

            <div class="table-card">
                <asp:GridView ID="gvPledges" runat="server" AutoGenerateColumns="False" CssClass="pledge-tbl" GridLines="None"
                    EmptyDataText="No matching pledges found.">
                    <Columns>
                        <asp:TemplateField HeaderText="Backer Name">
                            <ItemTemplate>
                                <div class="backer-cell">
                                    <div class="initials"><%# Eval("Initials") %></div>
                                    <span><%# Eval("BackerName") %></span>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="ProjectTitle" HeaderText="Project" />
                        <asp:TemplateField HeaderText="Amount (&#x20B9;)">
                            <ItemTemplate><span class="amt-cell">&#x20B9;<%# Convert.ToDecimal(Eval("Amount")).ToString("N0") %></span></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Tier">
                            <ItemTemplate>
                                <span class='<%# Convert.ToDecimal(Eval("Amount")) >= 15000 ? "tier-pill vip" : "tier-pill" %>'>
                                    <%# Eval("TierName") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Date">
                            <ItemTemplate><%# Convert.ToDateTime(Eval("ContributionDate")).ToString("dd MMM, yyyy") %></ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <div class="tbl-foot">
                    Showing <asp:Label ID="lblCount" runat="server" Text="0"></asp:Label> pledges
                </div>
            </div>
        </main>
    </form>
</body>
</html>