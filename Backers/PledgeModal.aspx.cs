using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Backers
{
    public partial class PledgeModal : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int pid = GetProjectId();
                DataTable dt = DbHelper.GetDataTable("SELECT Title FROM Projects WHERE ProjectID=@ID", new SqlParameter("@ID", pid));
                if (dt.Rows.Count > 0)
                    lblProjectTitle.Text = dt.Rows[0]["Title"].ToString();
            }
        }

        private int GetProjectId()
        {
            int id;
            return int.TryParse(Request.QueryString["id"], out id) ? id : 1;
        }

        protected void btnConfirmPledge_Click(object sender, EventArgs e)
        {
            decimal amt;
            if (!decimal.TryParse(txtAmount.Text.Trim(), out amt) || amt <= 0) return;

            int pid = GetProjectId();
            object uid = Session["UserID"] != null ? (object)Convert.ToInt32(Session["UserID"]) : DBNull.Value;

            DbHelper.ExecuteNonQuery("INSERT INTO Contributions (ProjectID, UserID, Amount, PaymentStatus, ContributionDate) VALUES (@PID, @UID, @Amt, 'Completed', GETDATE())",
                new SqlParameter("@PID", pid), new SqlParameter("@UID", uid), new SqlParameter("@Amt", amt));

            DbHelper.ExecuteNonQuery("UPDATE Projects SET RaisedAmount = ISNULL(RaisedAmount,0) + @Amt WHERE ProjectID=@PID",
                new SqlParameter("@Amt", amt), new SqlParameter("@PID", pid));

            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (@UID, @Act, GETDATE())",
                new SqlParameter("@UID", uid), new SqlParameter("@Act", "Pledged ₹" + amt.ToString("N0") + " via " + ddlMethod.SelectedValue));

            Response.Redirect("PledgeSuccess.aspx?amt=" + amt.ToString("N0"));
        }
    }
}