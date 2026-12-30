using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Home
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string pass = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(pass))
                return;

            // 1. Check Admins table first (if separate Admins table exists)
            DataTable dtAdmin = DbHelper.GetDataTable(@"
                IF OBJECT_ID('dbo.Admins', 'U') IS NOT NULL
                    SELECT TOP 1 AdminID, FullName, Email FROM Admins WHERE LOWER(Email) = LOWER(@E)
                ELSE
                    SELECT TOP 0 1 AS AdminID, '' AS FullName, '' AS Email",
                new SqlParameter("@E", email));

            // 2. Query unified Users table (Backers, Creators, and Admins)
            DataTable dtUser = DbHelper.GetDataTable(@"
                SELECT TOP 1 UserID, FullName, Email, RoleID, PasswordHash
                FROM Users
                WHERE LOWER(Email) = LOWER(@E) AND PasswordHash = @P",
                new SqlParameter("@E", email),
                new SqlParameter("@P", pass));

            if (dtUser.Rows.Count > 0)
            {
                DataRow r = dtUser.Rows[0];
                int uid = Convert.ToInt32(r["UserID"]);
                int roleId = r["RoleID"] != DBNull.Value ? Convert.ToInt32(r["RoleID"]) : 3;
                string fullName = r["FullName"].ToString();

                // Populate all Session keys used across Admin, Creator, and Backer portals
                Session["UserID"] = uid;
                Session["UserName"] = fullName;
                Session["UserEmail"] = r["Email"].ToString();
                Session["RoleID"] = roleId;

                if (roleId == 1)
                {
                    Session["AdminID"] = uid;
                    Session["UserRole"] = "Admin";
                    Response.Redirect("../Admin/AdminDashbord.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else if (roleId == 2)
                {
                    Session["CreatorID"] = uid;
                    Session["UserRole"] = "Creator";
                    Response.Redirect("../Creator/Dashboard.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    Session["BackerID"] = uid;
                    Session["UserRole"] = "Backer";
                    Response.Redirect("../Backers/AuthenticatedHomepage.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                return;
            }

            // Invalid credentials alert
            ClientScript.RegisterStartupScript(this.GetType(), "badLogin",
                "alert('Invalid Email or Password. Please check your credentials and try again.');", true);
        }
    }
}