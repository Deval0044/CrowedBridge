using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Admin
{
    public partial class AdminDashbord : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats(5);
            }
        }

        private void LoadDashboardStats(int topCount)
        {
            decimal totalVol = Convert.ToDecimal(DbHelper.ExecuteScalar("SELECT ISNULL(SUM(RaisedAmount), 0) FROM Projects"));
            lblTotalVolume.Text = totalVol.ToString("N0");

            lblTotalProjects.Text = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Projects")).ToString("N0");
            lblPendingCount.Text = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Projects WHERE Status = 'Pending'")).ToString();
            lblTotalUsers.Text = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Users")).ToString("N0");

            DataTable dtLogs = DbHelper.GetDataTable($@"
                SELECT TOP {topCount} ISNULL(u.FullName, 'Admin') AS ActorName, a.Action, a.LogDate
                FROM ActivityLogs a
                LEFT JOIN Users u ON a.UserID = u.UserID
                ORDER BY a.LogID DESC");

            rptActivity.DataSource = dtLogs;
            rptActivity.DataBind();
        }

        protected void btnViewAll_Click(object sender, EventArgs e)
        {
            LoadDashboardStats(30);
        }

        protected void btnAddAdmin_Click(object sender, EventArgs e)
        {
            string name = txtAdminName.Text.Trim();
            string email = txtAdminEmail.Text.Trim();
            string role = ddlAdminRole.SelectedValue;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email)) return;

            DbHelper.ExecuteNonQuery("INSERT INTO Admins (FullName, Email, Role) VALUES (@N, @E, @R)",
                new SqlParameter("@N", name),
                new SqlParameter("@E", email),
                new SqlParameter("@R", role));

            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (NULL, @A, GETDATE())",
                new SqlParameter("@A", "Added admin: " + name + " [" + role + "]"));

            txtAdminName.Text = "";
            txtAdminEmail.Text = "";
            lblAdminMsg.Text = "Admin member added!";
            LoadDashboardStats(5);
        }

        protected void btnExportQuick_Click(object sender, EventArgs e)
        {
            DataTable dt = DbHelper.GetDataTable("SELECT ProjectID, Title, Location, RaisedAmount, TargetAmount, Status FROM Projects");
            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=CrowdBridge_Overview.csv");
            Response.Write("ProjectID,Title,Location,RaisedAmount,TargetAmount,Status\n");
            foreach (DataRow r in dt.Rows)
                Response.Write(string.Format("{0},\"{1}\",\"{2}\",{3},{4},{5}\n", r["ProjectID"], r["Title"], r["Location"], r["RaisedAmount"], r["TargetAmount"], r["Status"]));
            Response.End();
        }
    }
}