using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace CrowedBridge.Backers
{
    public partial class StartProject : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserName"] != null)
                    lblCreatorDisplay.Text = Session["UserName"].ToString();

                DataTable dtCat = DbHelper.GetDataTable("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName");
                if (dtCat.Rows.Count > 0)
                {
                    ddlCategory.DataSource = dtCat;
                    ddlCategory.DataTextField = "CategoryName";
                    ddlCategory.DataValueField = "CategoryID";
                    ddlCategory.DataBind();
                }
            }
        }

        protected void btnSubmitProject_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text)) return;

            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;
            int catId = ddlCategory.Items.Count > 0 ? Convert.ToInt32(ddlCategory.SelectedValue) : 1;
            decimal goal = 100000;
            decimal.TryParse(txtGoal.Text.Trim(), out goal);

            string imagePath = "Images/1.jpg";
            if (fuCover.HasFile)
            {
                string ext = Path.GetExtension(fuCover.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string folder = Server.MapPath("~/Images/Campaigns/");
                    if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                    string fileName = "camp_" + DateTime.Now.Ticks + ext;
                    fuCover.SaveAs(Path.Combine(folder, fileName));
                    imagePath = "Images/Campaigns/" + fileName;
                }
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO Projects (UserID, CategoryID, Title, Description, Location, TargetAmount, RaisedAmount, Status, ImageUrl, CreatedAt)
                VALUES (@U, @C, @T, @D, @L, @G, 0, 'Pending', @Img, GETDATE())",
                new SqlParameter("@U", uid),
                new SqlParameter("@C", catId),
                new SqlParameter("@T", txtTitle.Text.Trim()),
                new SqlParameter("@D", string.IsNullOrWhiteSpace(txtDescription.Text) ? "Grassroots community impact project." : txtDescription.Text.Trim()),
                new SqlParameter("@L", string.IsNullOrWhiteSpace(txtLocation.Text) ? "Ahmedabad" : txtLocation.Text.Trim()),
                new SqlParameter("@G", goal),
                new SqlParameter("@Img", imagePath));

            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (@U, @A, GETDATE())",
                new SqlParameter("@U", uid),
                new SqlParameter("@A", "Submitted new campaign: \"" + txtTitle.Text.Trim() + "\""));

            pnlSuccess.Visible = true;
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtGoal.Text = "";
        }
    }
}