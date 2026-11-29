using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace CrowedBridge.Creator
{
    public partial class EditCampaign : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadCampaignDetails();
            }
        }

        private void LoadCategories()
        {
            DataTable dtCat = DbHelper.GetDataTable("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName");
            if (dtCat.Rows.Count > 0)
            {
                ddlCategory.DataSource = dtCat;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
        }

        private int GetCampaignId()
        {
            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int pid))
                return pid;
            return 1;
        }

        private void LoadCampaignDetails()
        {
            int pid = GetCampaignId();
            DataTable dt = DbHelper.GetDataTable("SELECT * FROM Projects WHERE ProjectID = @ID", new SqlParameter("@ID", pid));

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                txtTitle.Text = r["Title"].ToString();
                txtLocation.Text = r["Location"] != DBNull.Value ? r["Location"].ToString() : "Ahmedabad";
                txtGoal.Text = Convert.ToDecimal(r["TargetAmount"]).ToString("0");
                txtPitch.Text = r["Description"] != DBNull.Value ? r["Description"].ToString() : "";

                string status = r["Status"] != DBNull.Value ? r["Status"].ToString() : "Approved";
                lblCurrentStatus.Text = status;
                if (ddlStatus.Items.FindByValue(status) != null)
                    ddlStatus.SelectedValue = status;

                if (r["CategoryID"] != DBNull.Value && ddlCategory.Items.FindByValue(r["CategoryID"].ToString()) != null)
                    ddlCategory.SelectedValue = r["CategoryID"].ToString();

                if (r["ImageUrl"] != DBNull.Value && !string.IsNullOrEmpty(r["ImageUrl"].ToString()))
                    imgCurrentBanner.ImageUrl = "../" + r["ImageUrl"].ToString().TrimStart('/');
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text)) return;

            int pid = GetCampaignId();
            int catId = ddlCategory.Items.Count > 0 ? Convert.ToInt32(ddlCategory.SelectedValue) : 1;
            decimal goal = 100000;
            decimal.TryParse(txtGoal.Text.Trim(), out goal);

            string newImgPath = null;
            if (fuBanner.HasFile)
            {
                string ext = Path.GetExtension(fuBanner.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string folder = Server.MapPath("~/Images/Campaigns/");
                    if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                    string fileName = "camp_" + pid + "_" + DateTime.Now.Ticks + ext;
                    fuBanner.SaveAs(Path.Combine(folder, fileName));
                    newImgPath = "Images/Campaigns/" + fileName;
                    imgCurrentBanner.ImageUrl = "../" + newImgPath;
                }
            }

            if (newImgPath != null)
            {
                DbHelper.ExecuteNonQuery(@"
                    UPDATE Projects
                    SET Title=@T, CategoryID=@C, Location=@L, TargetAmount=@G, Description=@D, Status=@S, ImageUrl=@Img
                    WHERE ProjectID=@ID",
                    new SqlParameter("@T", txtTitle.Text.Trim()),
                    new SqlParameter("@C", catId),
                    new SqlParameter("@L", txtLocation.Text.Trim()),
                    new SqlParameter("@G", goal),
                    new SqlParameter("@D", txtPitch.Text.Trim()),
                    new SqlParameter("@S", ddlStatus.SelectedValue),
                    new SqlParameter("@Img", newImgPath),
                    new SqlParameter("@ID", pid));
            }
            else
            {
                DbHelper.ExecuteNonQuery(@"
                    UPDATE Projects
                    SET Title=@T, CategoryID=@C, Location=@L, TargetAmount=@G, Description=@D, Status=@S
                    WHERE ProjectID=@ID",
                    new SqlParameter("@T", txtTitle.Text.Trim()),
                    new SqlParameter("@C", catId),
                    new SqlParameter("@L", txtLocation.Text.Trim()),
                    new SqlParameter("@G", goal),
                    new SqlParameter("@D", txtPitch.Text.Trim()),
                    new SqlParameter("@S", ddlStatus.SelectedValue),
                    new SqlParameter("@ID", pid));
            }

            lblCurrentStatus.Text = ddlStatus.SelectedValue;
            lblMsg.Text = "Campaign updated successfully!";
            lblMsg.Visible = true;
        }
    }
}