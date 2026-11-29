using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace CrowedBridge.Backers
{
    public partial class UserProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureProfileColumns();
                LoadProfileAndHistory("");
            }
        }

        private void EnsureProfileColumns()
        {
            DbHelper.ExecuteNonQuery(@"
                IF COL_LENGTH('Users', 'AvatarUrl') IS NULL
                    ALTER TABLE Users ADD AvatarUrl NVARCHAR(250) NULL;
                IF COL_LENGTH('Users', 'Bio') IS NULL
                    ALTER TABLE Users ADD Bio NVARCHAR(250) NULL;");
        }

        private void LoadProfileAndHistory(string search)
        {
            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;

            DataTable dtUser = DbHelper.GetDataTable("SELECT FullName, Bio, AvatarUrl FROM Users WHERE UserID = @ID",
                new SqlParameter("@ID", uid));

            if (dtUser.Rows.Count > 0)
            {
                lblProfileName.Text = dtUser.Rows[0]["FullName"].ToString();
                lblProfileBio.Text = dtUser.Rows[0]["Bio"] != DBNull.Value && !string.IsNullOrEmpty(dtUser.Rows[0]["Bio"].ToString())
                    ? dtUser.Rows[0]["Bio"].ToString()
                    : "Philanthropist & Community Supporter";

                if (dtUser.Rows[0]["AvatarUrl"] != DBNull.Value && !string.IsNullOrEmpty(dtUser.Rows[0]["AvatarUrl"].ToString()))
                    imgUserAvatar.ImageUrl = "../" + dtUser.Rows[0]["AvatarUrl"].ToString().TrimStart('/');
            }

            DataTable dtHistory = DbHelper.GetDataTable(@"
                SELECT c.ContributionID, c.Amount, c.ContributionDate,
                       ISNULL(p.Title, 'Community Project') AS ProjectTitle,
                       ISNULL(p.ImageUrl, 'Images/1.jpg') AS ImageUrl
                FROM Contributions c
                LEFT JOIN Projects p ON c.ProjectID = p.ProjectID
                WHERE c.UserID = @UID AND ISNULL(p.Title, '') LIKE @Q
                ORDER BY c.ContributionID DESC",
                new SqlParameter("@UID", uid),
                new SqlParameter("@Q", "%" + search + "%"));

            decimal total = 0;
            foreach (DataRow r in dtHistory.Rows) total += Convert.ToDecimal(r["Amount"]);

            lblTotalPledges.Text = dtHistory.Rows.Count.ToString();
            lblTotalContributed.Text = total.ToString("N0");

            gvHistory.DataSource = dtHistory;
            gvHistory.DataBind();
        }

        protected void btnSearchPledges_Click(object sender, EventArgs e)
        {
            LoadProfileAndHistory(txtSearchPledges.Text.Trim());
        }
    }
}