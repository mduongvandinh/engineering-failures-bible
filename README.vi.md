# Engineering Failures Bible

> **~800 mẫu lỗi kỹ thuật trên 6 ngôn ngữ lập trình, đóng gói dưới dạng Agent Skills cho Claude Code, Google Antigravity, Cursor và Codex CLI.**

Tự động quét mã nguồn của bạn để phát hiện các mẫu lỗi kỹ thuật phổ biến — rò rỉ bộ nhớ, lỗ hổng bảo mật, lỗi đồng thời, anti-pattern hiệu năng, và nhiều hơn nữa.

## Ngôn ngữ hỗ trợ

| Ngôn ngữ | Số mẫu | Lệnh kích hoạt | Framework |
|----------|:------:|-----------------|-----------|
| **Rust** | ~142 | `/ef-rust` | Tokio, Actix, Axum, Diesel, SQLx |
| **Go** | ~140 | `/ef-go` | Goroutines, net/http, GORM, gRPC |
| **PHP** | ~130 | `/ef-php` | Laravel, Eloquent, Composer |
| **Node.js** | ~130 | `/ef-node` | Express, NestJS, TypeScript, Prisma |
| **.NET** | ~130 | `/ef-dotnet` | ASP.NET Core, EF Core, C# |
| **Java Spring Boot** | ~90 | `/ef-java` | Spring Boot 3.x, JPA/Hibernate, Java 21+ |

## 12 Lĩnh vực cho mỗi ngôn ngữ

Mỗi ngôn ngữ đều bao phủ 12 lĩnh vực lỗi giống nhau:

| # | Lĩnh vực | Ví dụ |
|---|----------|-------|
| 01 | Bộ nhớ / Tài nguyên | Rò rỉ bộ nhớ, áp lực GC, cache không giới hạn |
| 02 | Đồng thời | Race condition, deadlock, bẫy async |
| 03 | Bảo mật | Injection, XSS, CSRF, lộ secret, bỏ qua xác thực |
| 04 | Toàn vẹn dữ liệu | Anti-pattern ORM, transaction, serialization |
| 05 | Quản lý tài nguyên | Connection pool, file handle, HTTP client |
| 06 | Hệ thống kiểu / Thiết kế | Nhầm kiểu dữ liệu, anti-pattern kiến trúc |
| 07 | Xử lý lỗi | Nuốt exception, truyền lỗi sai cách |
| 08 | Hiệu năng | Truy vấn N+1, thiếu index, tinh chỉnh GC |
| 09 | Thiết kế API | Quy ước REST, validation, versioning |
| 10 | Thử nghiệm | Test không ổn định, thiếu coverage, cô lập test |
| 11 | Triển khai | Docker, CI/CD, cấu hình, quản lý dependency |
| 12 | Giám sát | Logging, metrics, tracing, health check |

## Mức độ nghiêm trọng

| Mức độ | Ý nghĩa |
|--------|---------|
| CRITICAL | Sập ứng dụng, mất dữ liệu, vi phạm bảo mật |
| HIGH | Suy giảm hiệu năng, rò rỉ tài nguyên |
| MEDIUM | Gánh nặng bảo trì, lỗi tiềm ẩn |
| LOW | Chất lượng mã nguồn, vi phạm quy ước |

---

## Bắt đầu nhanh (5 phút)

### Yêu cầu

Bạn cần cài đặt **một trong** các công cụ lập trình AI sau:
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (Anthropic)
- [Google Antigravity](https://developers.googleblog.com/build-with-google-antigravity-our-new-agentic-development-platform/) (Google)
- [Cursor](https://cursor.sh) hoặc [Codex CLI](https://github.com/openai/codex)

### Bước 1: Clone kho mã nguồn

```bash
git clone https://github.com/YOUR_USERNAME/engineering-failures-bible.git
cd engineering-failures-bible
```

### Bước 2: Chạy trình cài đặt

**macOS / Linux:**
```bash
chmod +x install.sh
./install.sh
```

**Windows (PowerShell):**
```powershell
.\install.ps1
```

**Vậy là xong!** Trình cài đặt sẽ sao chép các skill vào đúng thư mục cho cả Claude Code và Google Antigravity.

### Bước 3: Sử dụng

Mở dự án của bạn trong công cụ AI và gõ:

```
/ef-rust          # Quét dự án Rust
/ef-go            # Quét dự án Go
/ef-java          # Quét dự án Java/Spring Boot
/ef-java critical # Chỉ quét mức CRITICAL
/ef-java 03       # Chỉ quét lĩnh vực Bảo mật
```

---

## Hướng dẫn cài đặt (Chi tiết)

### Lựa chọn A: Cài đặt tự động (Khuyến nghị)

Script cài đặt xử lý mọi thứ:

```bash
# Cài đặt tất cả skill cho tất cả nền tảng
./install.sh

# Chỉ cài đặt cho Claude Code
./install.sh claude

# Chỉ cài đặt cho Google Antigravity
./install.sh antigravity

# Chỉ cài đặt một số ngôn ngữ
./install.sh rust go java
```

### Lựa chọn B: Cài đặt thủ công — Claude Code

Sao chép các thư mục skill vào `~/.claude/skills/`:

```bash
# macOS / Linux
mkdir -p ~/.claude/skills
cp -r skills/engineering-failures-rust ~/.claude/skills/
cp -r skills/engineering-failures-go ~/.claude/skills/
cp -r skills/engineering-failures-php ~/.claude/skills/
cp -r skills/engineering-failures-nodejs ~/.claude/skills/
cp -r skills/engineering-failures-dotnet ~/.claude/skills/
cp -r skills/engineering-failures-java-springboot ~/.claude/skills/
```

```powershell
# Windows (PowerShell)
$dest = "$env:USERPROFILE\.claude\skills"
New-Item -ItemType Directory -Path $dest -Force
Copy-Item -Recurse skills\engineering-failures-rust $dest\
Copy-Item -Recurse skills\engineering-failures-go $dest\
Copy-Item -Recurse skills\engineering-failures-php $dest\
Copy-Item -Recurse skills\engineering-failures-nodejs $dest\
Copy-Item -Recurse skills\engineering-failures-dotnet $dest\
Copy-Item -Recurse skills\engineering-failures-java-springboot $dest\
```

### Lựa chọn C: Cài đặt thủ công — Google Antigravity

Sao chép các thư mục skill vào `~/.gemini/antigravity/skills/`:

```bash
# macOS / Linux
mkdir -p ~/.gemini/antigravity/skills
cp -r skills/engineering-failures-rust ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-go ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-php ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-nodejs ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-dotnet ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-java-springboot ~/.gemini/antigravity/skills/
```

```powershell
# Windows (PowerShell)
$dest = "$env:USERPROFILE\.gemini\antigravity\skills"
New-Item -ItemType Directory -Path $dest -Force
Copy-Item -Recurse skills\engineering-failures-rust $dest\
Copy-Item -Recurse skills\engineering-failures-go $dest\
Copy-Item -Recurse skills\engineering-failures-php $dest\
Copy-Item -Recurse skills\engineering-failures-nodejs $dest\
Copy-Item -Recurse skills\engineering-failures-dotnet $dest\
Copy-Item -Recurse skills\engineering-failures-java-springboot $dest\
```

### Lựa chọn D: Cài đặt bằng Symlink (Tự động cập nhật khi git pull)

Khuyến nghị cho lập trình viên muốn tự động nhận bản cập nhật:

```bash
# macOS / Linux — Claude Code
ln -s "$(pwd)/skills/engineering-failures-rust" ~/.claude/skills/
ln -s "$(pwd)/skills/engineering-failures-go" ~/.claude/skills/
# ... lặp lại cho mỗi ngôn ngữ

# macOS / Linux — Antigravity
ln -s "$(pwd)/skills/engineering-failures-rust" ~/.gemini/antigravity/skills/
ln -s "$(pwd)/skills/engineering-failures-go" ~/.gemini/antigravity/skills/
# ... lặp lại cho mỗi ngôn ngữ
```

Sau khi tạo symlink, chỉ cần `git pull` để nhận bản cập nhật — không cần cài đặt lại.

---

## Xác minh cài đặt

### Claude Code
```bash
# Gõ trong terminal Claude Code:
/ef-rust
# Sẽ hiện: "Kỹ Năng Kiểm Tra Lỗi Kỹ Thuật — Rust Edition"
```

### Google Antigravity
```
# Trong Antigravity, agent tự động nhận diện skill qua file SKILL.md
# Chỉ cần hỏi: "quét dự án này tìm lỗi kỹ thuật"
# Hoặc dùng lệnh: /ef-java
```

---

## Cấu trúc thư mục

```
engineering-failures-bible/
├── README.md                 ← Hướng dẫn tiếng Anh
├── README.vi.md              ← Hướng dẫn tiếng Việt (bạn đang đọc)
├── install.sh                ← Trình cài đặt Unix/macOS
├── install.ps1               ← Trình cài đặt Windows
└── skills/
    ├── engineering-failures-rust/
    │   ├── SKILL.md                        ← Định dạng Antigravity
    │   ├── engineering-failures-rust.skill  ← Định dạng Claude Code
    │   ├── README.md                        ← Tài liệu riêng từng ngôn ngữ
    │   └── knowledge/                       ← 13 file lĩnh vực
    │       ├── 00_Tong_Quan.md
    │       ├── 01_Ownership_Va_Borrowing.md
    │       ├── ...
    │       └── 12_Giam_Sat.md
    │
    ├── engineering-failures-go/         (cấu trúc tương tự)
    ├── engineering-failures-php/        (cấu trúc tương tự)
    ├── engineering-failures-nodejs/     (cấu trúc tương tự)
    ├── engineering-failures-dotnet/     (cấu trúc tương tự)
    └── engineering-failures-java-springboot/  (cấu trúc tương tự)
```

**Mỗi thư mục skill chứa:**
- `SKILL.md` — Định dạng cho Google Antigravity / Cursor / Codex CLI
- `*.skill` — Định dạng gốc của Claude Code
- `README.md` — Tài liệu riêng cho từng ngôn ngữ
- `knowledge/` — 13 file markdown chứa các mẫu lỗi

---

## Tương thích nền tảng

| Nền tảng | Đọc file | Thư mục Skill | Trạng thái |
|----------|----------|---------------|------------|
| **Claude Code** | `*.skill` | `~/.claude/skills/` | Hỗ trợ đầy đủ |
| **Google Antigravity** | `SKILL.md` | `~/.gemini/antigravity/skills/` | Hỗ trợ đầy đủ |
| **Cursor** | `SKILL.md` | Dự án `.cursor/skills/` | Tương thích |
| **Codex CLI** | `SKILL.md` | `~/.codex/skills/` | Tương thích |
| **VS Code Copilot** | `SKILL.md` | `.github/skills/` | Tương thích |

---

## Lệnh kích hoạt

| Ngôn ngữ | Đầy đủ | Rút gọn | Ngắn nhất |
|----------|--------|---------|-----------|
| Rust | `/engineering-failures-rust` | `/ef-rust` | `/efr` |
| Go | `/engineering-failures-go` | `/ef-go` | `/efg` |
| PHP | `/engineering-failures-php` | `/ef-php` | `/efp` |
| Node.js | `/engineering-failures-nodejs` | `/ef-node` | `/efn` |
| .NET | `/engineering-failures-dotnet` | `/ef-dotnet` | `/efd` |
| Java Spring Boot | `/engineering-failures-java-springboot` | `/ef-java` | `/efj` |

### Tham số

```
/ef-java              # Quét tất cả lĩnh vực
/ef-java 03           # Chỉ lĩnh vực 03 (Bảo mật)
/ef-java critical     # Chỉ mức nghiêm trọng CRITICAL
/ef-java all /path    # Quét thư mục cụ thể
```

---

## Cách hoạt động

1. **Phát hiện** — Skill xác định loại dự án của bạn (Cargo.toml, pom.xml, v.v.)
2. **Nạp** — Đọc các file kiến thức lĩnh vực liên quan (~90-142 mẫu mỗi ngôn ngữ)
3. **Quét** — Chạy các mẫu regex qua `grep`/`rg` trên mã nguồn của bạn
4. **Lọc** — Loại bỏ kết quả sai (comment, mã test, file tự sinh)
5. **Báo cáo** — Xuất kết quả sắp xếp theo mức nghiêm trọng kèm đề xuất sửa lỗi

---

## Câu hỏi thường gặp

**H: Công cụ này có tự sửa mã nguồn của tôi không?**
Đ: Không. Skill chỉ quét và báo cáo. Chúng không bao giờ tự động sửa mã nguồn.

**H: Tôi có thể chỉ dùng một ngôn ngữ không?**
Đ: Có. Chỉ cài đặt ngôn ngữ bạn cần: `./install.sh rust java`

**H: Cập nhật bằng cách nào?**
Đ: Chạy `git pull` nếu dùng symlink, hoặc chạy lại trình cài đặt.

**H: Nếu kết quả là false positive (báo nhầm) thì sao?**
Đ: Điều này là bình thường. Báo cáo có ghi chú về điều này. Hãy xem xét thủ công trước khi hành động.

**H: Tôi có thể thêm mẫu lỗi riêng không?**
Đ: Có! Chỉnh sửa các file `knowledge/*.md` để thêm mẫu tùy chỉnh.

**H: Nội dung kiến thức viết bằng tiếng gì?**
Đ: Tiếng Việt (có dấu đầy đủ) kết hợp thuật ngữ kỹ thuật tiếng Anh. Mã nguồn ví dụ và regex detection giữ nguyên tiếng Anh.

---

## Đóng góp

1. Fork kho mã nguồn này
2. Thêm mẫu lỗi vào file `knowledge/XX_Domain.md` phù hợp
3. Tuân theo định dạng mẫu hiện có (Vấn đề, Phát hiện, Giải pháp, Phòng ngừa)
4. Gửi Pull Request

---

## Giấy phép

Giấy phép MIT. Xem [LICENSE](LICENSE) để biết chi tiết.
