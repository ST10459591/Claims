using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Claims
{
    public partial class Contact : Page
    {
        string connString = "Data Source=.;Initial Catalog=ClaimsDB;Integrated Security=True";


        protected void Page_Load(object sender, EventArgs e)
        { 
    /*            if (!IsPostBack)
                {

                    BindClaims();
                }
        }

            private void BindClaims()
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    // Only show claims approved by PC and PM still pending
                    string query = "SELECT * FROM Claims WHERE Status='Approved' AND PMStatus='Pending' ORDER BY CreatedAt DESC";
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvPMApproval.DataSource = dt;
                    gvPMApproval.DataBind();
                }
            }

            protected void ApproveDecline_Command(object sender, CommandEventArgs e)
            {
                int claimId = Convert.ToInt32(e.CommandArgument);
                string newStatus = "";
                string comment = null;

                if (e.CommandName == "Approve")
                {
                    newStatus = "Approved";
                }
                else if (e.CommandName == "Decline")
                {
                    newStatus = "Declined";
                    comment = PromptDeclineReason();
                }

                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "UPDATE Claims SET PMStatus=@Status, PMComments=@Comment WHERE Id=@Id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@Comment", (object)comment ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Id", claimId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }

                BindClaims(); // Refresh GridView
            }

            private string PromptDeclineReason()
            {
                // Placeholder for reason input, ideally use a modal popup
                return "Declined by PM"; */
            }
        

    }
}
