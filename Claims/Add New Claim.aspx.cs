using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Claims
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // You can add code here if needed for page load.
            // Example: if (!IsPostBack) { ... }
        }

     /*   protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string lecturerName = txtLecturerName.Text.Trim();
            string moduleCode = txtModuleCode.Text.Trim();
            decimal hours, rate, amount;

            // Input validation
            if (!decimal.TryParse(txtHours.Text, out hours) || !decimal.TryParse(txtRate.Text, out rate))
            {
                Response.Write("<script>alert('Please enter valid numbers for Hours and Rate');</script>");
                return;
            }

            // Calculate total
            amount = hours * rate;
            txtAmount.Text = amount.ToString("0.00");

            // Handle file upload
            string fileName = "";
            if (fileDocument.HasFile)
            {
                try
                {
                    string folderPath = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(folderPath))
                        Directory.CreateDirectory(folderPath);

                    fileName = Path.GetFileName(fileDocument.FileName);
                    string path = Path.Combine(folderPath, fileName);
                    fileDocument.SaveAs(path);
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('File upload failed: " + ex.Message + "');</script>");
                    return;
                }
            }
            else
            {
                Response.Write("<script>alert('Please attach a document');</script>");
                return;
            }

            // Save to database
            string connString = "Data Source=.;Initial Catalog=ClaimsDB;Integrated Security=True";
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO Claims (LecturerName, ModuleCode, Hours, Rate, Amount, DocumentPath) " +
                               "VALUES (@LecturerName, @ModuleCode, @Hours, @Rate, @Amount, @DocumentPath)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@LecturerName", lecturerName);
                cmd.Parameters.AddWithValue("@ModuleCode", moduleCode);
                cmd.Parameters.AddWithValue("@Hours", hours);
                cmd.Parameters.AddWithValue("@Rate", rate);
                cmd.Parameters.AddWithValue("@Amount", amount);
                cmd.Parameters.AddWithValue("@DocumentPath", fileName);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            Response.Write("<script>alert('Claim submitted successfully');</script>");

            // Reset form
            txtLecturerName.Text = "";
            txtModuleCode.Text = "";
            txtHours.Text = "";
            txtRate.Text = "";
            txtAmount.Text = "";
        } */
    }
}

