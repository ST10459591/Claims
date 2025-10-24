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
    public partial class Track_Claim : System.Web.UI.Page


    {
        protected void Page_Load(object sender, EventArgs e)
        {
     /*           if (!IsPostBack)
                {
                    BindClaims();
                }
        }

            private void BindClaims()
            {
                string connString = "Data Source=.;Initial Catalog=ClaimsDB;Integrated Security=True"; // adjust
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT LecturerName, ModuleCode, Hours, Rate, Amount, DocumentPath FROM Claims";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvClaims.DataSource = dt;
                    gvClaims.DataBind();
                }
            }



        protected void ApproveDecline_Command(object sender, CommandEventArgs e)
        {
             string connString = "Data Source=.;Initial Catalog=ClaimsDB;Integrated Security=True";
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
                comment = "Declined by PM"; // Optional: later you can prompt for comment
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
            } */

        }
    
    }

}
