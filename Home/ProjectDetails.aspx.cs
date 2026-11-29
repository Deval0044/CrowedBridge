using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Home
{
    public partial class ProjectDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int pid = GetProjectId();
                LoadProject(pid);
                LoadComments(pid);
            }
        }

        private int GetProjectId()
        {
            int id;
            if (int.TryParse(Request.QueryString["id"], out id) && id > 0)
                return id;

            object firstId = DbHelper.ExecuteScalar("SELECT TOP 1 ProjectID FROM Projects ORDER BY ProjectID ASC");
            return firstId != null && firstId != DBNull.Value ? Convert.ToInt32(firstId) : 1;
        }

        private void LoadProject(int pid)
        {
            DataTable dt = DbHelper.GetDataTable(@"
                SELECT p.ProjectID, p.Title, p.Description, p.Location, p.TargetAmount, p.RaisedAmount, p.ImageUrl,
                       ISNULL(c.CategoryName, 'Community') AS CategoryName,
                       ISNULL(u.FullName, 'CrowdBridge Creator') AS CreatorName
                FROM Projects p
                LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
                LEFT JOIN Users u ON p.UserID = u.UserID
                WHERE p.ProjectID = @ID", new SqlParameter("@ID", pid));

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                lblTitle.Text = r["Title"].ToString();
                lblCategory.Text = r["CategoryName"].ToString();
                lblCreator.Text = r["CreatorName"].ToString();
                lblLocation.Text = r["Location"].ToString();
                lblDescription.Text = r["Description"].ToString();

                decimal raised = Convert.ToDecimal(r["RaisedAmount"]);
                decimal target = Convert.ToDecimal(r["TargetAmount"]);
                int pct = target > 0 ? (int)Math.Min(100, Math.Round((raised / target) * 100)) : 0;

                lblRaised.Text = raised.ToString("N0");
                lblTarget.Text = target.ToString("N0");
                lblPercent.Text = pct.ToString();
                divProgress.Style["width"] = pct + "%";

                string img = r["ImageUrl"].ToString();
                imgBanner.ImageUrl = img.StartsWith("~") || img.StartsWith("..") ? img : "../" + img.TrimStart('/');

                // Budget Breakup
                lblB1.Text = (target * 0.50m).ToString("N0");
                lblB2.Text = (target * 0.25m).ToString("N0");
                lblB3.Text = (target * 0.15m).ToString("N0");
                lblB4.Text = (target * 0.10m).ToString("N0");

                lnkBackProject.NavigateUrl = "../Backers/PledgeModal.aspx?id=" + pid;
            }
        }

        private void LoadComments(int pid)
        {
            DataTable dtComm = DbHelper.GetDataTable(@"
                SELECT ISNULL(u.FullName, 'Verified Backer') AS FullName, c.CommentText
                FROM Comments c
                LEFT JOIN Users u ON c.UserID = u.UserID
                WHERE c.ProjectID = @ID
                ORDER BY c.CommentID DESC", new SqlParameter("@ID", pid));

            lblCommentCount.Text = dtComm.Rows.Count.ToString();
            rptComments.DataSource = dtComm;
            rptComments.DataBind();
        }

        protected void btnPostComment_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNewComment.Text)) return;

            int pid = GetProjectId();
            object uid = Session["UserID"] != null ? (object)Convert.ToInt32(Session["UserID"]) : DBNull.Value;

            DbHelper.ExecuteNonQuery("INSERT INTO Comments (ProjectID, UserID, CommentText) VALUES (@PID, @UID, @Txt)",
                new SqlParameter("@PID", pid),
                new SqlParameter("@UID", uid),
                new SqlParameter("@Txt", txtNewComment.Text.Trim()));

            txtNewComment.Text = "";
            LoadComments(pid);
        }
    }
}