# ASP-CORE – Website bán phim (ASP.NET Core MVC, .NET 10)

Bài tập cá nhân môn **Phát triển ứng dụng thương mại điện tử** – UEH.
Sinh viên: **Phạm Văn Thắng** – MSSV **31241027009**.

## 1. Mục tiêu
Xây dựng website thương mại điện tử nhỏ: quản lý sản phẩm (phim) và thể loại, upload hình ảnh, giỏ hàng, thanh toán (Checkout) và gửi email xác nhận đơn hàng.

## 2. Công nghệ
- ASP.NET Core MVC, .NET 10 (LTS), C#, Razor, Bootstrap 5
- Entity Framework Core 10 (Code First, Migrations) + SQL Server (Somee.com)
- ASP.NET Core Identity (đăng ký / đăng nhập)
- Session + Newtonsoft.Json (giỏ hàng), SmtpClient + Gmail App Password (gửi email)
- VS Code + C# Dev Kit, SSMS

## 3. Chức năng
- Quản lý **Sản phẩm (Movies)**: xem, thêm, sửa, xóa; kiểm tra dữ liệu (Required, StringLength, Range, validation tùy biến).
- Quản lý **Thể loại (Genres)**: xem, thêm, sửa, xóa; quan hệ 1–nhiều Genre – Movie.
- **Upload ảnh** vào `wwwroot/images`, có ảnh mặc định `no-image.jpg`, giữ ảnh cũ khi sửa mà không chọn ảnh mới.
- **Giỏ hàng** (Session): thêm, cập nhật số lượng, xóa, tính tổng tiền, hiển thị tóm tắt trên thanh menu.
- **Checkout**: nhập và kiểm tra thông tin giao hàng, lưu `HoaDons`, `ChiTietHoaDons`, `ShippingDetails`, gửi email xác nhận.
- **Đăng ký / đăng nhập** bằng ASP.NET Core Identity.

## 4. Cấu trúc thư mục
```
ASP-CORE/
  README.md
  SourceCode/31241027009_PhamVanThang/
    Controllers/   HomeController, MoviesController, GenresController
    Models/        Movie, Genre, HoaDon, ChiTietHoaDon, ShippingDetail, ErrorViewModel
    Data/          ApplicationDbContext
    Validation/    CheckDateGreaterThanTodayAttribute, GenreAttribute
    Extension/     SessionExtensions, EmailServiceNew
    Views/         Movies, Genres, Home, Shared
    wwwroot/       css, js, images
    Database/      seed.sql (dữ liệu mẫu)
    appsettings.example.json
  Report/
    BaiTap_CaNhan_ASP_CORE_LMS.docx
    images/        (ảnh minh chứng)
```

## 5. Cấu hình cơ sở dữ liệu và email (không commit mật khẩu)
1. Tạo CSDL SQL Server trên Somee (hoặc SQL Server khác), lấy connection string và **thêm** `;TrustServerCertificate=True`.
2. Sao chép `appsettings.example.json` thành **`appsettings.Local.json`** (file này đã nằm trong `.gitignore`) rồi điền giá trị thật:
   - `ConnectionStrings:DefaultConnection`
   - `Email:Address`, `Email:AppPassword` (Gmail App Password 16 ký tự, cần bật xác minh 2 bước).
3. `appsettings.json` trong repository chỉ chứa giá trị giả để minh họa.

## 6. Cách chạy
```bash
cd SourceCode/31241027009_PhamVanThang
dotnet restore                  # khôi phục package
dotnet tool install --global dotnet-ef --version 10.0.*
dotnet ef migrations add InitialCreate   # chỉ khi chưa có thư mục Migrations
dotnet ef database update       # tạo bảng trên CSDL
dotnet run --launch-profile https
```
Mở địa chỉ in ra ở dòng `Now listening on:` (mặc định https://localhost:7080).
Chạy file `Database/seed.sql` để có sẵn 3 thể loại và 6 sản phẩm mẫu (hoặc tự nhập qua giao diện).

> Lưu ý: ngày phát hành khi tạo Movie phải là ngày trong tương lai; ô "Thể loại" nhập ID của thể loại, ô "GenreID" chọn từ danh sách.

## 7. Publish lên Somee
```bash
dotnet publish -c Release -o ./publish
```
Nén **nội dung** thư mục `publish` thành `publish.zip`, upload qua File manager của Somee (kèm `appsettings.Local.json` thật, chỉ upload lên hosting của chính mình).
