using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CrowedBridge.Admin
{
    public partial class UserDirectory : Page
    {
        private string CurrentRoleFilter
        {
            get { return ViewState["RoleFilter"] != null ? ViewState["RoleFilter"].ToString() : "ALL"; }
            set { ViewState["RoleFilter"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindGrid();
        }

        private DataTable FetchUsers()
        {
            string query = @"
                SELECT u.UserID, u.FullName, u.Email, u.Mobile, u.RoleID, u.CreatedAt,
                       ISNULL((SELECT SUM(Amount) FROM Contributions c WHERE c.UserID = u.UserID), 0) AS TotalPledges
                FROM Users u
                WHERE (@Role = 'ALL' OR CAST(u.RoleID AS NVARCHAR(10)) = @Role)
                  AND (u.FullName LIKE @Q OR u.Email LIKE @Q)
                ORDER BY u.UserID DESC";

            return DbHelper.GetDataTable(query,
                new SqlParameter("@Role", CurrentRoleFilter),
                new SqlParameter("@Q", "%" + txtSearch.Text.Trim() + "%"));
        }

        private void BindGrid()
        {
            DataTable dt = FetchUsers();
            gvUsers.DataSource = dt;
            gvUsers.DataBind();

            int total = dt.Rows.Count;
            int start = total == 0 ? 0 : (gvUsers.PageIndex * gvUsers.PageSize) + 1;
            int end = Math.Min(total, (gvUsers.PageIndex + 1) * gvUsers.PageSize);
            lblPagingInfo.Text = $"Showing {start} to {end} of {total} entries";

            btnFilterAll.CssClass = CurrentRoleFilter == "ALL" ? "pill-tab active" : "pill-tab";
            btnFilterBackers.CssClass = CurrentRoleFilter == "3" ? "pill-tab active" : "pill-tab";
            btnFilterCreators.CssClass = CurrentRoleFilter == "2" ? "pill-tab active" : "pill-tab";
        }

        public string GetInitials(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return "CB";
            string[] parts = name.Trim().Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 1) return parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();
            return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
        }

        public string GetRoleName(int roleId)
        {
            if (roleId == 1) return "Admin";
            if (roleId == 2) return "Creator";
            return "Backer";
        }

        public string GetRoleClass(int roleId)
        {
            if (roleId == 1) return "role-admin";
            if (roleId == 2) return "role-creator";
            return "role-backer";
        }

        protected void Filter_Click(object sender, EventArgs e)
        {
            CurrentRoleFilter = ((Button)sender).CommandArgument;
            gvUsers.PageIndex = 0;
            BindGrid();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvUsers.PageIndex = 0;
            BindGrid();
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (gvUsers.PageIndex > 0)
            {
                gvUsers.PageIndex--;
                BindGrid();
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            gvUsers.PageIndex++;
            BindGrid();
        }

        protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsers.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnCreateUser_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNewName.Text) || string.IsNullOrWhiteSpace(txtNewEmail.Text)) return;

            DbHelper.ExecuteNonQuery("INSERT INTO Users (FullName, Email, Mobile, PasswordHash, RoleID, CreatedAt) VALUES (@N, @E, @M, 'Pass@123', @R, GETDATE())",
                new SqlParameter("@N", txtNewName.Text.Trim()),
                new SqlParameter("@E", txtNewEmail.Text.Trim()),
                new SqlParameter("@M", txtNewMobile.Text.Trim()),
                new SqlParameter("@R", Convert.ToInt32(ddlNewRole.SelectedValue)));

            txtNewName.Text = "";
            txtNewEmail.Text = "";
            txtNewMobile.Text = "";
            BindGrid();
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            BindGrid();
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            string name = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditName")).Text.Trim();
            string email = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditEmail")).Text.Trim();
            int roleId = Convert.ToInt32(((DropDownList)gvUsers.Rows[e.RowIndex].FindControl("ddlEditRole")).SelectedValue);

            DbHelper.ExecuteNonQuery("UPDATE Users SET FullName=@N, Email=@E, RoleID=@R WHERE UserID=@ID",
                new SqlParameter("@N", name),
                new SqlParameter("@E", email),
                new SqlParameter("@R", roleId),
                new SqlParameter("@ID", id));

            gvUsers.EditIndex = -1;
            BindGrid();
        }

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

            DbHelper.ExecuteNonQuery("DELETE FROM Contributions WHERE UserID = @ID", new SqlParameter("@ID", userId));
            DbHelper.ExecuteNonQuery("DELETE FROM Comments WHERE UserID = @ID", new SqlParameter("@ID", userId));
            DbHelper.ExecuteNonQuery("DELETE FROM ActivityLogs WHERE UserID = @ID", new SqlParameter("@ID", userId));

            DbHelper.ExecuteNonQuery("DELETE FROM Contributions WHERE ProjectID IN (SELECT ProjectID FROM Projects WHERE UserID = @ID)", new SqlParameter("@ID", userId));
            DbHelper.ExecuteNonQuery("DELETE FROM Comments WHERE ProjectID IN (SELECT ProjectID FROM Projects WHERE UserID = @ID)", new SqlParameter("@ID", userId));
            DbHelper.ExecuteNonQuery("DELETE FROM Projects WHERE UserID = @ID", new SqlParameter("@ID", userId));

            DbHelper.ExecuteNonQuery("DELETE FROM Users WHERE UserID = @ID", new SqlParameter("@ID", userId));

            BindGrid();
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            DataTable dt = FetchUsers();
            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=CrowdBridge_Users.csv");
            Response.Write("UserID,FullName,Email,Role,JoinedDate,TotalPledges\n");
            foreach (DataRow r in dt.Rows)
            {
                Response.Write(string.Format("{0},\"{1}\",\"{2}\",{3},{4},{5}\n",
                    r["UserID"], r["FullName"], r["Email"],
                    GetRoleName(Convert.ToInt32(r["RoleID"])),
                    r["CreatedAt"] != DBNull.Value ? Convert.ToDateTime(r["CreatedAt"]).ToString("yyyy-MM-dd") : "",
                    r["TotalPledges"]));
            }
            Response.End();
        }
    }
}