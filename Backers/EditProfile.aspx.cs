using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace CrowedBridge.Backers
{
    public partial class EditProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureProfileColumns();
                LoadCurrentUser();
            }
        }

        private void EnsureProfileColumns()
        {
            DbHelper.ExecuteNonQuery(@"
                IF COL_LENGTH('Users', 'AvatarUrl') IS NULL
                    ALTER TABLE Users ADD AvatarUrl NVARCHAR(250) NULL;
                IF COL_LENGTH('Users', 'ShippingAddress') IS NULL
                    ALTER TABLE Users ADD ShippingAddress NVARCHAR(500) NULL;");
        }

        private void LoadCurrentUser()
        {
            if (Session["UserID"] == null) return;
            int uid = Convert.ToInt32(Session["UserID"]);

            DataTable dt = DbHelper.GetDataTable("SELECT FullName, Email, Mobile, AvatarUrl, ShippingAddress FROM Users WHERE UserID = @ID",
                new SqlParameter("@ID", uid));

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                txtName.Text = r["FullName"].ToString();
                txtEmail.Text = r["Email"].ToString();
                txtMobile.Text = r["Mobile"].ToString();
                txtAddress.Text = r["ShippingAddress"] != DBNull.Value ? r["ShippingAddress"].ToString() : "";

                if (r["AvatarUrl"] != DBNull.Value && !string.IsNullOrEmpty(r["AvatarUrl"].ToString()))
                    imgAvatarPreview.ImageUrl = "../" + r["AvatarUrl"].ToString().TrimStart('/');
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) return;
            int uid = Convert.ToInt32(Session["UserID"]);
            string savedAvatarPath = null;

            if (fuAvatar.HasFile)
            {
                string ext = Path.GetExtension(fuAvatar.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".gif" || ext == ".webp")
                {
                    string folder = Server.MapPath("~/Images/Avatars/");
                    if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

                    string fileName = "user_" + uid + "_" + DateTime.Now.Ticks + ext;
                    fuAvatar.SaveAs(Path.Combine(folder, fileName));
                    savedAvatarPath = "Images/Avatars/" + fileName;
                    imgAvatarPreview.ImageUrl = "../" + savedAvatarPath;
                }
            }

            if (savedAvatarPath != null)
            {
                DbHelper.ExecuteNonQuery("UPDATE Users SET FullName=@N, Mobile=@M, ShippingAddress=@Addr, AvatarUrl=@A WHERE UserID=@ID",
                    new SqlParameter("@N", txtName.Text.Trim()),
                    new SqlParameter("@M", txtMobile.Text.Trim()),
                    new SqlParameter("@Addr", txtAddress.Text.Trim()),
                    new SqlParameter("@A", savedAvatarPath),
                    new SqlParameter("@ID", uid));
            }
            else
            {
                DbHelper.ExecuteNonQuery("UPDATE Users SET FullName=@N, Mobile=@M, ShippingAddress=@Addr WHERE UserID=@ID",
                    new SqlParameter("@N", txtName.Text.Trim()),
                    new SqlParameter("@M", txtMobile.Text.Trim()),
                    new SqlParameter("@Addr", txtAddress.Text.Trim()),
                    new SqlParameter("@ID", uid));
            }

            Session["UserName"] = txtName.Text.Trim();
            lblMsg.Text = "Profile and shipping details saved successfully!";
            lblMsg.Visible = true;
        }
    }
}   