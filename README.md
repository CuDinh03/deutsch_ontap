# Ôn tập ngữ pháp A1 — Netzwerk neu A1

Trang web tương tác ôn tập toàn bộ ngữ pháp tiếng Đức A1 (Netzwerk neu A1, Kapitel 1–12 + khung Goethe A1):
7 nhóm ngữ pháp · 12 Kapitel chi tiết · sơ đồ kết hợp có mũi tên · giới từ (Wo?/Wohin?) · form ghép câu · flashcard tự kiểm tra.

🔗 **Trang web:** `[https://CuDinh03.github.io/<tên-repo>/](https://cudinh03.github.io/deutsch_ontap/)`

---

## Cách deploy (làm 1 lần)

1. **Tạo repo mới** trên GitHub (ví dụ `deutsch-a1-ontap`), để **Public**.

2. **Đẩy code lên** (mở Terminal trong thư mục này):

   ```bash
   git init
   git add .
   git commit -m "Trang ôn tập ngữ pháp A1"
   git branch -M main
   git remote add origin https://github.com/CuDinh03/deutsch-a1-ontap.git
   git push -u origin main
   ```

   > Đổi `deutsch-a1-ontap` thành tên repo bạn đặt.

3. **Bật GitHub Pages bằng Actions:** vào repo → **Settings → Pages** → mục **Build and deployment → Source** chọn **GitHub Actions**.

4. Xong! Mỗi lần `git push` lên nhánh `main`, workflow `.github/workflows/deploy.yml` sẽ tự build và deploy. Vào tab **Actions** để xem tiến trình; link trang nằm ở phần **Deploy to GitHub Pages**.

---

## Cập nhật nội dung sau này

Sửa file `index.html` rồi:

```bash
git add index.html
git commit -m "Cập nhật nội dung"
git push
```

Action tự chạy lại và cập nhật trang.
