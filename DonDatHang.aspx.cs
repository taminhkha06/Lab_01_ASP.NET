using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class DonDatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Tạo dữ liệu bánh
                ddlBanh.Items.Add("Bánh Croissant bơ");
                ddlBanh.Items.Add("Bánh bò nướng");
                ddlBanh.Items.Add("Patés chauds");
                ddlBanh.Items.Add("Hamburger");
            }
        }
        protected void btnThem_Click(object sender, EventArgs e)
        {
            if (txtSoLuong.Text == "") return;

            string ten = ddlBanh.SelectedItem.Text;
            string sl = txtSoLuong.Text;

            lstBanh.Items.Add($"{ten} ({sl})");
        }

        // Xóa bánh được chọn
        protected void btnXoa_Click(object sender, EventArgs e)
        {
            for (int i = lstBanh.Items.Count - 1; i >= 0; i--)
                if (lstBanh.Items[i].Selected)
                    lstBanh.Items.RemoveAt(i);
        }

        // In hóa đơn
        protected void btnIn_Click(object sender, EventArgs e)
        {
            pnlHoaDon.Visible = true;

            lblHD_Khach.Text = txtKhach.Text;
            lblHD_DiaChi.Text = txtDiaChi.Text;
            lblHD_MST.Text = txtMST.Text;

            // Tạo dữ liệu cho bảng
            var ds = new List<dynamic>();

            foreach (var item in lstBanh.Items)
            {
                string s = item.ToString();
                int vt = s.LastIndexOf("(");

                string ten = s.Substring(0, vt).Trim();
                string sl = s.Substring(vt + 1).Replace(")", "");

                ds.Add(new { Ten = ten, SL = sl });
            }

            rptBanh.DataSource = ds;
            rptBanh.DataBind();
        }
    }
}