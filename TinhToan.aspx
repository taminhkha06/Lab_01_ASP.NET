<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TinhToan.aspx.cs" Inherits="Lab_01.TinhToan" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            text-align: center;
            background-color: #FFCCCC;
        }
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            color: #FF3300;
        }
        .auto-style4 {
            background-color: #66FF66;
        }
        .auto-style5 {
            background-color: #FF66FF;
        }
        .auto-style6 {
            background-color: #6666FF;
        }
        .auto-style7 {
            background-color: #FFCC00;
        }
        .auto-style8 {
            color: #000000;
        }
    </style>
</head>
<body style="font-size: x-large; font-weight: 400; color: #0066FF; height: 600px;">
    <form id="form1" runat="server">
        <div class="auto-style2">
            <p class="auto-style1">
                TÍNH TOÁN CƠ BẢN</p>
            <asp:Label ID="Label1" runat="server" Text="Nhập số 1: " CssClass="auto-style8"></asp:Label>
            <asp:TextBox ID="txtS1" runat="server" Width="185px"></asp:TextBox>
            <p class="auto-style2">
                <asp:Label ID="Label2" runat="server" Text="Nhập số 2: " CssClass="auto-style8"></asp:Label>
                <asp:TextBox ID="txtS2" runat="server" Width="185px"></asp:TextBox>
            </p>
            <asp:Button ID="btnCong" runat="server" CssClass="auto-style4" Text="Cộng" Height="36px" Width="76px" OnClick="btnCong_Click" />
            <asp:Button ID="btnTru" runat="server" CssClass="auto-style5" Text="Trừ" Height="36px" Width="76px" OnClick="btnTru_Click" />
            <asp:Button ID="btnNhan" runat="server" CssClass="auto-style6" Text="Nhân" Height="36px" Width="76px" OnClick="btnNhan_Click" />
            <asp:Button ID="btnChia" runat="server" CssClass="auto-style7" Text="Chia" Height="36px" Width="76px" OnClick="btnChia_Click" />
            <br />
            <br />
            <asp:Label ID="Label3" runat="server" CssClass="auto-style3" Text="Kết quả"></asp:Label>
            <asp:TextBox ID="txtKQ" runat="server" Width="161px" ReadOnly="True"></asp:TextBox>
        </div>
    </form>
</body>
</html>
