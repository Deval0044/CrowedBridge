using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Creator
{
    public partial class NewCampaning : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && ddlCategory != null)
            {
                ddlCategory.DataSource = DbHelper.GetDataTable("SELECT CategoryID, CategoryName FROM Categories");
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
        }

        protected void btnLaunch_Click(object sender, EventArgs e)
        {
            decimal targetAmt;
            if (string.IsNullOrWhiteSpace(txtTitle.Text) || !decimal.TryParse(txtTarget.Text.Trim(), out targetAmt) || targetAmt <= 0)
                return;

            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;
            int cid = ddlCategory != null && ddlCategory.Items.Count > 0 ? Convert.ToInt32(ddlCategory.SelectedValue) : 1;

            DbHelper.ExecuteNonQuery(@"INSERT INTO Projects (UserID, CategoryID, Title, Description, Location, TargetAmount, RaisedAmount, Status, ImageUrl, CreatedAt)
                                       VALUES (@UID, @CID, @T, @D, @L, @Amt, 0, 'Pending', 'Images/4.jpg', GETDATE())",
                new SqlParameter("@UID", uid),
                new SqlParameter("@CID", cid),
                new SqlParameter("@T", txtTitle.Text.Trim()),
                new SqlParameter("@D", txtDesc.Text.Trim()),
                new SqlParameter("@L", txtLocation.Text.Trim()),
                new SqlParameter("@Amt", targetAmt));

            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (@UID, @A, GETDATE())",
                new SqlParameter("@UID", uid),
                new SqlParameter("@A", "Submitted new campaign: " + txtTitle.Text.Trim()));

            Response.Redirect("Dashboard.aspx");
        }
    }
}