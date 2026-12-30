using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CrowedBridge.Admin
{
    public partial class KYCVerification : Page
    {
        public int SelectedUserId
        {
            get { return ViewState["KycUser"] != null ? Convert.ToInt32(ViewState["KycUser"]) : 0; }
            set { ViewState["KycUser"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureKycColumn();
                BindPendingQueue();
            }
        }

        private void EnsureKycColumn()
        {
            DbHelper.ExecuteNonQuery(@"
                IF COL_LENGTH('Users', 'KYCStatus') IS NULL
                    ALTER TABLE Users ADD KYCStatus NVARCHAR(20) NOT NULL DEFAULT 'Pending';");
        }

        protected void txtSearchCreator_TextChanged(object sender, EventArgs e)
        {
            SelectedUserId = 0;
            BindPendingQueue();
        }

        private void BindPendingQueue()
        {
            string q = "%" + txtSearchCreator.Text.Trim() + "%";
            DataTable dt = DbHelper.GetDataTable(@"
                SELECT UserID, FullName, Email, Mobile
                FROM Users
                WHERE ISNULL(KYCStatus, 'Pending') = 'Pending'
                  AND (FullName LIKE @Q OR Email LIKE @Q)
                ORDER BY UserID DESC", new SqlParameter("@Q", q));

            lblPendingBadge.Text = dt.Rows.Count.ToString();
            rptCreators.DataSource = dt;
            rptCreators.DataBind();

            if (dt.Rows.Count > 0)
            {
                if (SelectedUserId == 0 || dt.Select("UserID = " + SelectedUserId).Length == 0)
                    SelectedUserId = Convert.ToInt32(dt.Rows[0]["UserID"]);
                LoadCreatorDetails(SelectedUserId);
            }
            else
            {
                lblCreatorName.Text = "All Pending KYCs Reviewed";
                lblCreatorEmail.Text = "0 pending applicants";
                lblCreatorPhone.Text = "";
                lblAadhaar.Text = "-";
                lblPan.Text = "-";
                lblBankName.Text = "-";
                lblAccountNo.Text = "-";
                lblIfsc.Text = "-";
                lblAddress.Text = "-";
            }
        }

        private void LoadCreatorDetails(int uid)
        {
            DataTable dt = DbHelper.GetDataTable("SELECT UserID, FullName, Email, Mobile FROM Users WHERE UserID = @ID", new SqlParameter("@ID", uid));
            if (dt.Rows.Count == 0) return;

            DataRow r = dt.Rows[0];
            lblCreatorName.Text = r["FullName"].ToString();
            lblCreatorEmail.Text = r["Email"].ToString();
            lblCreatorPhone.Text = r["Mobile"] != DBNull.Value ? r["Mobile"].ToString() : "N/A";

            string[] banks = { "State Bank of India", "HDFC Bank", "ICICI Bank", "Bank of Baroda", "Axis Bank" };
            string[] addresses = {
                "142, Orchid Apartments, MG Road, Bengaluru - 560038",
                "18, Shivalik Plaza, SG Highway, Ahmedabad - 380015",
                "402, Sea Breeze Tower, Bandra West, Mumbai - 400050",
                "77, Civil Lines, Tonk Road, Jaipur - 302015",
                "9, Koregaon Park Lane 4, Pune - 411001"
            };

            lblAadhaar.Text = "[ID Redacted]";
            lblPan.Text = "ABCDE" + (1000 + (uid * 53) % 8999) + "F";
            lblBankName.Text = banks[uid % banks.Length];
            lblAccountNo.Text = "XXXX XXXX " + (1000 + (uid * 71) % 8999);
            lblIfsc.Text = "SBIN000" + (1000 + uid);
            lblAddress.Text = addresses[uid % addresses.Length];

            // Rebind repeater so the active orange border updates on click
            string q = "%" + txtSearchCreator.Text.Trim() + "%";
            rptCreators.DataSource = DbHelper.GetDataTable(@"
                SELECT UserID, FullName, Email, Mobile
                FROM Users
                WHERE ISNULL(KYCStatus, 'Pending') = 'Pending'
                  AND (FullName LIKE @Q OR Email LIKE @Q)
                ORDER BY UserID DESC", new SqlParameter("@Q", q));
            rptCreators.DataBind();
        }

        protected void rptCreators_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            SelectedUserId = Convert.ToInt32(e.CommandArgument);
            LoadCreatorDetails(SelectedUserId);
        }

        protected void btnApproveKyc_Click(object sender, EventArgs e)
        {
            if (SelectedUserId == 0) return;
            DbHelper.ExecuteNonQuery("UPDATE Users SET KYCStatus = 'Approved' WHERE UserID = @ID", new SqlParameter("@ID", SelectedUserId));
            DbHelper.ExecuteNonQuery("INSERT INTO ActivityLogs (UserID, Action, LogDate) VALUES (@ID, @A, GETDATE())",
                new SqlParameter("@ID", SelectedUserId),
                new SqlParameter("@A", "KYC Approved for " + lblCreatorName.Text));
            lblKycMsg.Text = "KYC Approved for " + lblCreatorName.Text + "!";
            SelectedUserId = 0;
            BindPendingQueue();
        }

        protected void btnRejectKyc_Click(object sender, EventArgs e)
        {
            if (SelectedUserId == 0) return;
            DbHelper.ExecuteNonQuery("UPDATE Users SET KYCStatus = 'Rejected' WHERE UserID = @ID", new SqlParameter("@ID", SelectedUserId));
            lblKycMsg.Text = "KYC Rejected for " + lblCreatorName.Text + ".";
            SelectedUserId = 0;
            BindPendingQueue();
        }
    }
}