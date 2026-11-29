using System;
using System.Data;
using System.Web.UI;

namespace CrowedBridge.Admin
{
    public partial class Reports : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                decimal total = Convert.ToDecimal(DbHelper.ExecuteScalar("SELECT ISNULL(SUM(RaisedAmount),0) FROM Projects"));
                lblFunding.Text = total.ToString("N0");
                lblFees.Text = (total * 0.05m).ToString("N0");
                lblProjects.Text = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Projects")).ToString();
                lblBackers.Text = Convert.ToInt32(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Users")).ToString();
            }
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            DataTable dt = DbHelper.GetDataTable("SELECT ProjectID, Title, Location, RaisedAmount, TargetAmount, Status FROM Projects");
            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=CrowdBridge_Report.csv");
            Response.Write("ProjectID,Title,Location,RaisedAmount,TargetAmount,Status\n");
            foreach (DataRow r in dt.Rows)
                Response.Write(string.Format("{0},\"{1}\",\"{2}\",{3},{4},{5}\n", r["ProjectID"], r["Title"], r["Location"], r["RaisedAmount"], r["TargetAmount"], r["Status"]));
            Response.End();
        }
    }
}