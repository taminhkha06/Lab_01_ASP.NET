using System;
using System.IO;

namespace Lab_01
{
    public partial class VNEIDfake : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlTrinhDo.Items.Add("Trung cấp");
                ddlTrinhDo.Items.Add("Cao đẳng");
                ddlTrinhDo.Items.Add("Đại học");
                ddlTrinhDo.Items.Add("Sau đại học");
                ddlTrinhDo.Items.Add("Cao học");


                lstNgheNghiep.Items.Add("Kỹ sư");
                lstNgheNghiep.Items.Add("Bác sĩ");
                lstNgheNghiep.Items.Add("Công nhân");
                lstNgheNghiep.Items.Add("Lập trình viên");
                lstNgheNghiep.Items.Add("Kiến trúc sư");
                lstNgheNghiep.Items.Add("Quân đội");
                lstNgheNghiep.Items.Add("Công an");
                lstNgheNghiep.Items.Add("Kiểm soát viên");

                chklSoThich.Items.Add("Chơi game");
                chklSoThich.Items.Add("Nghe nhạc");
                chklSoThich.Items.Add("Xem phim");
                chklSoThich.Items.Add("Du lịch");
                chklSoThich.Items.Add("Chạy bộ");
                chklSoThich.Items.Add("Đá banh");
                chklSoThich.Items.Add("Bóng chuyền");
                chklSoThich.Items.Add("Cầu Lông");
                chklSoThich.Items.Add("Bơi Lội");
            }
        }

        protected void btnGui_Click(object sender, EventArgs e)
        {
            string ten = txtHoTen.Text;
            string ngay = txtNgaySinh.Text;
            string gt = rdNam.Checked ? "Nam" : "Nữ";
            string trinhDo = ddlTrinhDo.SelectedValue;
            string nghe = lstNgheNghiep.SelectedValue;

            string fileName = "";
            if (fileAnh.HasFile)
            {
                string folder = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(folder))
                    Directory.CreateDirectory(folder);

                fileName = Path.GetFileName(fileAnh.FileName);
                fileAnh.SaveAs(folder + fileName);

                imgAnh.ImageUrl = "~/Uploads/" + fileName;
            }

            string soThich = "";
            foreach (System.Web.UI.WebControls.ListItem i in chklSoThich.Items)
            {
                if (i.Selected)
                    soThich += i.Text + ", ";
            }

            if (soThich.Length > 2)
                soThich = soThich.Substring(0, soThich.Length - 2);

            lblKetQua.Text =
                $"<b>Họ tên:</b> {ten}<br>" +
                $"<b>Ngày sinh:</b> {ngay}<br>" +
                $"<b>Giới tính:</b> {gt}<br>" +
                $"<b>Trình độ:</b> {trinhDo}<br>" +
                $"<b>Nghề nghiệp:</b> {nghe}<br>";

            lblSoThich.Text = $"<b>Sở thích:</b> {soThich}";

            pnlKetQua.Visible = true;
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            // Reset tất cả các TextBox
            txtHoTen.Text = "";
            txtNgaySinh.Text = "";
            
            // Reset RadioButton về mặc định (Nam)
            rdNam.Checked = true;
            rdNu.Checked = false;
            
            // Reset DropDownList về item đầu tiên
            if (ddlTrinhDo.Items.Count > 0)
                ddlTrinhDo.SelectedIndex = 0;
            
            // Reset ListBox
            if (lstNgheNghiep.Items.Count > 0)
                lstNgheNghiep.SelectedIndex = -1;
            
            // Reset CheckBoxList
            foreach (System.Web.UI.WebControls.ListItem item in chklSoThich.Items)
            {
                item.Selected = false;
            }
            
            // Ẩn panel kết quả
            pnlKetQua.Visible = false;
            
            // Clear kết quả và hình ảnh
            lblKetQua.Text = "";
            lblSoThich.Text = "";
            imgAnh.ImageUrl = "";
        }
    }
}
