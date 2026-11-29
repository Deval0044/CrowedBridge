<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProjectDetails.aspx.cs" Inherits="CrowedBridge.Home.ProjectDetails" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Project Details — CrowdBridge</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; }
        .navbar { background: #FFFFFF; border-bottom: 1px solid #E4E4E7; padding: 16px 56px; display: flex; justify-content: space-between; align-items: center; }
        .brand { font-size: 20px; font-weight: 800; color: #B45309; text-decoration: none; }
        .nav-links a { margin-left: 24px; text-decoration: none; color: #3F3F46; font-size: 14px; font-weight: 600; }
        .container { max-width: 1140px; margin: 32px auto; padding: 0 24px; }
        .back-link { color: #B45309; font-weight: 700; text-decoration: none; font-size: 13px; display: inline-block; margin-bottom: 18px; }
        .hero-grid { display: grid; grid-template-columns: 1.4fr 1fr; gap: 32px; align-items: start; }
        .hero-img { width: 100%; height: 360px; object-fit: cover; border-radius: 16px; border: 1px solid #E4E4E7; background: #FFF; }
        .pledge-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 28px; }
        .cat-pill { display: inline-block; background: #FFF7ED; color: #FA6400; font-size: 12px; font-weight: 700; padding: 4px 12px; border-radius: 20px; margin-bottom: 12px; }
        .proj-title { font-size: 26px; font-weight: 800; line-height: 1.25; margin-bottom: 8px; }
        .meta { font-size: 13px; color: #71717A; margin-bottom: 20px; }
        .raised { font-size: 32px; font-weight: 800; color: #FA6400; }
        .goal { font-size: 13px; color: #71717A; margin-bottom: 14px; }
        .bar-bg { width: 100%; height: 10px; background: #F4F4F5; border-radius: 10px; overflow: hidden; margin-bottom: 18px; }
        .bar-fill { height: 100%; background: #FA6400; border-radius: 10px; }
        .btn-back-proj { display: block; width: 100%; text-align: center; background: #FA6400; color: #FFFFFF; text-decoration: none; padding: 14px; border-radius: 10px; font-weight: 700; font-size: 15px; }
        .btn-back-proj:hover { background: #E05A00; }

        /* Tabs */
        .tab-bar { display: flex; gap: 32px; border-bottom: 1px solid #E4E4E7; margin: 32px 0 20px; }
        .tab-btn { background: none; border: none; border-bottom: 3px solid transparent; padding: 12px 2px; font-size: 15px; font-weight: 700; color: #71717A; cursor: pointer; }
        .tab-btn.active { color: #18181B; border-bottom-color: #FA6400; }
        .tab-panel { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 16px; padding: 28px; }
        .budget-row { display: flex; justify-content: space-between; padding: 14px 0; border-bottom: 1px solid #F4F4F5; font-size: 14px; }
        .timeline-item { border-left: 3px solid #FA6400; padding-left: 16px; margin-bottom: 18px; }
        .comment-item { padding: 14px 0; border-bottom: 1px solid #F4F4F5; }
    </style>
    <script>
        function switchTab(tabId, btn) {
            var panels = document.querySelectorAll('.tab-panel');
            for (var i = 0; i < panels.length; i++) panels[i].style.display = 'none';

            var tabs = document.querySelectorAll('.tab-btn');
            for (var j = 0; j < tabs.length; j++) tabs[j].classList.remove('active');

            document.getElementById(tabId).style.display = 'block';
            btn.classList.add('active');
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <a href="../Default.aspx" class="brand">CrowdBridge</a>
            <div class="nav-links">
                <a href="ProjectSearch.aspx">Explore Projects</a>
                <a href="LearnMore.aspx">Learn More</a>
                <a href="Login.aspx">Sign In</a>
            </div>
        </div>

        <div class="container">
            <a href="ProjectSearch.aspx" class="back-link">&larr; Back to All Campaigns</a>

            <div class="hero-grid">
                <asp:Image ID="imgBanner" runat="server" CssClass="hero-img" ImageUrl="../Images/1.jpg" />

                <div class="pledge-card">
                    <span class="cat-pill"><asp:Label ID="lblCategory" runat="server" Text="Agriculture"></asp:Label></span>
                    <h1 class="proj-title"><asp:Label ID="lblTitle" runat="server" Text="Smart Urban Farming Hub"></asp:Label></h1>
                    <div class="meta">
                        By <strong><asp:Label ID="lblCreator" runat="server" Text="Ravi Kumar"></asp:Label></strong> &bull;
                        &#128205; <asp:Label ID="lblLocation" runat="server" Text="Mumbai"></asp:Label>
                    </div>

                    <div class="raised">&#x20B9;<asp:Label ID="lblRaised" runat="server" Text="0"></asp:Label></div>
                    <div class="goal">raised of &#x20B9;<asp:Label ID="lblTarget" runat="server" Text="0"></asp:Label> goal (<asp:Label ID="lblPercent" runat="server" Text="0"></asp:Label>%)</div>

                    <div class="bar-bg">
                        <div id="divProgress" runat="server" class="bar-fill" style="width: 65%;"></div>
                    </div>

                    <asp:HyperLink ID="lnkBackProject" runat="server" CssClass="btn-back-proj" Text="Back This Project &rarr;"></asp:HyperLink>
                </div>
            </div>

            <!-- Interactive 4-Tab Bar -->
            <div class="tab-bar">
                <button type="button" class="tab-btn active" onclick="switchTab('tabAbout', this)">About Project</button>
                <button type="button" class="tab-btn" onclick="switchTab('tabBudget', this)">Budget Breakup</button>
                <button type="button" class="tab-btn" onclick="switchTab('tabUpdates', this)">Updates &amp; Timeline</button>
                <button type="button" class="tab-btn" onclick="switchTab('tabCommunity', this)">Backer Community</button>
            </div>

            <!-- Tab 1: About Project -->
            <div id="tabAbout" class="tab-panel" style="display:block;">
                <h3 style="font-size:18px; margin-bottom:12px;">Campaign Story &amp; Impact</h3>
                <p style="line-height:1.7; color:#3F3F46; font-size:15px;">
                    <asp:Label ID="lblDescription" runat="server"></asp:Label>
                </p>
            </div>

            <!-- Tab 2: Budget Breakup -->
            <div id="tabBudget" class="tab-panel" style="display:none;">
                <h3 style="font-size:18px; margin-bottom:14px;">Transparent Fund Allocation</h3>
                <div class="budget-row"><span>Equipment, Hardware &amp; Raw Materials (50%)</span><strong>&#x20B9;<asp:Label ID="lblB1" runat="server" Text="0"></asp:Label></strong></div>
                <div class="budget-row"><span>Field Installation &amp; Local Workforce (25%)</span><strong>&#x20B9;<asp:Label ID="lblB2" runat="server" Text="0"></asp:Label></strong></div>
                <div class="budget-row"><span>Community Training &amp; Maintenance (15%)</span><strong>&#x20B9;<asp:Label ID="lblB3" runat="server" Text="0"></asp:Label></strong></div>
                <div class="budget-row" style="border:none;"><span>CrowdBridge Platform &amp; Audit Fee (10%)</span><strong>&#x20B9;<asp:Label ID="lblB4" runat="server" Text="0"></asp:Label></strong></div>
            </div>

            <!-- Tab 3: Updates & Timeline -->
            <div id="tabUpdates" class="tab-panel" style="display:none;">
                <h3 style="font-size:18px; margin-bottom:16px;">Execution Roadmap &amp; Milestones</h3>
                <div class="timeline-item">
                    <div style="font-size:12px; color:#FA6400; font-weight:700;">Milestone 1 &bull; Completed</div>
                    <strong>Community Feasibility &amp; Vendor Onboarding</strong>
                    <p style="font-size:13px; color:#52525B; margin-top:4px;">Verified local beneficiaries and locked supplier quotes for equipment delivery.</p>
                </div>
                <div class="timeline-item">
                    <div style="font-size:12px; color:#059669; font-weight:700;">Milestone 2 &bull; In Progress</div>
                    <strong>On-Site Installation &amp; Quality Testing</strong>
                    <p style="font-size:13px; color:#52525B; margin-top:4px;">First batch of units assembled and undergoing field testing prior to handover.</p>
                </div>
            </div>

            <!-- Tab 4: Backer Community -->
            <div id="tabCommunity" class="tab-panel" style="display:none;">
                <h3 style="font-size:18px; margin-bottom:14px;">Backer Community (<asp:Label ID="lblCommentCount" runat="server" Text="0"></asp:Label>)</h3>
                <div style="display:flex; gap:10px; margin-bottom:20px;">
                    <asp:TextBox ID="txtNewComment" runat="server" placeholder="Share feedback or support for this campaign..." style="flex:1; padding:11px 14px; border:1px solid #D4D4D8; border-radius:8px; font-size:14px;"></asp:TextBox>
                    <asp:Button ID="btnPostComment" runat="server" Text="Post Comment" OnClick="btnPostComment_Click" style="background:#FA6400; color:#FFF; border:none; padding:11px 20px; border-radius:8px; font-weight:700; cursor:pointer;" />
                </div>
                <asp:Repeater ID="rptComments" runat="server">
                    <ItemTemplate>
                        <div class="comment-item">
                            <strong style="font-size:14px;"><%# Eval("FullName") %></strong>
                            <p style="font-size:13px; color:#3F3F46; margin-top:4px;"><%# Eval("CommentText") %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>