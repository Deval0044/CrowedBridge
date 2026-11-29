using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace CrowedBridge.Creator
{
    public partial class CreateCampaign : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataTable dtCat = DbHelper.GetDataTable("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName");
                if (dtCat.Rows.Count > 0)
                {
                    ddlCategory.DataSource = dtCat;
                    ddlCategory.DataTextField = "CategoryName";
                    ddlCategory.DataValueField = "CategoryID";
                    ddlCategory.DataBind();
                }

                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int pid))
                {
                    lblHeading.Text = "Edit Campaign";
                    DataTable dt = DbHelper.GetDataTable("SELECT * FROM Projects WHERE ProjectID = @ID", new SqlParameter("@ID", pid));
                    if (dt.Rows.Count > 0)
                    {
                        txtTitle.Text = dt.Rows[0]["Title"].ToString();
                        txtGoal.Text = Convert.ToDecimal(dt.Rows[0]["TargetAmount"]).ToString("0");
                        txtPitch.Text = dt.Rows[0]["Description"].ToString();
                        if (ddlCategory.Items.FindByValue(dt.Rows[0]["CategoryID"].ToString()) != null)
                            ddlCategory.SelectedValue = dt.Rows[0]["CategoryID"].ToString();
                    }
                }
            }
        }

        private void SaveCampaign(string status)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text)) return;

            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;
            int catId = ddlCategory.Items.Count > 0 ? Convert.ToInt32(ddlCategory.SelectedValue) : 1;
            decimal goal = 100000;
            decimal.TryParse(txtGoal.Text.Trim(), out goal);

            string imgPath = "Images/1.jpg";
            if (fuBanner.HasFile)
            {
                string ext = Path.GetExtension(fuBanner.FileName).ToLower();
                string folder = Server.MapPath("~/Images/Campaigns/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                string fileName = "camp_" + DateTime.Now.Ticks + ext;
                fuBanner.SaveAs(Path.Combine(folder, fileName));
                imgPath = "Images/Campaigns/" + fileName;
            }

            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int editId))
            {
                DbHelper.ExecuteNonQuery(@"
                    UPDATE Projects SET Title=@T, CategoryID=@C, TargetAmount=@G, Description=@D, Status=@S
                    WHERE ProjectID=@ID",
                    new SqlParameter("@T", txtTitle.Text.Trim()),
                    new SqlParameter("@C", catId),
                    new SqlParameter("@G", goal),
                    new SqlParameter("@D", txtPitch.Text.Trim()),
                    new SqlParameter("@S", status),
                    new SqlParameter("@ID", editId));
            }
            else
            {
                DbHelper.ExecuteNonQuery(@"
                    INSERT INTO Projects (UserID, CategoryID, Title, Description, Location, TargetAmount, RaisedAmount, Status, ImageUrl, CreatedAt)
                    VALUES (@U, @C, @T, @D, 'Ahmedabad', @G, 0, @S, @Img, GETDATE())",
                    new SqlParameter("@U", uid),
                    new SqlParameter("@C", catId),
                    new SqlParameter("@T", txtTitle.Text.Trim()),
                    new SqlParameter("@D", txtPitch.Text.Trim()),
                    new SqlParameter("@G", goal),
                    new SqlParameter("@S", status),
                    new SqlParameter("@Img", imgPath));
            }

            Response.Redirect("Dashboard.aspx");
        }

        protected void btnDraft_Click(object sender, EventArgs e) => SaveCampaign("Draft");
        protected void btnSubmit_Click(object sender, EventArgs e) => SaveCampaign("Pending");
    }
}