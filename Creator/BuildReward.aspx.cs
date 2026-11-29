using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CrowedBridge.Creator
{
    public partial class BuildReward : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureTableAndSeed();
                BindTiers();
            }
        }

        private void EnsureTableAndSeed()
        {
            DbHelper.ExecuteNonQuery(@"
                IF OBJECT_ID('dbo.RewardTiers', 'U') IS NULL
                BEGIN
                    CREATE TABLE RewardTiers (
                        TierID INT IDENTITY(1,1) PRIMARY KEY,
                        UserID INT NULL,
                        ProjectID INT NULL,
                        MinPledge DECIMAL(18,2) NOT NULL,
                        TierTitle NVARCHAR(150) NOT NULL,
                        Description NVARCHAR(500) NULL,
                        EstDelivery NVARCHAR(80) NULL
                    );
                    INSERT INTO RewardTiers (UserID, ProjectID, MinPledge, TierTitle, Description, EstDelivery)
                    VALUES
                    (1, 1, 2500, 'Supporter Pack', 'Get a digital shoutout, exclusive project updates, and a handwritten thank you note from the founders.', 'Dec 2026'),
                    (1, 1, 10000, 'Early Adopter Bundle', 'Everything in the Supporter Pack, plus the first generation physical product and an invitation to our launch event.', 'Feb 2027');
                END");
        }

        private void BindTiers()
        {
            DataTable dt = DbHelper.GetDataTable("SELECT TierID, MinPledge, TierTitle, Description, EstDelivery FROM RewardTiers ORDER BY MinPledge ASC");
            lblActiveCount.Text = dt.Rows.Count.ToString();
            rptTiers.DataSource = dt;
            rptTiers.DataBind();
        }

        protected void btnAddTier_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTierTitle.Text)) return;

            decimal minPledge = 1000;
            decimal.TryParse(txtMinPledge.Text.Trim(), out minPledge);
            int editId = Convert.ToInt32(hfEditTierID.Value);
            int uid = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;

            if (editId > 0)
            {
                DbHelper.ExecuteNonQuery(@"
                    UPDATE RewardTiers
                    SET MinPledge=@P, TierTitle=@T, Description=@D, EstDelivery=@E
                    WHERE TierID=@ID",
                    new SqlParameter("@P", minPledge),
                    new SqlParameter("@T", txtTierTitle.Text.Trim()),
                    new SqlParameter("@D", txtDescription.Text.Trim()),
                    new SqlParameter("@E", string.IsNullOrWhiteSpace(txtDelivery.Text) ? "Mar 2027" : txtDelivery.Text.Trim()),
                    new SqlParameter("@ID", editId));

                lblMsg.Text = "Reward tier updated!";
            }
            else
            {
                DbHelper.ExecuteNonQuery(@"
                    INSERT INTO RewardTiers (UserID, ProjectID, MinPledge, TierTitle, Description, EstDelivery)
                    VALUES (@U, 1, @P, @T, @D, @E)",
                    new SqlParameter("@U", uid),
                    new SqlParameter("@P", minPledge),
                    new SqlParameter("@T", txtTierTitle.Text.Trim()),
                    new SqlParameter("@D", txtDescription.Text.Trim()),
                    new SqlParameter("@E", string.IsNullOrWhiteSpace(txtDelivery.Text) ? "Mar 2027" : txtDelivery.Text.Trim()));

                lblMsg.Text = "New reward tier added!";
            }

            lblMsg.Visible = true;
            hfEditTierID.Value = "0";
            lblFormHeading.Text = "New Reward Tier";
            btnAddTier.Text = "+ Add Reward Tier";
            txtMinPledge.Text = "";
            txtTierTitle.Text = "";
            txtDescription.Text = "";
            txtDelivery.Text = "";
            BindTiers();
        }

        protected void rptTiers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int tierId = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "DeleteTier")
            {
                DbHelper.ExecuteNonQuery("DELETE FROM RewardTiers WHERE TierID = @ID", new SqlParameter("@ID", tierId));
                lblMsg.Text = "Reward tier deleted.";
                lblMsg.Visible = true;
                BindTiers();
            }
            else if (e.CommandName == "EditTier")
            {
                DataTable dt = DbHelper.GetDataTable("SELECT * FROM RewardTiers WHERE TierID = @ID", new SqlParameter("@ID", tierId));
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditTierID.Value = tierId.ToString();
                    txtMinPledge.Text = Convert.ToDecimal(r["MinPledge"]).ToString("0");
                    txtTierTitle.Text = r["TierTitle"].ToString();
                    txtDescription.Text = r["Description"].ToString();
                    txtDelivery.Text = r["EstDelivery"].ToString();
                    lblFormHeading.Text = "Edit Reward Tier";
                    btnAddTier.Text = "Save Tier Changes";
                }
            }
        }
    }
}