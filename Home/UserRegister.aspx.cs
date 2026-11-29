using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Home
{
    public partial class UserRegister : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string pass = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(pass))
                return;

            // Safely convert Role dropdown whether Value is "1"/"2"/"3" or "Admin"/"Creator"/"Backer"
            string rawRole = ddlRole.SelectedValue.Trim();
            int roleId = 3; // Default to Backer
            if (!int.TryParse(rawRole, out roleId))
            {
                if (rawRole.Equals("Admin", StringComparison.OrdinalIgnoreCase)) roleId = 1;
                else if (rawRole.Equals("Creator", StringComparison.OrdinalIgnoreCase)) roleId = 2;
                else roleId = 3;
            }

            // Ensure Roles exist so Foreign Key constraint never fails
            DbHelper.ExecuteNonQuery(@"
                IF NOT EXISTS (SELECT 1 FROM Roles)
                    INSERT INTO Roles (RoleName) VALUES ('Admin'), ('Creator'), ('Backer');");

            // Check if Email already exists in Users to prevent UNIQUE KEY SqlException
            DataTable dtExisting = DbHelper.GetDataTable(
                "SELECT UserID, FullName, RoleID FROM Users WHERE Email = @Email",
                new SqlParameter("@Email", email));

            if (dtExisting.Rows.Count > 0)
            {
                int existingUid = Convert.ToInt32(dtExisting.Rows[0]["UserID"]);
                int existingRole = Convert.ToInt32(dtExisting.Rows[0]["RoleID"]);

                // If an existing Backer (3) registers as Creator (2), upgrade their role and sign them in
                if (existingRole == 3 && roleId == 2)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE Users SET RoleID = 2 WHERE UserID = @ID",
                        new SqlParameter("@ID", existingUid));

                    DbHelper.ExecuteNonQuery(@"
                        INSERT INTO ActivityLogs (UserID, Action, LogDate)
                        VALUES (@UID, @Act, GETDATE())",
                        new SqlParameter("@UID", existingUid),
                        new SqlParameter("@Act", "Upgraded Backer account to Creator: " + email));

                    Session["UserID"] = existingUid;
                    Session["UserName"] = dtExisting.Rows[0]["FullName"].ToString();
                    Session["UserEmail"] = email;
                    Session["RoleID"] = 2;
                    Session["UserRole"] = "Creator";

                    Response.Redirect("../Creator/Dashboard.aspx");
                    return;
                }

                // Otherwise notify cleanly without crashing
                ClientScript.RegisterStartupScript(this.GetType(), "dupEmail",
                    "alert('This email is already registered on CrowdBridge. Please Sign In instead.'); window.location='Login.aspx';", true);
                return;
            }

            // Insert new user into CrowdBridgeDB.mdf
            DbHelper.ExecuteNonQuery(@"
                INSERT INTO Users (FullName, Email, Mobile, PasswordHash, RoleID, CreatedAt)
                VALUES (@Name, @Email, @Mobile, @Pass, @RoleID, GETDATE())",
                new SqlParameter("@Name", name),
                new SqlParameter("@Email", email),
                new SqlParameter("@Mobile", mobile),
                new SqlParameter("@Pass", pass),
                new SqlParameter("@RoleID", roleId));

            // If Admin role (1) was chosen, also add to Admins table
            if (roleId == 1)
            {
                DbHelper.ExecuteNonQuery(@"
                    IF OBJECT_ID('dbo.Admins', 'U') IS NOT NULL
                        INSERT INTO Admins (FullName, Email, Role) VALUES (@Name, @Email, 'Super Admin');",
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Email", email));
            }

            // Log registration in ActivityLogs
            DbHelper.ExecuteNonQuery(@"
                INSERT INTO ActivityLogs (UserID, Action, LogDate)
                VALUES (NULL, @Act, GETDATE())",
                new SqlParameter("@Act", "New user registered: " + name + " (" + email + ")"));

            Response.Redirect("Login.aspx?registered=1");
        }
    }
}