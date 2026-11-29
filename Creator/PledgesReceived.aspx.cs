using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Creator
{
    public partial class PledgesReceived : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPledges("");
            }
        }

        private void LoadPledges(string search)
        {
            string q = "%" + search.Trim() + "%";

            DataTable dt = DbHelper.GetDataTable(@"
                SELECT c.ContributionID,
                       ISNULL(u.FullName, 'Rahul Sharma') AS BackerName,
                       UPPER(LEFT(ISNULL(u.FullName, 'RS'), 1)) +
                       UPPER(SUBSTRING(ISNULL(u.FullName, 'R S'), CHARINDEX(' ', ISNULL(u.FullName, 'R S') + ' ') + 1, 1)) AS Initials,
                       ISNULL(u.Email, 'backer@crowdbridge.in') AS Email,
                       ISNULL(p.Title, 'Rural Solar Electrification') AS ProjectTitle,
                       c.Amount,
                       CASE
                           WHEN c.Amount >= 20000 THEN 'Village Patron'
                           WHEN c.Amount >= 10000 THEN 'Solar Champion'
                           ELSE 'Early Supporter'
                       END AS TierName,
                       ISNULL(c.ContributionDate, GETDATE()) AS ContributionDate
                FROM Contributions c
                LEFT JOIN Users u ON c.UserID = u.UserID
                LEFT JOIN Projects p ON c.ProjectID = p.ProjectID
                WHERE ISNULL(u.FullName, '') LIKE @Q
                   OR ISNULL(u.Email, '') LIKE @Q
                   OR ISNULL(p.Title, '') LIKE @Q
                ORDER BY c.ContributionID DESC",
                new SqlParameter("@Q", q));

            lblCount.Text = dt.Rows.Count.ToString();
            gvPledges.DataSource = dt;
            gvPledges.DataBind();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadPledges(txtSearch.Text);
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPledges(txtSearch.Text);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadPledges("");
        }
    }
}