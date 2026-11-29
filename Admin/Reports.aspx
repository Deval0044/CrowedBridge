<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="CrowedBridge.Admin.Reports" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reports &amp; Analytics — CrowdBridge Admin</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; }
        body { background: #FAF9F6; color: #18181B; padding: 32px 56px; }
        .back { color: #B45309; text-decoration: none; font-size: 13px; font-weight: 700; display: inline-block; margin-bottom: 20px; }
        .top { display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 24px; }
        .title { font-size: 30px; font-weight: 800; }
        .btn-csv { background: #FFFFFF; border: 1px solid #E4E4E7; padding: 9px 16px; border-radius: 8px; font-weight: 700; font-size: 13px; cursor: pointer; }
        .kpi-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 24px; }
        .kpi { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 22px; }
        .kpi-lbl { font-size: 13px; color: #71717A; margin-bottom: 8px; }
        .kpi-val { font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .kpi-pos { font-size: 12px; color: #059669; font-weight: 600; }
        .charts { display: grid; grid-template-columns: 1.7fr 1fr; gap: 24px; }
        .chart-card { background: #FFFFFF; border: 1px solid #E4E4E7; border-radius: 14px; padding: 26px; }
        .bars { display: flex; align-items: flex-end; gap: 14px; height: 220px; padding-top: 24px; border-bottom: 1px solid #E4E4E7; }
        .bar { flex: 1; background: #FDBA8C; border-radius: 6px 6px 0 0; }
        .bar.peak { background: #FA6400; }
        .days { display: flex; justify-content: space-between; font-size: 12px; color: #71717A; margin-top: 10px; }
        .split-row { display: flex; justify-content: space-between; padding: 10px 0; font-size: 13px; border-bottom: 1px solid #F4F4F5; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <a href="AdminDashbord.aspx" class="back">&larr; Back to Previous Page</a>
        <div class="top">
            <div>
                <h1 class="title">Reports &amp; Analytics</h1>
                <p style="font-size:13px; color:#71717A; margin-top:4px;">Platform performance overview for selected period.</p>
            </div>
            <asp:Button ID="btnExportCsv" runat="server" Text="&#8681; Export CSV" CssClass="btn-csv" OnClick="btnExportCsv_Click" />
        </div>

        <div class="kpi-grid">
            <div class="kpi"><div class="kpi-lbl">Total Funding</div><div class="kpi-val">&#x20B9;<asp:Label ID="lblFunding" runat="server" Text="0"></asp:Label></div><div class="kpi-pos">+12.4% vs last period</div></div>
            <div class="kpi"><div class="kpi-lbl">Platform Fees (5%)</div><div class="kpi-val">&#x20B9;<asp:Label ID="lblFees" runat="server" Text="0"></asp:Label></div><div class="kpi-pos">+8.2% vs last period</div></div>
            <div class="kpi"><div class="kpi-lbl">Active Projects</div><div class="kpi-val"><asp:Label ID="lblProjects" runat="server" Text="0"></asp:Label></div><div style="font-size:12px; color:#71717A;">&mdash; Live on platform</div></div>
            <div class="kpi"><div class="kpi-lbl">Registered Backers</div><div class="kpi-val"><asp:Label ID="lblBackers" runat="server" Text="0"></asp:Label></div><div class="kpi-pos">+15.3% vs last period</div></div>
        </div>

        <div class="charts">
            <div class="chart-card">
                <h2 style="font-size:18px; font-weight:800;">Funding Growth (&#x20B9; Lakhs)</h2>
                <div class="bars">
                    <div class="bar" style="height:35%;"></div>
                    <div class="bar" style="height:55%;"></div>
                    <div class="bar" style="height:45%;"></div>
                    <div class="bar" style="height:70%;"></div>
                    <div class="bar" style="height:62%;"></div>
                    <div class="bar peak" style="height:95%;"></div>
                    <div class="bar" style="height:78%;"></div>
                </div>
                <div class="days"><span>Mon</span><span>Tue</span><span>Wed</span><span>Thu</span><span>Fri</span><span>Sat</span><span>Sun</span></div>
            </div>

            <div class="chart-card">
                <h2 style="font-size:18px; font-weight:800; margin-bottom:24px;">Category Split</h2>
                <div style="text-align:center; margin:24px 0;">
                    <div style="font-size:12px; color:#71717A;">Top</div>
                    <div style="font-size:20px; font-weight:800;">Agriculture &amp; Tech</div>
                </div>
                <div class="split-row"><span>&#9679; Technology &amp; Agri</span><strong>45%</strong></div>
                <div class="split-row"><span>&#9679; Community</span><strong>30%</strong></div>
                <div class="split-row"><span>&#9679; Education</span><strong>15%</strong></div>
                <div class="split-row" style="border:none;"><span>&#9679; Health &amp; Other</span><strong>10%</strong></div>
            </div>
        </div>
    </form>
</body>
</html>