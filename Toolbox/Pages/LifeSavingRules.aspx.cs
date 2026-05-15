using System;

namespace Toolbox.Pages
{
    public partial class LifeSavingRules : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            if (!chkAcknowledge.Checked)
            {
                lblMessage.Text = "Please acknowledge the Life Saving Rules.";
                return;
            }

            Response.Redirect("ToolboxForm.aspx");
        }
    }
}