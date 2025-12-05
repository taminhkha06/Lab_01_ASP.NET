<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="VNEIDfake.aspx.cs" Inherits="Lab_01.VNEIDfake" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng ký thông tin</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
        }
        .header {
            background: #1aa1b8;
            color: white;
            padding: 12px;
            text-align: center;
            font-size: 26px;
            font-weight: bold;
        }
        .container {
            width: 700px;
            background: white;
            margin: 20px auto;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 8px #ddd;
        }
        .row {
            margin-bottom: 15px;
        }
        label {
            width: 150px;
            display: inline-block;
            font-weight: bold;
        }
        .btn {
            padding: 8px 18px;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
        }
        .btnSubmit { background: #28a745; }
        .btnReset { background: #dc3545; }
        .result-header {
            background: #1aa1b8;
            color: white;
            padding: 10px;
            font-size: 22px;
            font-weight: bold;
            text-align: center;
            margin-top: 30px;
        }
        .result-box {
            width: 700px;
            background: white;
            margin: auto;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 8px #ddd;
        }
        .avatar {
            width: 120px;
            border-radius: 5px;
            margin-top: 10px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <!-- TIÊU ĐỀ -->
        <div class="header">ĐĂNG KÝ THÔNG TIN</div>

        <!-- FORM NHẬP DỮ LIỆU -->
        <div class="container">

            <div class="row">
                <label>Họ và tên:</label>
                <asp:TextBox ID="txtHoTen" Width="400" runat="server"></asp:TextBox>
            </div>

            <div class="row">
                <label>Ngày sinh:</label>
                <asp:TextBox ID="txtNgaySinh" TextMode="Date" Width="200" runat="server"></asp:TextBox>
            </div>

            <div class="row">
                <label>Giới tính:</label>
                <asp:RadioButton ID="rdNam" GroupName="gt" Text="Nam" Checked="true" runat="server" />
                <asp:RadioButton ID="rdNu" GroupName="gt" Text="Nữ" runat="server" />
            </div>

            <div class="row">
                <label>Trình độ:</label>
                <asp:DropDownList ID="ddlTrinhDo" Width="200" runat="server"></asp:DropDownList>
            </div>

            <div class="row">
                <label>Nghề nghiệp:</label>
                <asp:ListBox ID="lstNgheNghiep" SelectionMode="Single" Width="200" Height="90" runat="server"></asp:ListBox>
            </div>

            <div class="row">
                <label>Hình:</label>
                <asp:FileUpload ID="fileAnh" runat="server" />
            </div>

            <div class="row">
                <label>Sở thích:</label>
                <asp:CheckBoxList ID="chklSoThich" runat="server"></asp:CheckBoxList>
            </div>

            <div class="row" style="text-align:center;">
                <asp:Button ID="btnGui" CssClass="btn btnSubmit" Text="Gửi" runat="server" OnClick="btnGui_Click" />
                <asp:Button ID="btnReset" CssClass="btn btnReset" Text="Làm lại" runat="server" OnClick="btnReset_Click" />
            </div>
        </div>

        <!-- KẾT QUẢ -->
        <div class="result-header">KẾT QUẢ ĐĂNG KÝ</div>

        <asp:Panel ID="pnlKetQua" Visible="false" runat="server" CssClass="result-box">

            <asp:Label ID="lblKetQua" Font-Size="15px" runat="server"></asp:Label>

            <br />
            <label>Ảnh:</label><br />
            <asp:Image ID="imgAnh" CssClass="avatar" runat="server" />

            <br /><br />
            <asp:Label ID="lblSoThich" Font-Size="15px" runat="server"></asp:Label>

        </asp:Panel>

    </form>
</body>
</html>
