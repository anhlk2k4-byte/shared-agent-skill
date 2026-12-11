# Shared Agent Skills (Antigravity + Codex)

Bộ skill dùng chung cho Windows, quản lý bằng Git. Nội dung hướng dẫn bằng tiếng Anh ngắn gọn để hai agent dùng nhất quán; báo cáo với người dùng có thể bằng tiếng Việt.

## Mục tiêu

- Một nguồn gốc Git duy nhất.
- Sáu skill chuyên biệt, nạp theo nhu cầu.
- Cài global cho Codex và Antigravity, hoặc project-local.
- Không bắt agent đọc mọi tài liệu ở mọi lượt.
- Giữ chất lượng bằng xác minh theo phạm vi, không bỏ qua kiểm thử cần thiết.

## Cấu trúc

```text
shared-agent-skills/
├── core/                  # Quy tắc dùng chung; chỉ đọc khi cần
├── skills/                # Các skill theo chuẩn Agent Skills
├── templates/             # AGENTS.md và project context mẫu
├── scripts/               # PowerShell installer và validator
├── docs/                  # Hướng dẫn và quy tắc đo hiệu quả
└── VERSION
```

## Yêu cầu

- Windows 10/11
- PowerShell 5.1+ (PowerShell 7 cũng được)
- Git for Windows
- Codex CLI và/hoặc Antigravity đã cài

## 1. Đưa bộ này lên Git

Tạo một repository Git riêng (ví dụ `shared-agent-skills`) trên dịch vụ Git bạn đang dùng. Tại thư mục đã giải nén bộ này:

```powershell
git init
git add .
git commit -m "Initial shared agent skills"
git branch -M main
git remote add origin https://github.com/<YOUR-ACCOUNT>/shared-agent-skills.git
git push -u origin main
```

Thay `<YOUR-ACCOUNT>` bằng tài khoản/repository thực tế. Không đưa token truy cập Git vào script hoặc file trong repo.

## 2. Clone trên máy cần cài

```powershell
New-Item -ItemType Directory -Force "$HOME\source" | Out-Null
Set-Location "$HOME\source"
git clone https://github.com/<YOUR-ACCOUNT>/shared-agent-skills.git
Set-Location .\shared-agent-skills
```

Nếu repository private, đăng nhập Git theo cách thông thường của Git Credential Manager; không dán access token vào chat hoặc lưu trong repo.

## 3. Cài global cho cả hai agent

Mở PowerShell tại thư mục repo:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\Install-Global.ps1
```

Đường dẫn mặc định:
- Codex: `$HOME\.agents\skills`
- Antigravity: `$HOME\.gemini\config\skills`

Script chỉ copy/cập nhật sáu skill có trong repo; không xóa skill khác. Nếu thư mục skill cùng tên đã tồn tại, nội dung tương ứng sẽ được cập nhật. Hãy commit/backup thay đổi cá nhân trước khi đồng bộ.

## 4. Cài project-local (tùy chọn)

Xem trước các thay đổi mà không tạo thư mục hoặc ghi đè file:

```powershell
.\scripts\Install-Project.ps1 -ProjectPath "D:\work\my-project" -WhatIf
```

Chạy cài đặt sau khi xem preview:

```powershell
.\scripts\Install-Project.ps1 -ProjectPath "D:\work\my-project"
```

Project-local skill nằm trong `.agents/skills/` và được Git commit cùng dự án. Nếu cùng skill đã tồn tại ở global và project, tránh đặt tên trùng nếu bạn không muốn có hai bản cùng tên.

Script tạo `.agent-context/` và chỉ tạo `AGENTS.md` nếu file đó chưa tồn tại. Nó không ghi đè hướng dẫn hiện có. Skill có cùng tên sẽ được cập nhật; thư mục skill khác không bị xóa.

## 5. Kiểm tra

```powershell
.\scripts\Test-Skills.ps1
```

Kiểm tra đường dẫn cài đặt:

```powershell
.\scripts\Test-Install.ps1
```

Lệnh trên kiểm tra manifest của các skill cài global. Để kiểm tra bản project-local:

```powershell
.\scripts\Test-Install.ps1 -ProjectPath "D:\work\my-project"
```

Validator kiểm tra frontmatter `name` và `description`, đồng thời xác nhận `name` khớp với thư mục skill.

## 6. Cập nhật

```powershell
git pull --ff-only
.\scripts\Test-Skills.ps1
.\scripts\Install-Global.ps1
```

Để cập nhật project-local, chạy lại `Install-Project.ps1` với đúng `ProjectPath`.

## 7. Dùng trong agent

Mở terminal/IDE tại project và thử một yêu cầu nhỏ:
- “Use `project-analyzer` to inspect the project. Do not modify source files.”
- “Use `coding` to implement this narrowly scoped change and run relevant tests.”
- “Use `code-review` to review the current diff only. Do not edit files.”

Antigravity: skill có thể tự được chọn theo mô tả hoặc gọi bằng slash command `/<skill-name>`. Sau khi thêm skill khi CLI đang chạy, dùng `/skills reload` nếu phiên bản CLI hỗ trợ, hoặc mở phiên mới.

Codex: mở phiên mới tại repository. Skill được phát hiện từ thư mục `.agents/skills` hoặc thư mục user `~/.agents/skills`. Có thể gọi skill theo tên trong prompt; dùng `/skills` nếu phiên bản CLI có selector tương ứng.

## Token policy

Agent luôn thấy metadata tên/mô tả của skill; phần hướng dẫn đầy đủ chỉ nên được nạp khi skill liên quan. Không yêu cầu agent đọc tất cả sáu `SKILL.md` ở đầu mỗi tác vụ. Xem `docs/TOKEN-AND-QUALITY.md`.

## Lưu ý

- Đây là bộ khung dùng chung, không phải bảo đảm mọi tính năng slash command giống hệt nhau giữa hai agent.
- Antigravity có thể có giới hạn kích thước và ngân sách customization theo phiên bản; giữ `SKILL.md` ngắn.
- Không lưu secrets, dữ liệu cá nhân, log lớn hoặc toàn bộ source code trong project context.
- Agent phải tuân thủ yêu cầu xác nhận của người dùng và quy tắc an toàn của môi trường.
