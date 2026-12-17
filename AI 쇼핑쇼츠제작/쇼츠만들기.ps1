# AI 쇼핑쇼츠제작 — 링크 넣고 [시작] 누르는 창
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$env:PATH = "$env:USERPROFILE\.local\bin;$env:PATH"
$font = New-Object System.Drawing.Font("Malgun Gothic", 11)
$big  = New-Object System.Drawing.Font("Malgun Gothic", 16, [System.Drawing.FontStyle]::Bold)

$form = New-Object System.Windows.Forms.Form
$form.Text = "AI 쇼핑쇼츠제작"
$form.Size = New-Object System.Drawing.Size(560, 430)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::White
$form.Font = $font

function Add-Label($text, $y) {
  $l = New-Object System.Windows.Forms.Label
  $l.Text = $text; $l.Location = New-Object System.Drawing.Point(24, $y); $l.AutoSize = $true
  $form.Controls.Add($l)
}

$title = New-Object System.Windows.Forms.Label
$title.Text = "AI 쇼핑쇼츠제작"; $title.Font = $big; $title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(22, 16)
$form.Controls.Add($title)

Add-Label "쿠팡 제품 링크" 70
$url = New-Object System.Windows.Forms.TextBox
$url.Location = New-Object System.Drawing.Point(24, 96); $url.Size = New-Object System.Drawing.Size(496, 30)
$form.Controls.Add($url)

Add-Label "영상 길이" 140
$dur = New-Object System.Windows.Forms.ComboBox
$dur.DropDownStyle = "DropDownList"
$dur.Location = New-Object System.Drawing.Point(24, 166); $dur.Size = New-Object System.Drawing.Size(140, 30)
[void]$dur.Items.AddRange(@("15초", "20초", "25초", "30초")); $dur.SelectedIndex = 1
$form.Controls.Add($dur)

# Typecast 키: 저장돼 있으면 칸을 숨김
$saved = [Environment]::GetEnvironmentVariable("TYPECAST_API_KEY", "User")
if ($saved) { $env:TYPECAST_API_KEY = $saved }
$keyLabelText = "Typecast 키 (처음 한 번만, 화면에는 ●로 보여요)"
Add-Label $keyLabelText 210
$key = New-Object System.Windows.Forms.TextBox
$key.UseSystemPasswordChar = $true
$key.Location = New-Object System.Drawing.Point(24, 236); $key.Size = New-Object System.Drawing.Size(496, 30)
$form.Controls.Add($key)
$keyLabel = $form.Controls | Where-Object { $_.Text -eq $keyLabelText }
if ($saved) {
  $keyLabel.Text = "Typecast 키: 저장됨 ✓"
  $key.Visible = $false
}

$start = New-Object System.Windows.Forms.Button
$start.Text = "시작"
$start.Font = $big
$start.BackColor = [System.Drawing.Color]::FromArgb(255, 140, 170)
$start.FlatStyle = "Flat"; $start.FlatAppearance.BorderSize = 0
$start.Location = New-Object System.Drawing.Point(24, 290); $start.Size = New-Object System.Drawing.Size(496, 60)
$form.Controls.Add($start)
$form.AcceptButton = $start

$start.Add_Click({
  $link = $url.Text.Trim()
  if ($link -notmatch '^https?://') {
    [System.Windows.Forms.MessageBox]::Show("쿠팡 제품 링크를 붙여넣어 주세요.`n(https:// 로 시작하는 주소)", "AI 쇼핑쇼츠제작") | Out-Null
    return
  }
  if (-not $env:TYPECAST_API_KEY) {
    $k = $key.Text.Trim()
    if (-not $k) {
      [System.Windows.Forms.MessageBox]::Show("Typecast 키를 넣어 주세요.`n(typecast.ai/developers 에서 복사)", "AI 쇼핑쇼츠제작") | Out-Null
      return
    }
    [Environment]::SetEnvironmentVariable("TYPECAST_API_KEY", $k, "User")
    $env:TYPECAST_API_KEY = $k
    $key.Text = ""; $key.Visible = $false; $keyLabel.Text = "Typecast 키: 저장됨 ✓"
  }
  $seconds = $dur.SelectedItem -replace '[^0-9]', ''
  $req = "PRODUCT_URL = $link`r`nTARGET_DURATION = $seconds`r`n"
  [System.IO.File]::WriteAllText((Join-Path $dir "요청.txt"), $req, (New-Object System.Text.UTF8Encoding($false)))
  Start-Process -FilePath "cmd.exe" -WorkingDirectory $dir -ArgumentList '/k chcp 65001 >nul & title 쇼핑쇼츠 제작 중 & claude "요청.txt 에 적힌 제품 링크와 영상 길이로 쇼핑쇼츠 제작을 시작해"'
  $url.Text = ""
  [System.Windows.Forms.MessageBox]::Show("제작을 시작했어요!`n새로 열린 검은 창에서 진행 상황을 볼 수 있어요.`n완성 영상은 projects 폴더에 저장됩니다.", "AI 쇼핑쇼츠제작") | Out-Null
})

[void]$form.ShowDialog()
