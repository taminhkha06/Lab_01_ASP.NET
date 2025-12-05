<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="Lab_01.DonDatHang" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Đơn đặt hàng</title>

    <style>
        body { font-family: Arial; background: #f0f8f0; }
        .khung {
            width: 600px;
            margin: 20px auto;
            border: 2px solid #88cc66;
            background: #f8fff8;
            padding: 10px;
        }
        .tieude {
            background: #ccff99;
            padding: 8px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
            color: #006600;
        }
        .khunghoadon {
            width: 500px;
            margin: 20px auto;
            border: 3px solid red;
            padding: 15px;
            background: white;
        }
        .khunghoadon h2 {
            text-align: center;
            color: red;
            margin-top: 0;
        }
        table { width: 100%;
            height: 199px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <!-- KHUNG NHẬP ĐƠN ĐẶT HÀNG -->
        <div class="khung">
            <div class="tieude">ĐƠN ĐẶT HÀNG</div>

            <br />
            Khách hàng:
            <asp:TextBox ID="txtKhach" runat="server" Width="350" style="margin-left: 62px"></asp:TextBox><br /><br />

            Địa chỉ:
            <asp:TextBox ID="txtDiaChi" runat="server" Width="350" style="margin-left: 103px"></asp:TextBox><br /><br />

            Mã số thuế:
            <asp:TextBox ID="txtMST" runat="server" Width="200" style="margin-left: 65px"></asp:TextBox><br /><br />

            <hr />

            <table>
                <tr>
                    <td width="50%">
                        Chọn bánh:
                        <asp:DropDownList ID="ddlBanh" runat="server" Width="160"></asp:DropDownList><br /><br />

                        Số lượng:
                        <asp:TextBox ID="txtSoLuong" runat="server" Width="106px" Text="1" Height="17px">1</asp:TextBox> cái
                        <br />

                        <asp:Button ID="btnThem" runat="server" Text=">" OnClick="btnThem_Click" style="margin-left: 206px" Width="65px" />
                    </td>

                    <td width="50%">
                        Danh sách bánh được đặt:
                        <asp:ListBox ID="lstBanh" runat="server" SelectionMode="Multiple" Width="250px" Height="150px"></asp:ListBox>

                        <asp:ImageButton ID="btnXoa" ImageUrl="~/delete.png" Width="30px"
                            ToolTip="Xóa bánh được chọn" runat="server" OnClick="btnXoa_Click" Height="30px" style="margin-left: 10px" />

                        <br />
                    </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnIn" runat="server" Text="In đơn đặt hàng"
                BackColor="#ccff33" Width="200" OnClick="btnIn_Click" style="margin-left: 186px" />
        </div>


        <!-- KHUNG HÓA ĐƠN ĐẶT HÀNG -->
        <asp:Panel ID="pnlHoaDon" runat="server" Visible="false">
            <div class="khunghoadon">
                <h2>HÓA ĐƠN ĐẶT HÀNG</h2>

                <p style="color:red; font-weight:bold;">
                    Khách hàng:
                    <span style="color:black; font-weight:normal">
                        <asp:Label ID="lblHD_Khach" runat="server" />
                    </span>
                </p>

                <p style="color:red; font-weight:bold;">
                    Địa chỉ:
                    <span style="color:black; font-weight:normal">
                        <asp:Label ID="lblHD_DiaChi" runat="server" />
                    </span>
                </p>

                <p style="color:red; font-weight:bold;">
                    Mã số thuế:
                    <span style="color:black; font-weight:normal">
                        <asp:Label ID="lblHD_MST" runat="server" />
                    </span>
                </p>

                <p style="color:red; font-weight:bold;">Đặt các loại bánh sau:</p>

                <table style="border-collapse:collapse;">
                    <asp:Repeater ID="rptBanh" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="border:1px solid red; padding:5px;">
                                    <%# Eval("Ten") %>
                                </td>
                                <td style="border:1px solid red; padding:5px; width:80px; text-align:right;">
                                    <%# Eval("SL") %>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </table>
            </div>
        </asp:Panel>

    </form>
</body>
</html>
