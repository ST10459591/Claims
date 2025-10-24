using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Claims
{
    public partial class _Default : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
        }
        protected void btnAddClaim_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddClaim.aspx"); // Link to Add New Claim page
        }

        protected void btnTrackClaims_Click(object sender, EventArgs e)
        {
            Response.Redirect("TrackClaims.aspx"); // Link to Track Claims page
        }

        protected void btnApprovalPC_Click(object sender, EventArgs e)
        {
            Response.Redirect("ApprovalPC.aspx"); // Link to Approval by Program Coordinator
        }

        protected void btnApprovalPM_Click(object sender, EventArgs e)
        {
            Response.Redirect("ApprovalPM.aspx"); // Link to Approval by Program Manager
        }

        
    }
}
