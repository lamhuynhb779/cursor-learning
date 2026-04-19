---
name: skill-creator
description: Tạo mới, chỉnh sửa, cải thiện hoặc kiểm định AgentSkills. Dùng khi cần tạo skill từ đầu hoặc khi được yêu cầu cải thiện, review, audit, dọn dẹp skill hiện có hay file SKILL.md. Cũng dùng khi cần chỉnh sửa/tái cấu trúc thư mục skill (di chuyển file sang references/ hoặc scripts/, xóa nội dung cũ, kiểm tra theo đặc tả AgentSkills). Kích hoạt với các cụm như "create a skill", "author a skill", "tidy up a skill", "improve this skill", "review the skill", "clean up the skill", "audit the skill".
---

# Skill Creator

Skill này cung cấp hướng dẫn để tạo skill hiệu quả.

## Về Skills

Skills là các gói mô-đun, tự chứa, mở rộng năng lực của Codex bằng cách cung cấp
kiến thức chuyên biệt, quy trình làm việc và công cụ. Hãy coi chúng như "hướng dẫn onboarding"
cho từng domain hoặc tác vụ cụ thể - chúng biến Codex từ một agent đa dụng thành một agent
chuyên biệt, có kiến thức quy trình mà không mô hình nào có thể luôn nắm đầy đủ.

### Skills cung cấp gì

1. Quy trình chuyên biệt - Quy trình nhiều bước cho các domain cụ thể
2. Tích hợp công cụ - Hướng dẫn làm việc với định dạng file hoặc API cụ thể
3. Chuyên môn domain - Kiến thức nội bộ công ty, schema, business logic
4. Tài nguyên đi kèm - Script, tài liệu tham chiếu, và asset cho tác vụ phức tạp/lặp lại

## Nguyên tắc cốt lõi

### Càng ngắn gọn càng tốt

Context window là tài nguyên dùng chung. Skills chia sẻ context window với mọi thứ Codex cần:
system prompt, lịch sử hội thoại, metadata của các Skill khác, và yêu cầu thực tế từ người dùng.

**Giả định mặc định: Codex đã rất thông minh.** Chỉ thêm ngữ cảnh mà Codex chưa có.
Luôn tự hỏi: "Codex thật sự cần phần giải thích này không?" và "Đoạn này có xứng đáng với chi phí token không?"

Ưu tiên ví dụ ngắn gọn hơn là giải thích dài dòng.

### Chọn mức độ tự do phù hợp

Điều chỉnh mức độ cụ thể theo độ mong manh và độ biến thiên của tác vụ:

**Tự do cao (hướng dẫn dạng văn bản)**: Dùng khi có nhiều cách làm hợp lệ, quyết định phụ thuộc ngữ cảnh, hoặc cần heuristic để định hướng.

**Tự do trung bình (giả mã hoặc script có tham số)**: Dùng khi đã có pattern ưu tiên, vẫn chấp nhận biến thể, hoặc hành vi phụ thuộc cấu hình.

**Tự do thấp (script cụ thể, ít tham số)**: Dùng khi thao tác dễ lỗi, cần tính nhất quán cao, hoặc phải đi theo chuỗi bước cố định.

Hình dung Codex đang đi tìm đường: cầu hẹp có vực sâu thì cần lan can rõ ràng (tự do thấp), còn cánh đồng rộng thì có thể đi nhiều hướng (tự do cao).

### Cấu trúc của một Skill

Mỗi skill gồm một file SKILL.md bắt buộc và các tài nguyên đi kèm tùy chọn:

```
skill-name/
├── SKILL.md (bắt buộc)
│   ├── YAML frontmatter metadata (bắt buộc)
│   │   ├── name: (bắt buộc)
│   │   └── description: (bắt buộc)
│   └── Hướng dẫn Markdown (bắt buộc)
└── Tài nguyên đi kèm (tùy chọn)
    ├── scripts/          - Mã có thể chạy (deploy.sh, validate.py) (Python/Bash/etc.)
    ├── references/       - Tài liệu để nạp vào context khi cần (REFERENCE.md)
    └── assets/           - File dùng trong output (template, icon, font, json, v.v.)
```

#### SKILL.md (bắt buộc)

Mỗi SKILL.md gồm:

- **Frontmatter** (YAML): Chứa `name` và `description`. Đây là hai trường duy nhất Codex đọc để quyết định khi nào skill được dùng, nên cần mô tả rõ skill là gì và khi nào nên dùng.
- **Body** (Markdown): Hướng dẫn sử dụng skill. Chỉ được nạp SAU KHI skill được kích hoạt (nếu có).

#### Tài nguyên đi kèm (tùy chọn)

##### Scripts (`scripts/`)

Mã thực thi (Python/Bash/etc.) cho các tác vụ cần độ tin cậy xác định hoặc bị viết lại nhiều lần.

- **Khi nào nên có**: Khi cùng một đoạn mã bị viết lại lặp đi lặp lại hoặc cần độ tin cậy xác định
- **Ví dụ**: `scripts/rotate_pdf.py` cho tác vụ xoay PDF
- **Lợi ích**: Tiết kiệm token, xác định, có thể chạy mà không cần nạp vào context
- **Lưu ý**: Codex vẫn có thể cần đọc script để vá/chỉnh theo môi trường

##### References (`references/`)

Tài liệu và nội dung tham chiếu để nạp khi cần nhằm hỗ trợ quá trình suy nghĩ và thực thi của Codex.

- **Khi nào nên có**: Khi có tài liệu Codex cần tham chiếu trong lúc làm việc
- **Ví dụ**: `references/finance.md` cho schema tài chính, `references/mnda.md` cho mẫu NDA công ty, `references/policies.md` cho chính sách nội bộ, `references/api_docs.md` cho đặc tả API
- **Use case**: Schema CSDL, tài liệu API, kiến thức domain, chính sách công ty, hướng dẫn quy trình chi tiết
- **Lợi ích**: Giữ SKILL.md gọn, chỉ nạp khi Codex thấy cần
- **Best practice**: Nếu file lớn (>10k từ), thêm pattern tìm kiếm grep trong SKILL.md
- **Tránh trùng lặp**: Thông tin chỉ nên nằm ở SKILL.md hoặc file references, không phải cả hai. Ưu tiên references cho thông tin chi tiết trừ khi thực sự cốt lõi - cách này giữ SKILL.md gọn mà vẫn dễ tìm. Chỉ để lại hướng dẫn quy trình thiết yếu trong SKILL.md; chuyển tài liệu chi tiết, schema, ví dụ sang references.

##### Assets (`assets/`)

File không nhằm nạp vào context, mà được dùng trong output mà Codex tạo ra.

- **Khi nào nên có**: Khi skill cần file để dùng trong đầu ra cuối cùng
- **Ví dụ**: `assets/logo.png` cho brand asset, `assets/slides.pptx` cho template PowerPoint, `assets/frontend-template/` cho boilerplate HTML/React, `assets/font.ttf` cho typography
- **Use case**: Template, ảnh, icon, boilerplate code, font, tài liệu mẫu để copy/chỉnh sửa
- **Lợi ích**: Tách tài nguyên output khỏi tài liệu, cho phép Codex dùng file mà không cần nạp vào context

#### Những gì KHÔNG nên đưa vào Skill

Một skill chỉ nên chứa file thiết yếu trực tiếp phục vụ chức năng của nó. KHÔNG tạo tài liệu thừa hoặc file phụ trợ, ví dụ:

- README.md
- INSTALLATION_GUIDE.md
- QUICK_REFERENCE.md
- CHANGELOG.md
- v.v.

Skill chỉ nên chứa thông tin cần để một AI agent hoàn thành công việc. Không nên chứa ngữ cảnh phụ về quá trình tạo skill, thủ tục setup/test, tài liệu hướng người dùng, v.v. Việc tạo thêm tài liệu không cần thiết chỉ làm rối và khó hiểu.

### Nguyên tắc Progressive Disclosure

Skills dùng hệ thống nạp 3 tầng để quản lý context hiệu quả:

1. **Metadata (name + description)** - Luôn có trong context (~100 từ)
2. **Body của SKILL.md** - Khi skill được kích hoạt (<5k từ)
3. **Tài nguyên đi kèm** - Nạp khi Codex cần (gần như không giới hạn vì script có thể chạy mà không cần nạp vào context window)

#### Pattern Progressive Disclosure

Giữ phần body của SKILL.md ở mức thiết yếu và dưới 500 dòng để giảm phình context. Tách nội dung sang file riêng khi gần chạm ngưỡng. Khi tách, bắt buộc tham chiếu rõ từ SKILL.md và nêu rõ khi nào cần đọc, để người dùng skill biết các file đó tồn tại và khi nào nên dùng.

**Nguyên tắc then chốt:** Khi một skill hỗ trợ nhiều biến thể/framework/tùy chọn, chỉ giữ workflow lõi và hướng dẫn chọn trong SKILL.md. Chuyển chi tiết theo biến thể (pattern, ví dụ, cấu hình) sang references riêng.

**Pattern 1: Hướng dẫn tổng quan + references**

```markdown
# PDF Processing

## Quick start

Extract text with pdfplumber:
[code example]

## Advanced features

- **Form filling**: See [FORMS.md](FORMS.md) for complete guide
- **API reference**: See [REFERENCE.md](REFERENCE.md) for all methods
- **Examples**: See [EXAMPLES.md](EXAMPLES.md) for common patterns
```

Codex chỉ nạp FORMS.md, REFERENCE.md, hoặc EXAMPLES.md khi cần.

**Pattern 2: Tổ chức theo domain**

Với skill có nhiều domain, tổ chức theo domain để tránh nạp context không liên quan:

```
bigquery-skill/
├── SKILL.md (tổng quan và điều hướng)
└── reference/
    ├── finance.md (doanh thu, chỉ số billing)
    ├── sales.md (cơ hội, pipeline)
    ├── product.md (sử dụng API, tính năng)
    └── marketing.md (chiến dịch, attribution)
```

Khi người dùng hỏi về chỉ số sales, Codex chỉ đọc sales.md.

Tương tự, với skill hỗ trợ nhiều framework/biến thể, tổ chức theo biến thể:

```
cloud-deploy/
├── SKILL.md (workflow + chọn nhà cung cấp)
└── references/
    ├── aws.md (pattern triển khai AWS)
    ├── gcp.md (pattern triển khai GCP)
    └── azure.md (pattern triển khai Azure)
```

Khi người dùng chọn AWS, Codex chỉ đọc aws.md.

**Pattern 3: Chi tiết theo điều kiện**

Hiển thị nội dung cơ bản, liên kết sang nội dung nâng cao:

```markdown
# DOCX Processing

## Creating documents

Use docx-js for new documents. See [DOCX-JS.md](DOCX-JS.md).

## Editing documents

For simple edits, modify the XML directly.

**For tracked changes**: See [REDLINING.md](REDLINING.md)
**For OOXML details**: See [OOXML.md](OOXML.md)
```

Codex chỉ đọc REDLINING.md hoặc OOXML.md khi người dùng cần các tính năng đó.

**Hướng dẫn quan trọng:**

- **Tránh references lồng quá sâu** - Giữ references ở 1 cấp so với SKILL.md. Tất cả file tham chiếu nên được link trực tiếp từ SKILL.md.
- **Cấu trúc file tham chiếu dài** - Với file dài hơn 100 dòng, thêm mục lục ở đầu để Codex thấy toàn cảnh khi preview.

## Quy trình tạo Skill

Việc tạo skill gồm các bước:

1. Hiểu skill bằng ví dụ cụ thể
2. Lên kế hoạch nội dung tái sử dụng (scripts, references, assets)
3. Khởi tạo skill (chạy init_skill.py)
4. Chỉnh sửa skill (triển khai tài nguyên và viết SKILL.md)
5. Đóng gói skill (chạy package_skill.py)
6. Lặp cải tiến theo sử dụng thực tế

Làm theo đúng thứ tự, chỉ bỏ qua bước khi có lý do rõ ràng là không áp dụng.

### Đặt tên Skill

- Chỉ dùng chữ thường, số, và dấu gạch ngang; chuẩn hóa tiêu đề người dùng cung cấp về dạng hyphen-case (ví dụ: "Plan Mode" -> `plan-mode`).
- Khi tạo tên, giữ dưới 64 ký tự (chữ, số, gạch ngang).
- Ưu tiên cụm ngắn, bắt đầu bằng động từ mô tả hành động.
- Namespace theo công cụ khi giúp rõ nghĩa hoặc dễ trigger hơn (ví dụ: `gh-address-comments`, `linear-address-issue`).
- Đặt tên thư mục skill đúng bằng tên skill.

### Bước 1: Hiểu Skill bằng ví dụ cụ thể

Chỉ bỏ qua bước này khi pattern sử dụng của skill đã rất rõ. Ngay cả khi làm trên skill có sẵn, bước này vẫn hữu ích.

Để tạo skill hiệu quả, cần hiểu rõ các ví dụ cụ thể về cách skill sẽ được dùng. Hiểu biết này có thể đến từ ví dụ trực tiếp từ người dùng hoặc ví dụ tự tạo rồi xác nhận lại với người dùng.

Ví dụ khi xây skill chỉnh ảnh, câu hỏi phù hợp gồm:

- "Skill chỉnh ảnh cần hỗ trợ những chức năng nào? Sửa ảnh, xoay ảnh, còn gì nữa?"
- "Bạn có thể cho vài ví dụ cách skill này sẽ được dùng không?"
- "Mình hình dung user có thể nói kiểu 'Xóa mắt đỏ trong ảnh này' hoặc 'Xoay ảnh này'. Còn cách dùng nào khác bạn mong đợi không?"
- "Người dùng sẽ nói gì để skill này được kích hoạt?"

Để tránh làm người dùng quá tải, không hỏi quá nhiều trong một tin nhắn. Bắt đầu bằng câu hỏi quan trọng nhất rồi hỏi tiếp khi cần.

Kết thúc bước này khi đã có hiểu biết rõ về chức năng skill cần hỗ trợ.

### Bước 2: Lên kế hoạch nội dung Skill tái sử dụng

Để biến ví dụ cụ thể thành skill hiệu quả, phân tích từng ví dụ bằng cách:

1. Nghĩ cách thực hiện ví dụ từ đầu
2. Xác định script, references, assets nào hữu ích khi lặp lại workflow đó

Ví dụ: Khi xây `pdf-editor` để xử lý yêu cầu như "Giúp tôi xoay PDF này", phân tích cho thấy:

1. Xoay PDF cần viết lại cùng đoạn code mỗi lần
2. Nên lưu script `scripts/rotate_pdf.py` trong skill

Ví dụ: Khi thiết kế `frontend-webapp-builder` cho các yêu cầu như "Làm app todo" hoặc "Làm dashboard theo dõi số bước", phân tích cho thấy:

1. Viết frontend webapp luôn cần boilerplate HTML/React giống nhau
2. Nên lưu template `assets/hello-world/` chứa bộ file boilerplate HTML/React

Ví dụ: Khi xây skill `big-query` để xử lý câu hỏi như "Hôm nay có bao nhiêu user đăng nhập?", phân tích cho thấy:

1. Query BigQuery thường phải khám phá lại schema bảng và quan hệ mỗi lần
2. Nên có `references/schema.md` mô tả schema bảng

Để chốt nội dung skill, hãy phân tích từng ví dụ cụ thể để tạo danh sách tài nguyên tái sử dụng cần đưa vào: scripts, references, assets.

### Bước 3: Khởi tạo Skill

Đến đây là lúc tạo skill thực sự.

Chỉ bỏ qua bước này nếu skill đã tồn tại và chỉ cần lặp cải tiến hoặc đóng gói. Khi đó, tiếp tục bước kế tiếp.

Khi tạo skill mới từ đầu, luôn chạy script `init_skill.py`. Script này tạo sẵn khung thư mục skill gồm đầy đủ thành phần bắt buộc, giúp quá trình tạo skill nhanh và ổn định hơn.

Cách dùng:

```bash
scripts/init_skill.py <skill-name> --path <output-directory> [--resources scripts,references,assets] [--examples]
```

Ví dụ:

```bash
scripts/init_skill.py my-skill --path skills/public
scripts/init_skill.py my-skill --path skills/public --resources scripts,references
scripts/init_skill.py my-skill --path skills/public --resources scripts --examples
```

Script sẽ:

- Tạo thư mục skill tại đường dẫn chỉ định
- Tạo template SKILL.md với frontmatter đúng và placeholder TODO
- Tùy chọn tạo thư mục tài nguyên theo `--resources`
- Tùy chọn thêm file ví dụ khi có `--examples`

Sau khi khởi tạo, tùy chỉnh SKILL.md và thêm tài nguyên cần thiết. Nếu dùng `--examples`, thay thế hoặc xóa các file placeholder.

### Bước 4: Chỉnh sửa Skill

Khi chỉnh skill (mới tạo hoặc đã có), nhớ rằng skill này được tạo cho một instance Codex khác sử dụng. Hãy thêm thông tin hữu ích và không hiển nhiên với Codex. Cân nhắc kiến thức quy trình, chi tiết theo domain, hoặc asset tái sử dụng nào giúp Codex khác làm việc hiệu quả hơn.

#### Học các pattern thiết kế đã được kiểm chứng

Tham khảo các hướng dẫn này theo nhu cầu của skill:

- **Quy trình nhiều bước**: Xem references/workflows.md cho workflow tuần tự và logic điều kiện
- **Định dạng đầu ra cụ thể hoặc chuẩn chất lượng**: Xem references/output-patterns.md cho pattern template và ví dụ

Các file này chứa best practice đã được kiểm chứng cho thiết kế skill hiệu quả.

#### Bắt đầu từ nội dung Skill tái sử dụng

Khi bắt đầu triển khai, hãy làm từ các tài nguyên tái sử dụng đã xác định: file `scripts/`, `references/`, và `assets/`. Lưu ý bước này có thể cần đầu vào từ người dùng. Ví dụ, khi triển khai `brand-guidelines`, người dùng có thể cần cung cấp brand asset/template để lưu vào `assets/`, hoặc tài liệu để lưu vào `references/`.

Script được thêm vào phải được test bằng cách chạy thực tế để bảo đảm không có lỗi và output đúng kỳ vọng. Nếu có nhiều script tương tự, chỉ cần test mẫu đại diện để cân bằng độ tin cậy và thời gian hoàn thành.

Nếu đã dùng `--examples`, xóa các file placeholder không cần thiết. Chỉ tạo thư mục tài nguyên thật sự cần.

#### Cập nhật SKILL.md

**Hướng dẫn viết:** Luôn dùng dạng mệnh lệnh/nguyên mẫu.

##### Frontmatter

Viết YAML frontmatter với `name` và `description`:

- `name`: Tên skill
- `description`: Cơ chế kích hoạt chính của skill, giúp Codex hiểu khi nào nên dùng.
  - Bao gồm cả skill làm gì và trigger/ngữ cảnh cụ thể để dùng.
  - Đưa toàn bộ thông tin "khi nào dùng" vào đây - không để trong body. Body chỉ nạp sau khi trigger, nên mục "When to Use This Skill" trong body không giúp Codex ở giai đoạn quyết định kích hoạt.
  - Ví dụ description cho skill `docx`: "Comprehensive document creation, editing, and analysis with support for tracked changes, comments, formatting preservation, and text extraction. Use when Codex needs to work with professional documents (.docx files) for: (1) Creating new documents, (2) Modifying or editing content, (3) Working with tracked changes, (4) Adding comments, or any other document tasks"

Không thêm trường nào khác trong YAML frontmatter.

##### Body

Viết hướng dẫn sử dụng skill và các tài nguyên đi kèm.

### Bước 5: Đóng gói Skill

Khi hoàn tất phát triển skill, cần đóng gói thành file `.skill` để chia sẻ cho người dùng. Quá trình đóng gói sẽ tự động kiểm định skill trước để bảo đảm đáp ứng đầy đủ yêu cầu:

```bash
scripts/package_skill.py <path/to/skill-folder>
```

Tùy chọn chỉ định thư mục output:

```bash
scripts/package_skill.py <path/to/skill-folder> ./dist
```

Script đóng gói sẽ:

1. **Kiểm định** skill tự động, bao gồm:
   - Định dạng YAML frontmatter và các trường bắt buộc
   - Quy ước đặt tên skill và cấu trúc thư mục
   - Mức độ đầy đủ/chất lượng của description
   - Tổ chức file và liên kết tài nguyên

2. **Đóng gói** skill nếu kiểm định đạt, tạo file `.skill` theo tên skill (ví dụ `my-skill.skill`) bao gồm toàn bộ file và giữ đúng cấu trúc thư mục để phân phối. File `.skill` là file zip với phần mở rộng `.skill`.

   Hạn chế bảo mật: symlink sẽ bị từ chối và đóng gói thất bại nếu phát hiện bất kỳ symlink nào.

Nếu kiểm định thất bại, script sẽ báo lỗi và thoát mà không tạo gói. Hãy sửa lỗi rồi chạy lại lệnh đóng gói.

### Bước 6: Lặp cải tiến

Sau khi test skill, người dùng có thể yêu cầu cải thiện. Điều này thường xảy ra ngay sau khi dùng skill, khi còn ngữ cảnh tươi mới về hiệu năng thực tế.

**Workflow lặp cải tiến:**

1. Dùng skill trên tác vụ thực tế
2. Nhận ra điểm khó khăn hoặc thiếu hiệu quả
3. Xác định cách cập nhật SKILL.md hoặc tài nguyên đi kèm
4. Triển khai thay đổi và test lại
---
name: skill-creator
description: Create, edit, improve, or audit AgentSkills. Use when creating a new skill from scratch or when asked to improve, review, audit, tidy up, or clean up an existing skill or SKILL.md file. Also use when editing or restructuring a skill directory (moving files to references/ or scripts/, removing stale content, validating against the AgentSkills spec). Triggers on phrases like "create a skill", "author a skill", "tidy up a skill", "improve this skill", "review the skill", "clean up the skill", "audit the skill".
---

# Skill Creator

This skill provides guidance for creating effective skills.

## About Skills

Skills are modular, self-contained packages that extend Codex's capabilities by providing
specialized knowledge, workflows, and tools. Think of them as "onboarding guides" for specific
domains or tasks—they transform Codex from a general-purpose agent into a specialized agent
equipped with procedural knowledge that no model can fully possess.

### What Skills Provide

1. Specialized workflows - Multi-step procedures for specific domains
2. Tool integrations - Instructions for working with specific file formats or APIs
3. Domain expertise - Company-specific knowledge, schemas, business logic
4. Bundled resources - Scripts, references, and assets for complex and repetitive tasks

## Core Principles

### Concise is Key

The context window is a public good. Skills share the context window with everything else Codex needs: system prompt, conversation history, other Skills' metadata, and the actual user request.

**Default assumption: Codex is already very smart.** Only add context Codex doesn't already have. Challenge each piece of information: "Does Codex really need this explanation?" and "Does this paragraph justify its token cost?"

Prefer concise examples over verbose explanations.

### Set Appropriate Degrees of Freedom

Match the level of specificity to the task's fragility and variability:

**High freedom (text-based instructions)**: Use when multiple approaches are valid, decisions depend on context, or heuristics guide the approach.

**Medium freedom (pseudocode or scripts with parameters)**: Use when a preferred pattern exists, some variation is acceptable, or configuration affects behavior.

**Low freedom (specific scripts, few parameters)**: Use when operations are fragile and error-prone, consistency is critical, or a specific sequence must be followed.

Think of Codex as exploring a path: a narrow bridge with cliffs needs specific guardrails (low freedom), while an open field allows many routes (high freedom).

### Anatomy of a Skill

Every skill consists of a required SKILL.md file and optional bundled resources:

```
skill-name/
├── SKILL.md (required)
│   ├── YAML frontmatter metadata (required)
│   │   ├── name: (required)
│   │   └── description: (required)
│   └── Markdown instructions (required)
└── Bundled Resources (optional)
    ├── scripts/          - Executable code (Python/Bash/etc.)
    ├── references/       - Documentation intended to be loaded into context as needed
    └── assets/           - Files used in output (templates, icons, fonts, etc.)
```

#### SKILL.md (required)

Every SKILL.md consists of:

- **Frontmatter** (YAML): Contains `name` and `description` fields. These are the only fields that Codex reads to determine when the skill gets used, thus it is very important to be clear and comprehensive in describing what the skill is, and when it should be used.
- **Body** (Markdown): Instructions and guidance for using the skill. Only loaded AFTER the skill triggers (if at all).

#### Bundled Resources (optional)

##### Scripts (`scripts/`)

Executable code (Python/Bash/etc.) for tasks that require deterministic reliability or are repeatedly rewritten.

- **When to include**: When the same code is being rewritten repeatedly or deterministic reliability is needed
- **Example**: `scripts/rotate_pdf.py` for PDF rotation tasks
- **Benefits**: Token efficient, deterministic, may be executed without loading into context
- **Note**: Scripts may still need to be read by Codex for patching or environment-specific adjustments

##### References (`references/`)

Documentation and reference material intended to be loaded as needed into context to inform Codex's process and thinking.

- **When to include**: For documentation that Codex should reference while working
- **Examples**: `references/finance.md` for financial schemas, `references/mnda.md` for company NDA template, `references/policies.md` for company policies, `references/api_docs.md` for API specifications
- **Use cases**: Database schemas, API documentation, domain knowledge, company policies, detailed workflow guides
- **Benefits**: Keeps SKILL.md lean, loaded only when Codex determines it's needed
- **Best practice**: If files are large (>10k words), include grep search patterns in SKILL.md
- **Avoid duplication**: Information should live in either SKILL.md or references files, not both. Prefer references files for detailed information unless it's truly core to the skill—this keeps SKILL.md lean while making information discoverable without hogging the context window. Keep only essential procedural instructions and workflow guidance in SKILL.md; move detailed reference material, schemas, and examples to references files.

##### Assets (`assets/`)

Files not intended to be loaded into context, but rather used within the output Codex produces.

- **When to include**: When the skill needs files that will be used in the final output
- **Examples**: `assets/logo.png` for brand assets, `assets/slides.pptx` for PowerPoint templates, `assets/frontend-template/` for HTML/React boilerplate, `assets/font.ttf` for typography
- **Use cases**: Templates, images, icons, boilerplate code, fonts, sample documents that get copied or modified
- **Benefits**: Separates output resources from documentation, enables Codex to use files without loading them into context

#### What to Not Include in a Skill

A skill should only contain essential files that directly support its functionality. Do NOT create extraneous documentation or auxiliary files, including:

- README.md
- INSTALLATION_GUIDE.md
- QUICK_REFERENCE.md
- CHANGELOG.md
- etc.

The skill should only contain the information needed for an AI agent to do the job at hand. It should not contain auxiliary context about the process that went into creating it, setup and testing procedures, user-facing documentation, etc. Creating additional documentation files just adds clutter and confusion.

### Progressive Disclosure Design Principle

Skills use a three-level loading system to manage context efficiently:

1. **Metadata (name + description)** - Always in context (~100 words)
2. **SKILL.md body** - When skill triggers (<5k words)
3. **Bundled resources** - As needed by Codex (Unlimited because scripts can be executed without reading into context window)

#### Progressive Disclosure Patterns

Keep SKILL.md body to the essentials and under 500 lines to minimize context bloat. Split content into separate files when approaching this limit. When splitting out content into other files, it is very important to reference them from SKILL.md and describe clearly when to read them, to ensure the reader of the skill knows they exist and when to use them.

**Key principle:** When a skill supports multiple variations, frameworks, or options, keep only the core workflow and selection guidance in SKILL.md. Move variant-specific details (patterns, examples, configuration) into separate reference files.

**Pattern 1: High-level guide with references**

```markdown
# PDF Processing

## Quick start

Extract text with pdfplumber:
[code example]

## Advanced features

- **Form filling**: See [FORMS.md](FORMS.md) for complete guide
- **API reference**: See [REFERENCE.md](REFERENCE.md) for all methods
- **Examples**: See [EXAMPLES.md](EXAMPLES.md) for common patterns
```

Codex loads FORMS.md, REFERENCE.md, or EXAMPLES.md only when needed.

**Pattern 2: Domain-specific organization**

For Skills with multiple domains, organize content by domain to avoid loading irrelevant context:

```
bigquery-skill/
├── SKILL.md (overview and navigation)
└── reference/
    ├── finance.md (revenue, billing metrics)
    ├── sales.md (opportunities, pipeline)
    ├── product.md (API usage, features)
    └── marketing.md (campaigns, attribution)
```

When a user asks about sales metrics, Codex only reads sales.md.

Similarly, for skills supporting multiple frameworks or variants, organize by variant:

```
cloud-deploy/
├── SKILL.md (workflow + provider selection)
└── references/
    ├── aws.md (AWS deployment patterns)
    ├── gcp.md (GCP deployment patterns)
    └── azure.md (Azure deployment patterns)
```

When the user chooses AWS, Codex only reads aws.md.

**Pattern 3: Conditional details**

Show basic content, link to advanced content:

```markdown
# DOCX Processing

## Creating documents

Use docx-js for new documents. See [DOCX-JS.md](DOCX-JS.md).

## Editing documents

For simple edits, modify the XML directly.

**For tracked changes**: See [REDLINING.md](REDLINING.md)
**For OOXML details**: See [OOXML.md](OOXML.md)
```

Codex reads REDLINING.md or OOXML.md only when the user needs those features.

**Important guidelines:**

- **Avoid deeply nested references** - Keep references one level deep from SKILL.md. All reference files should link directly from SKILL.md.
- **Structure longer reference files** - For files longer than 100 lines, include a table of contents at the top so Codex can see the full scope when previewing.

## Skill Creation Process

Skill creation involves these steps:

1. Understand the skill with concrete examples
2. Plan reusable skill contents (scripts, references, assets)
3. Initialize the skill (run init_skill.py)
4. Edit the skill (implement resources and write SKILL.md)
5. Package the skill (run package_skill.py)
6. Iterate based on real usage

Follow these steps in order, skipping only if there is a clear reason why they are not applicable.

### Skill Naming

- Use lowercase letters, digits, and hyphens only; normalize user-provided titles to hyphen-case (e.g., "Plan Mode" -> `plan-mode`).
- When generating names, generate a name under 64 characters (letters, digits, hyphens).
- Prefer short, verb-led phrases that describe the action.
- Namespace by tool when it improves clarity or triggering (e.g., `gh-address-comments`, `linear-address-issue`).
- Name the skill folder exactly after the skill name.

### Step 1: Understanding the Skill with Concrete Examples

Skip this step only when the skill's usage patterns are already clearly understood. It remains valuable even when working with an existing skill.

To create an effective skill, clearly understand concrete examples of how the skill will be used. This understanding can come from either direct user examples or generated examples that are validated with user feedback.

For example, when building an image-editor skill, relevant questions include:

- "What functionality should the image-editor skill support? Editing, rotating, anything else?"
- "Can you give some examples of how this skill would be used?"
- "I can imagine users asking for things like 'Remove the red-eye from this image' or 'Rotate this image'. Are there other ways you imagine this skill being used?"
- "What would a user say that should trigger this skill?"

To avoid overwhelming users, avoid asking too many questions in a single message. Start with the most important questions and follow up as needed for better effectiveness.

Conclude this step when there is a clear sense of the functionality the skill should support.

### Step 2: Planning the Reusable Skill Contents

To turn concrete examples into an effective skill, analyze each example by:

1. Considering how to execute on the example from scratch
2. Identifying what scripts, references, and assets would be helpful when executing these workflows repeatedly

Example: When building a `pdf-editor` skill to handle queries like "Help me rotate this PDF," the analysis shows:

1. Rotating a PDF requires re-writing the same code each time
2. A `scripts/rotate_pdf.py` script would be helpful to store in the skill

Example: When designing a `frontend-webapp-builder` skill for queries like "Build me a todo app" or "Build me a dashboard to track my steps," the analysis shows:

1. Writing a frontend webapp requires the same boilerplate HTML/React each time
2. An `assets/hello-world/` template containing the boilerplate HTML/React project files would be helpful to store in the skill

Example: When building a `big-query` skill to handle queries like "How many users have logged in today?" the analysis shows:

1. Querying BigQuery requires re-discovering the table schemas and relationships each time
2. A `references/schema.md` file documenting the table schemas would be helpful to store in the skill

To establish the skill's contents, analyze each concrete example to create a list of the reusable resources to include: scripts, references, and assets.

### Step 3: Initializing the Skill

At this point, it is time to actually create the skill.

Skip this step only if the skill being developed already exists, and iteration or packaging is needed. In this case, continue to the next step.

When creating a new skill from scratch, always run the `init_skill.py` script. The script conveniently generates a new template skill directory that automatically includes everything a skill requires, making the skill creation process much more efficient and reliable.

Usage:

```bash
scripts/init_skill.py <skill-name> --path <output-directory> [--resources scripts,references,assets] [--examples]
```

Examples:

```bash
scripts/init_skill.py my-skill --path skills/public
scripts/init_skill.py my-skill --path skills/public --resources scripts,references
scripts/init_skill.py my-skill --path skills/public --resources scripts --examples
```

The script:

- Creates the skill directory at the specified path
- Generates a SKILL.md template with proper frontmatter and TODO placeholders
- Optionally creates resource directories based on `--resources`
- Optionally adds example files when `--examples` is set

After initialization, customize the SKILL.md and add resources as needed. If you used `--examples`, replace or delete placeholder files.

### Step 4: Edit the Skill

When editing the (newly-generated or existing) skill, remember that the skill is being created for another instance of Codex to use. Include information that would be beneficial and non-obvious to Codex. Consider what procedural knowledge, domain-specific details, or reusable assets would help another Codex instance execute these tasks more effectively.

#### Learn Proven Design Patterns

Consult these helpful guides based on your skill's needs:

- **Multi-step processes**: See references/workflows.md for sequential workflows and conditional logic
- **Specific output formats or quality standards**: See references/output-patterns.md for template and example patterns

These files contain established best practices for effective skill design.

#### Start with Reusable Skill Contents

To begin implementation, start with the reusable resources identified above: `scripts/`, `references/`, and `assets/` files. Note that this step may require user input. For example, when implementing a `brand-guidelines` skill, the user may need to provide brand assets or templates to store in `assets/`, or documentation to store in `references/`.

Added scripts must be tested by actually running them to ensure there are no bugs and that the output matches what is expected. If there are many similar scripts, only a representative sample needs to be tested to ensure confidence that they all work while balancing time to completion.

If you used `--examples`, delete any placeholder files that are not needed for the skill. Only create resource directories that are actually required.

#### Update SKILL.md

**Writing Guidelines:** Always use imperative/infinitive form.

##### Frontmatter

Write the YAML frontmatter with `name` and `description`:

- `name`: The skill name
- `description`: This is the primary triggering mechanism for your skill, and helps Codex understand when to use the skill.
  - Include both what the Skill does and specific triggers/contexts for when to use it.
  - Include all "when to use" information here - Not in the body. The body is only loaded after triggering, so "When to Use This Skill" sections in the body are not helpful to Codex.
  - Example description for a `docx` skill: "Comprehensive document creation, editing, and analysis with support for tracked changes, comments, formatting preservation, and text extraction. Use when Codex needs to work with professional documents (.docx files) for: (1) Creating new documents, (2) Modifying or editing content, (3) Working with tracked changes, (4) Adding comments, or any other document tasks"

Do not include any other fields in YAML frontmatter.

##### Body

Write instructions for using the skill and its bundled resources.

### Step 5: Packaging a Skill

Once development of the skill is complete, it must be packaged into a distributable .skill file that gets shared with the user. The packaging process automatically validates the skill first to ensure it meets all requirements:

```bash
scripts/package_skill.py <path/to/skill-folder>
```

Optional output directory specification:

```bash
scripts/package_skill.py <path/to/skill-folder> ./dist
```

The packaging script will:

1. **Validate** the skill automatically, checking:
   - YAML frontmatter format and required fields
   - Skill naming conventions and directory structure
   - Description completeness and quality
   - File organization and resource references

2. **Package** the skill if validation passes, creating a .skill file named after the skill (e.g., `my-skill.skill`) that includes all files and maintains the proper directory structure for distribution. The .skill file is a zip file with a .skill extension.

   Security restriction: symlinks are rejected and packaging fails when any symlink is present.

If validation fails, the script will report the errors and exit without creating a package. Fix any validation errors and run the packaging command again.

### Step 6: Iterate

After testing the skill, users may request improvements. Often this happens right after using the skill, with fresh context of how the skill performed.

**Iteration workflow:**

1. Use the skill on real tasks
2. Notice struggles or inefficiencies
3. Identify how SKILL.md or bundled resources should be updated
4. Implement changes and test again
