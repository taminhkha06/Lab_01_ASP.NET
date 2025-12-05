using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class TinhToan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCong_Click(object sender, EventArgs e)
        {
            double s1 = double.Parse(txtS1.Text);
            double s2 = double.Parse(txtS2.Text);
            double kq = s1 + s2;
            txtKQ.Text = kq.ToString();
        }

        protected void btnTru_Click(object sender, EventArgs e)
        {
            double s1 = double.Parse(txtS1.Text);
            double s2 = double.Parse(txtS2.Text);
            double kq = s1 - s2;
            txtKQ.Text = kq.ToString();
        }

        protected void btnNhan_Click(object sender, EventArgs e)
        {
            double s1 = double.Parse(txtS1.Text);
            double s2 = double.Parse(txtS2.Text);
            double kq = s1 * s2;
            txtKQ.Text = kq.ToString();
        }

        protected void btnChia_Click(object sender, EventArgs e)
        {
            double s1 = double.Parse(txtS1.Text);
            double s2 = double.Parse(txtS2.Text);
            double kq = s1 / s2;
            txtKQ.Text = kq.ToString();
        }
    }
}