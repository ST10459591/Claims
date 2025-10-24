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
    public partial class About : Page
    {
        string connString = "Data Source=.;Initial Catalog=ClaimsDB;Integrated Security=True";
        protected void Page_Load(object sender, EventArgs e)
        {
    /*        if (!IsPostBack)
                {
                    BindClaims();
                }
        }

            private void BindClaims()
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT * FROM Claims ORDER BY CreatedAt DESC";
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvPCApproval.DataSource = dt;
                    gvPCApproval.DataBind();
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
                    string query = "UPDATE Claims SET Status=@Status, CoordinatorComments=@Comment WHERE Id=@Id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@Comment", (object)comment ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Id", claimId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }

                BindClaims(); 
            }

            private string PromptDeclineReason()
            {
           
                return "Declined by PC"; */
            }
        }

    }