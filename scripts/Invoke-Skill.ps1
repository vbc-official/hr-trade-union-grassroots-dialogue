<#
.SYNOPSIS
PowerShell runner for standalone skill repository hr-trade-union-grassroots-dialogue.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hr-trade-union-grassroots-dialogue'
)

$ErrorActionPreference = 'Stop'
$SkillId = '074'
$SkillSlug = 'hr-trade-union-grassroots-dialogue'
$RepoUrl = 'https://github.com/vbc-official/hr-trade-union-grassroots-dialogue.git'

$RequiredInputs = @(
    @{ Field = 'Tình trạng tổ chức công đoàn'; Detail = 'Doanh nghiệp đã có Công đoàn cơ sở (CĐCS) hay chưa có CĐCS.' },
    @{ Field = 'Quỹ tiền lương đóng BHXH hàng tháng'; Detail = 'Tổng quỹ lương làm căn cứ đóng BHXH bắt buộc của toàn bộ người lao động.' },
    @{ Field = 'Số lượng lao động hiện tại'; Detail = 'Tổng số NLĐ để xác định số lượng thành viên đại diện đối thoại.' },
    @{ Field = 'Nội dung cần đối thoại / tham vấn'; Detail = 'Tình hình sản xuất kinh doanh, thực hiện HĐLĐ, điều kiện làm việc, quy chế mới hoặc kiến nghị của NLĐ.' }
)
$Checklist = @(
    'Bảng tính và kế hoạch trích nộp Kinh phí công đoàn 2% hàng tháng.',
    'Quy chế dân chủ ở cơ sở tại nơi làm việc chuẩn Nghị định 145/2020/NĐ-CP.',
    'Bộ hồ sơ tổ chức Đối thoại định kỳ (Thông báo, Danh sách đại diện, Nội dung gửi trước 5 ngày, Biên bản đối thoại).',
    'Thông báo công khai kết quả đối thoại tại nơi làm việc trong 03 ngày làm việc.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%'
            Category = 'Nhân sự, Lao động, Lương & BHXH 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
