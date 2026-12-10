# Portal Báo cáo Nhân viên (miễn phí)

Bản web theo phong cách dashboard tối màu giống ảnh tham khảo: đăng nhập email, tạo báo cáo theo chi nhánh/loại/mức độ, đính kèm tối đa 8 ảnh, ghi âm bằng microphone hoặc tải file audio, gửi lên cơ sở dữ liệu và xem báo cáo gần đây.

## Triển khai miễn phí đề xuất
- **Supabase Free**: Auth + PostgreSQL + Storage (lưu báo cáo, ảnh, âm thanh).
- **GitHub Pages** hoặc **Cloudflare Pages**: host trang tĩnh miễn phí. Có thể dùng Vercel Free nếu quen.
- Đây là starter project; chủ tài khoản cần tạo dự án và cấu hình. Không có dịch vụ nào được tạo hộ trong tài khoản của bạn.

## 1. Tạo Supabase
1. Mở https://supabase.com và tạo project Free.
2. Vào **SQL Editor**, tạo query mới, dán toàn bộ `supabase.sql`, bấm Run.
3. Vào **Project Settings → API** (hoặc API Keys): copy **Project URL** và **publishable/anon key**.
4. Mở `app.html`, tìm hai hằng `SUPABASE_URL` và `SUPABASE_ANON_KEY`; thay `PASTE_SUPABASE_URL_HERE` và `PASTE_SUPABASE_ANON_KEY_HERE` bằng giá trị thật.
   - Chỉ dùng anon/publishable key trong frontend.
   - **Tuyệt đối không** dán `service_role`/secret key vào HTML hoặc GitHub.
5. Supabase **Authentication → URL Configuration**: thêm URL site sau khi deploy vào Site URL và Redirect URLs.
6. Authentication → Providers → Email: để Email bật. Với trải nghiệm thuận tiện, cấu hình SMTP hoặc xác nhận email; nếu bật xác nhận, nhân viên cần xác nhận email trước khi đăng nhập.

## 2. Cấp quyền quản lý
Nhân viên mặc định chỉ đọc báo cáo của chính họ. Quản lý có quyền đọc toàn bộ khi claim `app_metadata.role=manager` được đặt an toàn phía server/admin.
Không cấp role bằng user-editable metadata. Dùng Supabase Admin API ở môi trường server đáng tin cậy (không nhúng service-role key vào website). Có thể triển khai serverless function riêng để cấp quyền. SQL hiện tại đã kiểm tra claim app_metadata.

## 3. Deploy website
1. Tạo repository GitHub mới, tải lên `app.html` và đổi tên thành `index.html`.
2. GitHub repo → **Settings → Pages** → Deploy from branch → chọn `main` / root → Save.
3. Chờ URL Pages được cấp. Dán URL đó vào Supabase Auth URL Configuration.
4. Mở trang qua HTTPS (microphone cần secure context), đăng ký tài khoản thử, xác nhận email nếu cần, đăng nhập và gửi thử báo cáo.

## 4. Lưu ý
- Ghi âm trực tiếp cần trình duyệt cấp quyền microphone và HTTPS/localhost; Safari/iOS có thể tạo định dạng audio khác nhau.
- Tải lên hiện giới hạn 15 MB mỗi file; điều chỉnh `file_size_limit` trong SQL và policy/quota nếu cần.
- Supabase Free có giới hạn quota và không phải SLA doanh nghiệp. Kiểm tra giá/giới hạn hiện hành trước khi dùng quy mô lớn.
- Trang này chưa có bảng quản trị nhân viên, duyệt báo cáo, thông báo LINE/email hoặc export Excel. Có thể phát triển thêm.
- Các policy SQL dùng bucket private, file xem qua signed URL 1 giờ; dữ liệu không public.
