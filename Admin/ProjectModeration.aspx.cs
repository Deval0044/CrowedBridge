using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CrowedBridge.Admin
{
    public partial class ProjectModeration : Page
    {
        private string CurrentTab
        {
            get { return ViewState["ModTab"] != null ? ViewState["ModTab"].ToString() : "Pending"; }
            set { ViewState["ModTab"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlCreator.DataSource = DbHelper.GetDataTable("SELECT UserID, FullName + ' (' + Email + ')' AS Display FROM Users ORDER BY FullName");
                ddlCreator.DataTextField = "Display";
                ddlCreator.DataValueField = "UserID";
                ddlCreator.DataBind();
                BindProjects();
            }
        }

        private void BindProjects()
        {
            string sql = @"
                SELECT p.ProjectID, p.Title, p.Location, p.TargetAmount, p.RaisedAmount, p.Status, p.CreatedAt,
                       ISNULL(c.CategoryName, 'Community') AS CategoryName,
                       ISNULL(u.FullName, 'CrowdBridge Creator') AS CreatorName
                FROM Projects p
                LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
                LEFT JOIN Users u ON p.UserID = u.UserID
                WHERE (@S = 'Approved' AND p.Status IN ('Approved', 'Funded'))
                   OR (@S <> 'Approved' AND p.Status = @S)
                ORDER BY p.ProjectID DESC";

            DataTable dt = DbHelper.GetDataTable(sql, new SqlParameter("@S", CurrentTab));
            gvModeration.DataSource = dt;
            gvModeration.DataBind();

            lblModCount.Text = $"Showing {dt.Rows.Count} {CurrentTab.ToLower()} projects";
            btnTabPending.CssClass = CurrentTab == "Pending" ? "tab-btn active" : "tab-btn";
            btnTabLive.CssClass = CurrentTab == "Approved" ? "tab-btn active" : "tab-btn";
            btnTabRejected.CssClass = CurrentTab == "Rejected" ? "tab-btn active" : "tab-btn";
        }

        protected void Tab_Click(object sender, EventArgs e)
        {
            CurrentTab = ((Button)sender).CommandArgument;
            gvModeration.PageIndex = 0;
            BindProjects();
        }

        protected void btnSaveProject_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text)) return;
            decimal goal = 100000;
            decimal.TryParse(txtGoal.Text.Trim(), out goal);
            int creatorId = Convert.ToInt32(ddlCreator.SelectedValue);
            object catId = DbHelper.ExecuteScalar("SELECT TOP 1 CategoryID FROM Categories");

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO Projects (UserID, CategoryID, Title, Description, Location, TargetAmount, RaisedAmount, Status, ImageUrl, CreatedAt)
                VALUES (@U, @C, @T, @D, @L, @G, 0, 'Pending', 'Images/1.jpg', GETDATE())",
                new SqlParameter("@U", creatorId),
                new SqlParameter("@C", catId ?? 1),
                new SqlParameter("@T", txtTitle.Text.Trim()),
                new SqlParameter("@D", "Community initiative launched via Admin Console."),
                new SqlParameter("@L", string.IsNullOrWhiteSpace(txtLocation.Text) ? "Ahmedabad" : txtLocation.Text.Trim()),
                new SqlParameter("@G", goal));

            txtTitle.Text = "";
            txtGoal.Text = "";
            CurrentTab = "Pending";
            BindProjects();
        }

        protected void gvModeration_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int pid = Convert.ToInt32(e.CommandArgument);
            string newStatus = e.CommandName == "ApproveProj" ? "Approved" : "Rejected";

            DbHelper.ExecuteNonQuery("UPDATE Projects SET Status = @S WHERE ProjectID = @ID",
                new SqlParameter("@S", newStatus),
                new SqlParameter("@ID", pid));

            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (NULL, @A, GETDATE())",
                new SqlParameter("@A", "Campaign #" + pid + " marked as " + newStatus));

            BindProjects();
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (gvModeration.PageIndex > 0) { gvModeration.PageIndex--; BindProjects(); }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            gvModeration.PageIndex++;
            BindProjects();
        }
    }
}