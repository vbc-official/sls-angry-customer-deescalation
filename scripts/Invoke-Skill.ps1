<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-angry-customer-deescalation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-angry-customer-deescalation'
)

$ErrorActionPreference = 'Stop'
$SkillId = '194'
$SkillSlug = 'sls-angry-customer-deescalation'
$RepoUrl = 'https://github.com/vbc-official/sls-angry-customer-deescalation.git'

$RequiredInputs = @(
    @{ Field = 'Bối cảnh sự cố & Kênh phát sinh'; Detail = 'Nội dung bức xúc của khách hàng, kênh liên hệ (Hotline, Comment công khai, Review 1 sao) và lịch sử đơn hàng.' },
    @{ Field = 'Khung thẩm quyền đền bù nhanh (Empowerment)'; Detail = 'Mức ngân sách/quà tặng/voucher tối đa CSKH được phép tự quyết ngay lập tức để xoa dịu khách mà không cần chờ sếp.' },
    @{ Field = 'Giới hạn ranh giới giao tiếp'; Detail = 'Quy định xử lý khi khách hàng có lời lẽ lăng mạ nặng nề hoặc đe dọa nhân viên.' },
    @{ Field = 'Đầu mối xử lý khủng hoảng'; Detail = 'Thông tin liên hệ Quản lý CSKH và Bộ phận Truyền thông/Pháp lý khi sự việc có dấu hiệu lan truyền.' }
)
$Checklist = @(
    'Kịch bản hạ nhiệt 5 bước (H.E.A.R.D) kèm danh sách câu nên nói và câu cấm kỵ trên Hotline.',
    'Quy trình phản ứng với bình luận tiêu cực/review 1 sao trên Facebook, TikTok, Google Maps.',
    'Bảng hạn mức quyền tự quyết đền bù nhanh (Service Recovery Matrix) cho nhân viên CSKH.',
    'Quy trình xử lý tình huống khách hàng xúc phạm nhân viên quá giới hạn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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
