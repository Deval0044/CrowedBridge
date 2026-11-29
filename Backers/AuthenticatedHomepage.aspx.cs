using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CrowedBridge.Backers
{
    public partial class AuthenticatedHomepage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoggedInUser();
                LoadSupportedProjects(2);
                LoadFilteredCampaigns("ALL", "", 9);
            }
        }

        private void LoadLoggedInUser()
        {
            string fullName = "Backer";
            int uid = 0;

            if (Session["UserID"] != null && int.TryParse(Session["UserID"].ToString(), out uid) && uid > 0)
            {
                object dbName = DbHelper.ExecuteScalar("SELECT FullName FROM Users WHERE UserID = @ID", new SqlParameter("@ID", uid));
                if (dbName != null && dbName != DBNull.Value)
                    fullName = dbName.ToString();
            }
            else if (Session["UserEmail"] != null)
            {
                DataTable dtUser = DbHelper.GetDataTable("SELECT TOP 1 UserID, FullName FROM Users WHERE Email = @E",
                    new SqlParameter("@E", Session["UserEmail"].ToString()));
                if (dtUser.Rows.Count > 0)
                {
                    uid = Convert.ToInt32(dtUser.Rows[0]["UserID"]);
                    Session["UserID"] = uid;
                    fullName = dtUser.Rows[0]["FullName"].ToString();
                }
            }
            else if (Session["UserName"] != null)
            {
                fullName = Session["UserName"].ToString();
            }

            string firstName = fullName.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries)[0];
            lblWelcomeName.Text = firstName;
            lblNavUserName.Text = fullName;

            DataTable dtStats = DbHelper.GetDataTable(@"
                SELECT COUNT(DISTINCT ProjectID) AS ProjCount, ISNULL(SUM(Amount), 0) AS TotalAmt
                FROM Contributions
                WHERE UserID = @UID", new SqlParameter("@UID", uid));

            if (dtStats.Rows.Count > 0)
            {
                lblBackedCount.Text = dtStats.Rows[0]["ProjCount"].ToString();
                lblTotalRaised.Text = Convert.ToDecimal(dtStats.Rows[0]["TotalAmt"]).ToString("N0");
            }
        }

        private void LoadSupportedProjects(int topCount)
        {
            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 0;

            DataTable dt = DbHelper.GetDataTable($@"
                SELECT TOP {topCount} p.ProjectID, p.Title, p.Status, p.ImageUrl, p.RaisedAmount, p.TargetAmount,
                       ISNULL(SUM(c.Amount), p.RaisedAmount) AS PledgedAmount,
                       CAST(CASE WHEN p.TargetAmount > 0 THEN ROUND((p.RaisedAmount / p.TargetAmount) * 100, 0) ELSE 0 END AS INT) AS PercentFunded,
                       CAST(CASE WHEN p.TargetAmount > 0 AND (p.RaisedAmount / p.TargetAmount) * 100 > 100 THEN 100
                                 WHEN p.TargetAmount > 0 THEN ROUND((p.RaisedAmount / p.TargetAmount) * 100, 0)
                                 ELSE 0 END AS INT) AS BarWidth
                FROM Projects p
                LEFT JOIN Contributions c ON p.ProjectID = c.ProjectID AND c.UserID = @UID
                WHERE p.Status IN ('Approved', 'Funded')
                GROUP BY p.ProjectID, p.Title, p.Status, p.ImageUrl, p.RaisedAmount, p.TargetAmount
                ORDER BY MAX(c.ContributionID) DESC, p.ProjectID ASC", new SqlParameter("@UID", uid));

            rptSupportedProjects.DataSource = dt;
            rptSupportedProjects.DataBind();
        }

        protected void btnViewAllSupported_Click(object sender, EventArgs e)
        {
            bool expanded = ViewState["ExpandedSupported"] != null && (bool)ViewState["ExpandedSupported"];
            if (!expanded)
            {
                LoadSupportedProjects(20);
                btnViewAllSupported.Text = "Show Less &uarr;";
                ViewState["ExpandedSupported"] = true;
            }
            else
            {
                LoadSupportedProjects(2);
                btnViewAllSupported.Text = "View All &rarr;";
                ViewState["ExpandedSupported"] = false;
            }
        }

        private void LoadFilteredCampaigns(string filterMode, string searchQuery, int maxRows)
        {
            btnChipAgri.CssClass = filterMode == "AGRI" ? "chip active" : "chip";
            btnChipRec.CssClass = filterMode == "ALL" ? "chip active" : "chip";
            btnChipEnding.CssClass = filterMode == "ENDING" ? "chip active" : "chip";
            btnChipLocal.CssClass = filterMode == "GUJARAT" ? "chip-local active" : "chip-local";

            string whereExtra = "";
            string orderBy = "p.ProjectID DESC";

            if (filterMode == "AGRI")
            {
                whereExtra = " AND (c.CategoryName LIKE '%Agri%' OR p.Title LIKE '%Irrigation%' OR p.Title LIKE '%Soil%' OR p.Title LIKE '%Millet%' OR p.Title LIKE '%Farming%')";
                lblFeedHeading.Text = "AgriTech & Rural Farming Campaigns";
            }
            else if (filterMode == "GUJARAT")
            {
                whereExtra = " AND p.Location IN ('Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Gandhinagar')";
                lblFeedHeading.Text = "Local Campaigns Across Gujarat";
            }
            else if (filterMode == "ENDING")
            {
                whereExtra = " AND p.TargetAmount > 0 AND (p.RaisedAmount / p.TargetAmount) >= 0.70";
                orderBy = "(p.RaisedAmount / p.TargetAmount) DESC";
                lblFeedHeading.Text = "Projects Ending Soon (70%+ Funded)";
            }
            else
            {
                lblFeedHeading.Text = string.IsNullOrWhiteSpace(searchQuery)
                    ? "Recommended Campaigns Based on Your Interests"
                    : "Search Results for \"" + searchQuery + "\"";
            }

            string sql = $@"
                SELECT TOP {maxRows} p.ProjectID, p.Title, p.Location, p.RaisedAmount, p.TargetAmount, p.ImageUrl,
                       ISNULL(c.CategoryName, 'Community') AS CategoryName,
                       CAST(CASE WHEN p.TargetAmount > 0 AND (p.RaisedAmount / p.TargetAmount) * 100 > 100 THEN 100
                                 WHEN p.TargetAmount > 0 THEN ROUND((p.RaisedAmount / p.TargetAmount) * 100, 0)
                                 ELSE 0 END AS INT) AS BarWidth
                FROM Projects p
                LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
                WHERE p.Status IN ('Approved', 'Funded')
                  AND (p.Title LIKE @Q OR p.Location LIKE @Q OR ISNULL(c.CategoryName, '') LIKE @Q)
                  {whereExtra}
                ORDER BY {orderBy}";

            DataTable dt = DbHelper.GetDataTable(sql, new SqlParameter("@Q", "%" + searchQuery + "%"));
            rptRecommendedProjects.DataSource = dt;
            rptRecommendedProjects.DataBind();
        }

        protected void FilterChip_Click(object sender, EventArgs e)
        {
            string mode = ((Button)sender).CommandArgument;
            txtSearch.Text = "";
            LoadFilteredCampaigns(mode, "", 12);
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadFilteredCampaigns("ALL", txtSearch.Text.Trim(), 15);
        }

        protected void btnExploreAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadFilteredCampaigns("ALL", "", 30);
            lblFeedHeading.Text = "All Live Grassroots Campaigns";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../Home/Login.aspx");
        }
    }
}