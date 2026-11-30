-- Dữ liệu mẫu: 3 thể loại, 6 sản phẩm (chạy sau khi đã chạy "dotnet ef database update")
-- Chạy trong SSMS / extension mssql trên CSDL của bạn.
SET NOCOUNT ON;

INSERT INTO Genres (Name) VALUES (N'Viễn Tưởng'), (N'Hành Động'), (N'Tình Cảm');

DECLARE @vt INT = (SELECT TOP 1 ID FROM Genres WHERE Name = N'Viễn Tưởng' ORDER BY ID DESC);
DECLARE @hd INT = (SELECT TOP 1 ID FROM Genres WHERE Name = N'Hành Động' ORDER BY ID DESC);
DECLARE @tc INT = (SELECT TOP 1 ID FROM Genres WHERE Name = N'Tình Cảm' ORDER BY ID DESC);

INSERT INTO Movies (Title, Summary, ReleaseDate, Genre, GenreID, Price, Rated, PicturePath) VALUES
(N'Hành Trình Sao Xanh', N'Đội phi hành gia tìm kiếm hành tinh sống được mới.', '2027-03-15', CAST(@vt AS NVARCHAR(10)), @vt, 120000, 4.5, '/images/phim1.jpg'),
(N'Vùng Đất Rồng Ngủ',   N'Chuyến phiêu lưu đến thế giới của loài rồng cổ đại.', '2027-05-20', CAST(@vt AS NVARCHAR(10)), @vt, 135000, 4.0, '/images/phim4.jpg'),
(N'Mật Mã Thành Phố',    N'Cuộc điều tra một chuỗi vụ trộm công nghệ cao.',     '2027-02-10', CAST(@hd AS NVARCHAR(10)), @hd,  99000, 4.2, '/images/phim2.jpg'),
(N'Đêm Truy Đuổi',       N'Cuộc rượt đuổi xuyên đêm giữa hai đội đặc nhiệm.',   '2027-06-01', CAST(@hd AS NVARCHAR(10)), @hd, 110000, 3.8, '/images/phim5.jpg'),
(N'Mùa Hoa Cuối Hạ',     N'Câu chuyện tình yêu của hai người trẻ ở Đà Lạt.',    '2027-04-05', CAST(@tc AS NVARCHAR(10)), @tc,  89000, 4.6, '/images/phim3.jpg'),
(N'Nắng Sau Cơn Mưa',    N'Hành trình hàn gắn của một gia đình nhỏ.',           '2027-07-12', CAST(@tc AS NVARCHAR(10)), @tc,  95000, 4.1, '/images/phim6.jpg');
