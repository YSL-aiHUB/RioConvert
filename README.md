<p align="center">
  <img src="docs/media/banner-en.jpg" alt="Filee for iOS" width="100%">
</p>

<h1 align="center">Filee for iOS — Chuyển đổi Tệp Offline & Tải TikTok Thông Minh</h1>

<p align="center">
  <b>Ứng dụng chuyển đổi tệp đa định dạng 100% offline trên iPhone/iPad</b> — hỗ trợ Ảnh, Video → MP3, PDF, Tài liệu, Giải nén và Tải Video/Ảnh/MP3 từ TikTok không logo.
</p>

<p align="center">
  <a href="https://t.me/RioYsl"><b>Telegram: @RioYsl</b></a> ·
  <a href="https://www.tiktok.com/@rio004397?_r=1&_t=ZS-9CijmHozcv9"><b>TikTok</b></a> ·
  <a href="#tính-năng-nổi-bật">Tính năng</a> ·
  <a href="#cách-build-file-ipa-miễn-phí-trên-github">Build .IPA</a> ·
  <a href="#cách-cài-đặt-lên-iphone--ipad">Cài đặt iOS</a> ·
  <a href="docs/IOS-BUILD-GUIDE.md">Hướng dẫn chi tiết</a>
</p>

---

## Tính năng nổi bật

| Nhóm chức năng | Chi tiết hỗ trợ trên iOS |
| :--- | :--- |
| **Video từ app Ảnh → MP3 / M4A / WAV** | Chọn trực tiếp video từ ứng dụng Ảnh (`PHPickerViewController`), giải mã phần cứng bằng `AVAssetReader` và xuất **MP3 128/192/320 kbps** offline bằng `libmp3lame.a` (không cần tải lên máy chủ). |
| **Tải TikTok thông minh** | Tự nhận diện link rút gọn (`vt.tiktok.com`, `vm.tiktok.com`), tải **Video MP4 HD không logo**, **Nhạc nền MP3**, và tải trọn bộ **Album Ảnh (Slideshow)** kể cả bài đăng chỉ có ảnh. |
| **Chuyển đổi Ảnh & RAW offline** | Hỗ trợ `JPG`, `PNG`, `HEIC`, `WEBP`, `TIFF`, `BMP`, `GIF`, `AVIF`, `RAW` (`DNG/CR2/NEF/ARW`) bằng Apple ImageIO & SkiaSharp, chỉnh chất lượng trực tiếp. |
| **PDF, Tài liệu & OCR** | Chuyển PDF ↔ Ảnh, gộp nhiều PDF/Ảnh thành 1 PDF, chuyển Markdown/HTML/Text → PDF có hỗ trợ đầy đủ dấu tiếng Việt, quét chữ offline từ ảnh bằng **Apple Vision OCR**. |
| **Nén & Giải nén** | Giải nén `ZIP`, `7Z`, `RAR`, `TAR`, `GZ`, `BZ2`, `XZ` và nén nhiều tệp thành 1 tệp `ZIP` ngay trong app. |
| **Trải nghiệm iOS gốc** | Giao diện tối giản, hiệu ứng chờ & chuyển cảnh mượt mà, rung phản hồi **Taptic Engine**, xem/nghe thử trực tiếp bằng **Apple Quick Look**, nút **Lưu vào Ảnh** hàng loạt và mở thẳng từ **Files / Share Sheet**. |

---

## Cách build file `.ipa` miễn phí trên GitHub (Không cần máy Mac)

1. Tạo một repository mới trên GitHub ở chế độ **Public** (để dùng máy chủ `macos-15` miễn phí).
2. Đẩy toàn bộ mã nguồn trong repo này lên (đảm bảo có thư mục `.github/workflows/build-ios-ipa.yml`).
3. Mở tab **Actions** trên GitHub → chọn workflow **Build Filee iOS (.ipa)** → bấm **Run workflow**.
4. Chờ khoảng 5–7 phút để GitHub tự động biên dịch `libmp3lame.a` + `Filee.iOS`, sau đó tải file **`Filee-2.8.0-iOS-unsigned.ipa`** trong mục **Artifacts**.

> Xem hướng dẫn đầy đủ (bao gồm cách build trực tiếp trên máy Mac có Xcode) tại [`docs/IOS-BUILD-GUIDE.md`](docs/IOS-BUILD-GUIDE.md).

---

## Cách cài đặt lên iPhone / iPad

- **AltStore / SideStore**: Mở ứng dụng trên iPhone → bấm dấu `+` → chọn file `Filee-2.8.0-iOS-unsigned.ipa`.
- **Sideloadly (Windows / macOS)**: Kết nối iPhone với máy tính → kéo thả file `.ipa` vào Sideloadly → bấm **Start**.
- **TrollStore** (thiết bị hỗ trợ): Mở trực tiếp file `.ipa` bằng TrollStore để cài đặt vĩnh viễn không cần gia hạn 7 ngày.

Tệp sau khi chuyển đổi hoặc tải xuống được lưu sẵn tại **Ứng dụng Tệp (Files) → Trên iPhone → Filee → Converted**, đồng thời có thể lưu thẳng về ứng dụng **Ảnh** chỉ với 1 chạm.

---

## Liên hệ & Cộng đồng

- **Telegram**: [@RioYsl](https://t.me/RioYsl)
- **TikTok**: [Mở tài khoản TikTok](https://www.tiktok.com/@rio004397?_r=1&_t=ZS-9CijmHozcv9)

---

## Ghi nhận mã nguồn mở

Phát triển mở rộng cho nền tảng iOS dựa trên lõi mã nguồn mở [Filee](https://github.com/KnifeLemon/Filee) (giấy phép **MIT** — xem chi tiết tại [`LICENSE`](LICENSE) và [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md)).
