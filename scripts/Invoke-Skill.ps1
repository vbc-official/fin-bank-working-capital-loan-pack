<#
.SYNOPSIS
PowerShell runner for standalone skill repository fin-bank-working-capital-loan-pack.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fin-bank-working-capital-loan-pack'
)

$ErrorActionPreference = 'Stop'
$SkillId = '234'
$SkillSlug = 'fin-bank-working-capital-loan-pack'
$RepoUrl = 'https://github.com/vbc-official/fin-bank-working-capital-loan-pack.git'

$RequiredInputs = @(
    @{ Field = 'Hồ sơ pháp lý doanh nghiệp'; Detail = 'Giấy chứng nhận ĐKKD, Điều lệ công ty, Biên bản họp HĐQT/HĐTV về việc vay vốn và thế chấp, CCCD người đại diện.' },
    @{ Field = 'Báo cáo tài chính 2-3 năm gần nhất'; Detail = 'BCTC đã kiểm toán hoặc nộp thuế kèm Tờ khai thuế GTGT, Bảng cân đối phát sinh và Thuyết minh công nợ/tồn kho.' },
    @{ Field = 'Hồ sơ chứng minh đầu ra - đầu vào'; Detail = 'Hợp đồng kinh tế đầu vào/đầu ra, đơn đặt hàng (PO), sao kê tài khoản ngân hàng 6-12 tháng gần nhất.' },
    @{ Field = 'Tài sản bảo đảm (nếu có)'; Detail = 'Giấy chứng nhận quyền sử dụng đất, máy móc thiết bị, hàng tồn kho hoặc quyền đòi nợ dự kiến thế chấp.' }
)
$Checklist = @(
    'Bảng tính Nhu cầu vốn lưu động và Đề xuất hạn mức tín dụng chi tiết.',
    'Bản Phương án sử dụng vốn vay và Dự báo dòng tiền trả nợ 12 tháng.',
    'Bản giải trình chi tiết các khoản mục trọng yếu trên BCTC (Công nợ, Tồn kho, Doanh thu).',
    'Checklist toàn bộ hồ sơ pháp lý, tài chính và hồ sơ tài sản bảo đảm theo chuẩn ngân hàng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng'
            Category = 'Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn'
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
