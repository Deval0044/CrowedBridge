using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace CrowedBridge.Creator
{
    public partial class Payouts : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureBankingTables();
                LoadBankDetails();
                BindPayoutHistory();
            }
        }

        private void EnsureBankingTables()
        {
            DbHelper.ExecuteNonQuery(@"
                IF OBJECT_ID('dbo.CreatorBankAccounts', 'U') IS NULL
                BEGIN
                    CREATE TABLE CreatorBankAccounts (
                        BankID INT IDENTITY(1,1) PRIMARY KEY,
                        UserID INT NOT NULL,
                        AccountHolderName NVARCHAR(150) NOT NULL,
                        BankName NVARCHAR(150) NOT NULL,
                        AccountNumber NVARCHAR(50) NOT NULL,
                        IFSCCode NVARCHAR(20) NOT NULL,
                        UpdatedAt DATETIME DEFAULT GETDATE()
                    );
                END

                IF OBJECT_ID('dbo.CreatorPayouts', 'U') IS NULL
                BEGIN
                    CREATE TABLE CreatorPayouts (
                        PayoutID INT IDENTITY(1,1) PRIMARY KEY,
                        UserID INT NULL,
                        PayoutDate DATETIME NOT NULL,
                        Amount DECIMAL(18,2) NOT NULL,
                        UTRReference NVARCHAR(60) NOT NULL,
                        Status NVARCHAR(30) NOT NULL
                    );

                    INSERT INTO CreatorPayouts (UserID, PayoutDate, Amount, UTRReference, Status)
                    VALUES
                    (1, '2026-10-24', 125000, 'HDFC0001234567', 'Processed'),
                    (1, '2026-10-17', 75500,  'HDFC0009876543', 'Processed'),
                    (1, '2026-10-10', 210000, 'Pending...',     'Initiated');
                END");
        }

        private int GetCurrentUserId()
        {
            return Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 1;
        }

        private void LoadBankDetails()
        {
            int uid = GetCurrentUserId();
            DataTable dt = DbHelper.GetDataTable(
                "SELECT TOP 1 AccountHolderName, BankName, AccountNumber, IFSCCode FROM CreatorBankAccounts WHERE UserID = @U",
                new SqlParameter("@U", uid));

            if (dt.Rows.Count > 0)
            {
                txtHolderName.Text = dt.Rows[0]["AccountHolderName"].ToString();
                txtBankName.Text = dt.Rows[0]["BankName"].ToString();
                txtAccountNumber.Text = dt.Rows[0]["AccountNumber"].ToString();
                txtIFSC.Text = dt.Rows[0]["IFSCCode"].ToString();
            }
            else
            {
                txtHolderName.Text = Session["UserName"] != null ? Session["UserName"].ToString() : "John Doe";
                txtBankName.Text = "State Bank of India";
                txtAccountNumber.Text = "123456789012";
                txtIFSC.Text = "SBIN0001234";
            }
        }

        private void BindPayoutHistory()
        {
            DataTable dt = DbHelper.GetDataTable(
                "SELECT PayoutID, PayoutDate, Amount, UTRReference, Status FROM CreatorPayouts ORDER BY PayoutDate DESC, PayoutID DESC");
            gvPayouts.DataSource = dt;
            gvPayouts.DataBind();
        }

        protected void btnSaveBank_Click(object sender, EventArgs e)
        {
            int uid = GetCurrentUserId();
            string holder = txtHolderName.Text.Trim();
            string bank = txtBankName.Text.Trim();
            string acc = txtAccountNumber.Text.Trim();
            string ifsc = txtIFSC.Text.Trim().ToUpper();

            if (string.IsNullOrEmpty(holder) || string.IsNullOrEmpty(acc) || string.IsNullOrEmpty(ifsc))
                return;

            DbHelper.ExecuteNonQuery(@"
                IF EXISTS (SELECT 1 FROM CreatorBankAccounts WHERE UserID = @U)
                    UPDATE CreatorBankAccounts
                    SET AccountHolderName=@H, BankName=@B, AccountNumber=@A, IFSCCode=@I, UpdatedAt=GETDATE()
                    WHERE UserID=@U
                ELSE
                    INSERT INTO CreatorBankAccounts (UserID, AccountHolderName, BankName, AccountNumber, IFSCCode)
                    VALUES (@U, @H, @B, @A, @I)",
                new SqlParameter("@U", uid),
                new SqlParameter("@H", holder),
                new SqlParameter("@B", bank),
                new SqlParameter("@A", acc),
                new SqlParameter("@I", ifsc));

            lblMsg.Text = "Bank details saved successfully!";
            lblMsg.Visible = true;
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            DataTable dt = DbHelper.GetDataTable(
                "SELECT PayoutDate, Amount, UTRReference, Status FROM CreatorPayouts ORDER BY PayoutDate DESC");

            StringBuilder sb = new StringBuilder();
            sb.AppendLine("Date,Amount (INR),UTR Reference,Status");

            foreach (DataRow r in dt.Rows)
            {
                string dtStr = Convert.ToDateTime(r["PayoutDate"]).ToString("dd MMM yyyy");
                sb.AppendLine($"\"{dtStr}\",{r["Amount"]},\"{r["UTRReference"]}\",\"{r["Status"]}\"");
            }

            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=CrowdBridge_PayoutHistory.csv");
            Response.ContentType = "text/csv";
            Response.Output.Write(sb.ToString());
            Response.Flush();
            Response.End();
        }
    }
}