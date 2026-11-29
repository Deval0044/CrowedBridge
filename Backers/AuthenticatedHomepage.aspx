<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AuthenticatedHomepage.aspx.cs" Inherits="CrowedBridge.Backers.AuthenticatedHomepage" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CrowdBridge — Explore Backer Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; }

        /* Top Navbar */
        .navbar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 14px 48px; display: flex; justify-content: space-between; align-items: center; gap: 18px; position: sticky; top: 0; z-index: 100; }
        .nav-left { display: flex; align-items: center; gap: 22px; }
        .brand { font-size: 22px; font-weight: 800; color: #FA6400; text-decoration: none; }
        .search-box { display: flex; align-items: center; background: #F4F4F5; border-radius: 20px; padding: 4px 12px; width: 270px; }
        .search-inp { border: none; background: transparent; padding: 6px 8px; font-size: 13px; width: 100%; outline: none; }
        .search-btn { border: none; background: none; color: #71717A; font-weight: 700; cursor: pointer; font-size: 12px; }

        .nav-center { display: flex; align-items: center; gap: 24px; font-size: 14px; font-weight: 600; }
        .nav-center a { text-decoration: none; color: #52525B; }
        .nav-center a.active { color: #18181B; font-weight: 800; border-bottom: 2px solid #FA6400; padding-bottom: 4px; }
        .loc-pill { font-size: 13px; color: #52525B; display: flex; align-items: center; gap: 6px; }

        .nav-right { display: flex; align-items: center; gap: 16px; }
        .btn-start { background: #FA6400; color: #FFFFFF; text-decoration: none; padding: 9px 18px; border-radius: 20px; font-size: 13px; font-weight: 700; display: inline-block; cursor: pointer; }
        .btn-start:hover { background: #E05A00; }
        .profile-link { display: flex; align-items: center; gap: 8px; text-decoration: none; color: #18181B; font-size: 13px; font-weight: 700; }
        .avatar-circle { width: 32px; height: 32px; border-radius: 50%; background: #FFEDD5; color: #C2410C; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 12px; }
        .btn-logout {
            background: #FEF2F2; color: #DC2626; border: 1px solid #FECACA;
            padding: 7px 14px; border-radius: 20px; font-size: 12px;
            font-weight: 700; text-decoration: none; cursor: pointer;
        }
        .btn-logout:hover { background: #DC2626; color: #FFFFFF; }

        /* Container */
        .container { max-width: 1180px; margin: 28px auto; padding: 0 24px; }

        /* Welcome Hero Banner (Auto-hides after 5 seconds) */
        .welcome-card {
            background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 18px;
            padding: 28px 34px; display: flex; justify-content: space-between;
            align-items: center; margin-bottom: 24px;
            transition: opacity 0.6s ease, max-height 0.6s ease, margin 0.6s ease, padding 0.6s ease;
            overflow: hidden; max-height: 220px;
        }
        .welcome-card.hide-banner {
            opacity: 0; max-height: 0; margin-bottom: 0; padding-top: 0; padding-bottom: 0; border-width: 0;
        }
        .welcome-title { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .welcome-sub { font-size: 14px; color: #71717A; }

        /* Persistent Quick Filter Bar */
        .filter-strip { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 28px; }
        .chip-row { display: flex; gap: 8px; flex-wrap: wrap; }
        .chip { background: #FFFFFF; color: #3F3F46; border: 1px solid #E4E4E7; padding: 8px 16px; border-radius: 20px; font-size: 12px; font-weight: 700; cursor: pointer; }
        .chip:hover { background: #F4F4F5; }
        .chip.active { background: #FA6400; color: #FFFFFF; border-color: #FA6400; }
        .chip-local { background: #FFF7ED; color: #C2410C; border: 1px solid #FED7AA; padding: 8px 16px; border-radius: 20px; font-size: 12px; font-weight: 700; cursor: pointer; }
        .chip-local.active { background: #FA6400; color: #FFFFFF; border-color: #FA6400; }

        /* Section Headers */
        .sec-head { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .sec-title { font-size: 19px; font-weight: 800; }
        .view-all { color: #FA6400; text-decoration: none; font-size: 13px; font-weight: 700; background: none; border: none; cursor: pointer; }

        /* Supported Projects 2-Column Row */
        .sup-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 22px; margin-bottom: 36px; }
        .sup-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 18px; display: flex; gap: 18px; align-items: center; }
        .sup-img { width: 135px; height: 105px; border-radius: 12px; object-fit: cover; flex-shrink: 0; background: #F4F4F5; }
        .sup-body { flex: 1; }
        .sup-top { display: flex; justify-content: space-between; align-items: flex-start; gap: 8px; margin-bottom: 4px; }
        .sup-title { font-size: 16px; font-weight: 800; }
        .badge-green { background: #ECFDF5; color: #059669; padding: 3px 9px; border-radius: 12px; font-size: 11px; font-weight: 700; white-space: nowrap; }
        .sup-status { font-size: 12px; color: #71717A; margin-bottom: 10px; }
        .bar-bg { width: 100%; height: 7px; background: #F4F4F5; border-radius: 10px; overflow: hidden; margin-bottom: 12px; }
        .bar-fill { height: 100%; background: #FA6400; border-radius: 10px; }
        .btn-update { display: block; width: 100%; text-align: center; padding: 8px; border: 1px solid #E4E4E7; border-radius: 9px; text-decoration: none; color: #18181B; font-size: 12px; font-weight: 700; }
        .btn-update:hover { background: #FAF9F6; }

        /* Recommended Campaigns 3-Column Grid */
        .rec-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 22px; margin-bottom: 48px; }
        .rec-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; overflow: hidden; display: flex; flex-direction: column; }
        .rec-img { width: 100%; height: 180px; object-fit: cover; background: #F4F4F5; }
        .rec-body { padding: 18px; flex: 1; display: flex; flex-direction: column; justify-content: space-between; }
        .rec-cat { font-size: 11px; font-weight: 800; color: #FA6400; text-transform: uppercase; letter-spacing: 0.4px; margin-bottom: 6px; }
        .rec-title { font-size: 17px; font-weight: 800; margin-bottom: 14px; color: #18181B; text-decoration: none; display: block; }
        .rec-raised { font-size: 12px; color: #71717A; margin-bottom: 8px; }
        .btn-pledge { display: block; text-align: center; background: #FFF7ED; color: #C2410C; text-decoration: none; padding: 9px; border-radius: 9px; font-size: 13px; font-weight: 700; margin-top: 12px; }
        .btn-pledge:hover { background: #FA6400; color: #FFFFFF; }
    </style>
    <script>
        window.addEventListener('DOMContentLoaded', function () {
            var banner = document.getElementById('welcomeBanner');
            if (banner) {
                setTimeout(function () {
                    banner.classList.add('hide-banner');
                }, 5000);
            }
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Authenticated Top Navigation Bar -->
        <nav class="navbar">
            <div class="nav-left">
                <a href="AuthenticatedHomepage.aspx" class="brand">CrowdBridge</a>
                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-inp" placeholder="Search campaigns..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Go" CssClass="search-btn" OnClick="btnSearch_Click" />
                </div>
            </div>

            <div class="nav-center">
                <a href="AuthenticatedHomepage.aspx" class="active">Explore</a>
                <a href="Impact.aspx">Impact</a>
                <span class="loc-pill">&#128205; Gujarat, India</span>
            </div>

            <div class="nav-right">
                <a href="StartProject.aspx" class="btn-start">+ Start a Project</a>
                <a href="UserProfile.aspx" class="profile-link">
                    <asp:Label ID="lblNavUserName" runat="server" Text="Backer"></asp:Label>
                    <div class="avatar-circle">&#128100;</div>
                </a>
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn-logout" OnClick="btnLogout_Click">Logout</asp:LinkButton>
            </div>
        </nav>

        <div class="container">
            <!-- Auto-Hiding Personalized Welcome Banner -->
            <div id="welcomeBanner" class="welcome-card">
                <div>
                    <h1 class="welcome-title">Welcome back, <asp:Label ID="lblWelcomeName" runat="server" Text="Backer"></asp:Label>!</h1>
                    <p class="welcome-sub">
                        You have backed <strong><asp:Label ID="lblBackedCount" runat="server" Text="0"></asp:Label></strong> projects and helped raise
                        <strong>&#x20B9;<asp:Label ID="lblTotalRaised" runat="server" Text="0"></asp:Label></strong> for local innovations.
                    </p>
                </div>
                <span style="font-size:12px; color:#A1A1AA; font-weight:600;">Signed in &bull; Verified Backer</span>
            </div>

            <!-- Persistent In-Page Filter Pills -->
            <div class="filter-strip">
                <div class="chip-row">
                    <asp:Button ID="btnChipRec" runat="server" Text="Recommended for You" CssClass="chip active" OnClick="FilterChip_Click" CommandArgument="ALL" />
                    <asp:Button ID="btnChipAgri" runat="server" Text="Browse AgriTech" CssClass="chip" OnClick="FilterChip_Click" CommandArgument="AGRI" />
                    <asp:Button ID="btnChipEnding" runat="server" Text="Projects Ending Soon" CssClass="chip" OnClick="FilterChip_Click" CommandArgument="ENDING" />
                </div>
                <asp:Button ID="btnChipLocal" runat="server" Text="Local to Gujarat" CssClass="chip-local" OnClick="FilterChip_Click" CommandArgument="GUJARAT" />
            </div>

            <!-- Projects You Support -->
            <div class="sec-head">
                <h2 class="sec-title">Projects You Support</h2>
                <asp:LinkButton ID="btnViewAllSupported" runat="server" CssClass="view-all" OnClick="btnViewAllSupported_Click">View All &rarr;</asp:LinkButton>
            </div>

            <div class="sup-grid">
                <asp:Repeater ID="rptSupportedProjects" runat="server">
                    <ItemTemplate>
                        <div class="sup-card">
                            <img src='../<%# Eval("ImageUrl").ToString().TrimStart('/') %>' class="sup-img" alt="Campaign" />
                            <div class="sup-body">
                                <div class="sup-top">
                                    <div class="sup-title"><%# Eval("Title") %></div>
                                    <span class="badge-green"><%# Eval("PercentFunded") %>% Funded</span>
                                </div>
                                <div class="sup-status">Status: <%# Eval("Status") %> &bull; &#x20B9;<%# Convert.ToDecimal(Eval("PledgedAmount")).ToString("N0") %> pledged</div>
                                <div class="bar-bg">
                                    <div class="bar-fill" <%# "style='width:" + Eval("BarWidth") + "%;'" %>></div>
                                </div>
                                <a href='ProjectDetails.aspx?id=<%# Eval("ProjectID") %>&tab=updates' class="btn-update">View Recent Update</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Filtered / Recommended Campaigns Section -->
            <div class="sec-head">
                <h2 class="sec-title"><asp:Label ID="lblFeedHeading" runat="server" Text="Recommended Campaigns Based on Your Interests"></asp:Label></h2>
                <asp:Button ID="btnExploreAll" runat="server" Text="Show All Campaigns &rarr;" CssClass="view-all" OnClick="btnExploreAll_Click" />
            </div>

            <div class="rec-grid">
                <asp:Repeater ID="rptRecommendedProjects" runat="server">
                    <ItemTemplate>
                        <div class="rec-card">
                            <img src='../<%# Eval("ImageUrl").ToString().TrimStart('/') %>' class="rec-img" alt="Campaign" />
                            <div class="rec-body">
                                <div>
                                    <div class="rec-cat"><%# Eval("CategoryName") %> &bull; <%# Eval("Location") %></div>
                                    <a href='ProjectDetails.aspx?id=<%# Eval("ProjectID") %>' class="rec-title"><%# Eval("Title") %></a>
                                </div>
                                <div>
                                    <div class="rec-raised">
                                        Raised <strong>&#x20B9;<%# Convert.ToDecimal(Eval("RaisedAmount")).ToString("N0") %></strong> of &#x20B9;<%# Convert.ToDecimal(Eval("TargetAmount")).ToString("N0") %>
                                    </div>
                                    <div class="bar-bg" style="margin-bottom:0;">
                                        <div class="bar-fill" <%# "style='width:" + Eval("BarWidth") + "%;'" %>></div>
                                    </div>
                                    <a href='PledgeModal.aspx?id=<%# Eval("ProjectID") %>' class="btn-pledge">Back This Project &rarr;</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>