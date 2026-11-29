using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Backers
{
    public partial class DownloadReceipt : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int cid = 1;
            int.TryParse(Request.QueryString["id"], out cid);

            DataTable dt = DbHelper.GetDataTable(@"
                SELECT TOP 1 c.ContributionID, c.Amount, c.ContributionDate,
                       ISNULL(u.FullName, 'Verified Backer') AS BackerName,
                       ISNULL(p.Title, 'CrowdBridge Campaign') AS ProjectTitle
                FROM Contributions c
                LEFT JOIN Users u ON c.UserID = u.UserID
                LEFT JOIN Projects p ON c.ProjectID = p.ProjectID
                WHERE c.ContributionID = @ID OR @ID = 0
                ORDER BY c.ContributionID DESC", new SqlParameter("@ID", cid));

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                lblReceiptNo.Text = "CB-2026-" + r["ContributionID"];
                lblBacker.Text = r["BackerName"].ToString();
                lblProject.Text = r["ProjectTitle"].ToString();
                lblDate.Text = Convert.ToDateTime(r["ContributionDate"]).ToString("dd MMM yyyy");
                lblAmount.Text = Convert.ToDecimal(r["Amount"]).ToString("N0");
            }
        }
    }
}