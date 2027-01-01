# Hướng dẫn Build & Cài đặt Filee for iOS (.ipa)

Tài liệu này hướng dẫn cách đóng gói file `.ipa` từ mã nguồn **Filee for iOS Pro v4** (hỗ trợ iOS 16+) và cài đặt lên iPhone / iPad.

## Cấu trúc các dự án iOS trong mã nguồn

| Thư mục / Tệp | Chức năng |
| :--- | :--- |
| `src/Filee.Core` | Lõi quản lý định dạng, lập lộ trình chuyển đổi (`RoutePlanner`) và hàng đợi xử lý (`JobQueue`) dùng chung từ Filee 2.8.0. |
| `src/Filee.Platform.iOS` | Tích hợp hệ thống iOS: chọn tệp (`UIDocumentPickerViewController`), chọn ảnh/video (`PHPickerViewController`), lưu hàng loạt về Ảnh (`PHPhotoLibrary`), xem/nghe trực tiếp (`QLPreviewController`), Share Sheet và rung phản hồi (`Taptic Engine`). |
| `src/Filee.Engines.iOS` | Bộ xử lý offline cho iOS (`AppleImageIOConverter`, `ApplePdfKitConverter`, `AppleAVFoundationConverter` + `libmp3lame.a`, `AppleVisionOcrConverter`, `AppleWebKitPdfConverter`, `IosArchiveConverter`, `IosDocumentAndDataConverter`) và bộ tải TikTok thông minh (`TikTokSmartDownloader`). |
| `src/Filee.iOS` | Giao diện mobile **Avalonia.iOS** 5 tab (**Đổi tệp · Tải về · Công cụ · Đã xong · Thông tin**), `Info.plist`, bộ AppIcon đầy đủ và thẻ liên hệ **Telegram `@RioYsl`** / **TikTok**. |
| `build/build-lame-ios.sh` | Script tự động biên dịch thư viện tĩnh `libmp3lame.a` (arm64) để xuất MP3 offline. |
| `.github/workflows/build-ios-ipa.yml` | Quy trình GitHub Actions tự động xuất file `Filee-2.8.0-iOS-unsigned.ipa` trên runner `macos-15`. |

---

## Cách 1: Tạo file `.ipa` miễn phí bằng GitHub Actions (Không cần Mac)

1. Tạo một repository **Public** mới trên GitHub (không chọn *Add README*, *.gitignore* hay *license* để tránh trùng file).
2. Giải nén gói mã nguồn và đẩy toàn bộ lên repository vừa tạo (dùng **GitHub Desktop** trên máy tính hoặc **Working Copy** trên iPhone để giữ nguyên thư mục ẩn `.github/`).
3. Vào tab **Actions** → chọn **Build Filee iOS (.ipa)** → bấm **Run workflow**.
4. Khi chạy xong (dấu tích xanh), kéo xuống mục **Artifacts** và tải **`Filee-2.8.0-iOS-unsigned.ipa`**.

---

## Cách 2: Build trực tiếp trên máy Mac có Xcode

Yêu cầu: macOS 15+, Xcode 16+, [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0).

```bash
chmod +x build/build-lame-ios.sh
./build/build-lame-ios.sh

dotnet workload install ios
dotnet restore Filee.iOS.slnx
dotnet publish src/Filee.iOS/Filee.iOS.csproj   -f net10.0-ios -c Release -r ios-arm64   -p:EnableCodeSigning=false -p:BuildIpa=false -o out/ios

mkdir -p ipa_stage/Payload
cp -R out/ios/Filee.app ipa_stage/Payload/Filee.app
(cd ipa_stage && zip -qry ../Filee-2.8.0-iOS-unsigned.ipa Payload)
```

---

## Cài đặt `.ipa` lên iPhone / iPad

- **AltStore / SideStore**: Mở app → bấm `+` → chọn file `.ipa`.
- **Sideloadly**: Kéo thả file `.ipa` vào Sideloadly trên Windows/Mac → bấm **Start**.
- **TrollStore**: Mở trực tiếp file `.ipa` bằng TrollStore để cài đặt vĩnh viễn.

---

## Hỗ trợ

- **Telegram**: [@RioYsl](https://t.me/RioYsl)
- **TikTok**: [https://www.tiktok.com/@rio004397](https://www.tiktok.com/@rio004397?_r=1&_t=ZS-9CijmHozcv9)
