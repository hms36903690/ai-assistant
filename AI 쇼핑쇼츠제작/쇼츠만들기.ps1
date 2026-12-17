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
$form.Size = New-Object System.Drawing.Size(560, 860)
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

# ---------- 영상 만드는 모습 (진행 상황) ----------
$steps = @(
  "쿠팡 제품 조사",
  "실사용·인기 영상 분석",
  "참고 사진·영상 올리기",
  "대본 쓰기",
  "목소리 만들기 (Jinseo)",
  "영상 장면 만들기 (초안)",
  "장면 검수 · 고화질 확정",
  "편집 (자르기 · 목소리 맞추기)",
  "최종 검수 · 완성"
)
$progressFile = Join-Path $dir "진행.txt"

$sep = New-Object System.Windows.Forms.Label
$sep.Text = "만드는 과정"; $sep.Font = New-Object System.Drawing.Font("Malgun Gothic", 13, [System.Drawing.FontStyle]::Bold)
$sep.AutoSize = $true; $sep.Location = New-Object System.Drawing.Point(22, 370)
$form.Controls.Add($sep)

$bar = New-Object System.Windows.Forms.ProgressBar
$bar.Location = New-Object System.Drawing.Point(24, 402); $bar.Size = New-Object System.Drawing.Size(496, 18)
$bar.Maximum = $steps.Count
$form.Controls.Add($bar)

$stepLabels = @()
for ($i = 0; $i -lt $steps.Count; $i++) {
  $l = New-Object System.Windows.Forms.Label
  $l.Text = "○  " + $steps[$i]; $l.AutoSize = $true
  $l.ForeColor = [System.Drawing.Color]::Gray
  $l.Location = New-Object System.Drawing.Point(28, (432 + $i * 30))
  $form.Controls.Add($l); $stepLabels += $l
}

$msg = New-Object System.Windows.Forms.Label
$msg.Text = "링크를 넣고 [시작]을 누르면 여기에 진행 상황이 보여요."
$msg.Location = New-Object System.Drawing.Point(24, 708); $msg.Size = New-Object System.Drawing.Size(496, 48)
$msg.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$form.Controls.Add($msg)

$openDir = New-Object System.Windows.Forms.Button
$openDir.Text = "작업 폴더 열기"; $openDir.Location = New-Object System.Drawing.Point(24, 762)
$openDir.Size = New-Object System.Drawing.Size(242, 40)
$form.Controls.Add($openDir)

$play = New-Object System.Windows.Forms.Button
$play.Text = "▶ 완성 영상 보기"; $play.Enabled = $false
$play.Location = New-Object System.Drawing.Point(278, 762); $play.Size = New-Object System.Drawing.Size(242, 40)
$form.Controls.Add($play)

$script:workDir = Join-Path $dir "projects"
$script:finalVideo = $null
$openDir.Add_Click({ Start-Process explorer.exe $script:workDir })
$play.Add_Click({ if ($script:finalVideo -and (Test-Path $script:finalVideo)) { Start-Process $script:finalVideo } })

function Read-Progress {
  if (-not (Test-Path $progressFile)) { return }
  try { $lines = [System.IO.File]::ReadAllLines($progressFile, [System.Text.Encoding]::UTF8) } catch { return }
  $info = @{}
  foreach ($ln in $lines) { $k, $v = $ln -split '=', 2; if ($v -ne $null) { $info[$k.Trim()] = $v.Trim() } }
  $n = 0; [int]::TryParse("$($info['STEP'])", [ref]$n) | Out-Null
  if ($info['DONE']) { $n = $steps.Count + 1 }
  for ($i = 0; $i -lt $steps.Count; $i++) {
    $num = $i + 1
    if ($num -lt $n) {
      $stepLabels[$i].Text = "✓  " + $steps[$i]; $stepLabels[$i].ForeColor = [System.Drawing.Color]::FromArgb(30, 150, 80)
      $stepLabels[$i].Font = $font
    } elseif ($num -eq $n) {
      $stepLabels[$i].Text = "▶  " + $steps[$i] + "  …진행 중"; $stepLabels[$i].ForeColor = [System.Drawing.Color]::FromArgb(230, 80, 120)
      $stepLabels[$i].Font = New-Object System.Drawing.Font("Malgun Gothic", 11, [System.Drawing.FontStyle]::Bold)
    } else {
      $stepLabels[$i].Text = "○  " + $steps[$i]; $stepLabels[$i].ForeColor = [System.Drawing.Color]::Gray
      $stepLabels[$i].Font = $font
    }
  }
  $bar.Value = [Math]::Max(0, [Math]::Min($steps.Count, $n - 1))
  if ($info['FOLDER']) { $p = Join-Path $dir $info['FOLDER']; if (Test-Path $p) { $script:workDir = $p } }
  if ($info['WAIT']) {
    $msg.ForeColor = [System.Drawing.Color]::FromArgb(200, 60, 0)
    $msg.Text = "확인이 필요해요: " + $info['WAIT'] + "  (검은 창에서 답해 주세요)"
  } elseif ($info['MSG']) {
    $msg.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60); $msg.Text = $info['MSG']
  }
  if ($info['DONE']) {
    $script:finalVideo = Join-Path $dir $info['DONE']
    $bar.Value = $steps.Count
    $msg.ForeColor = [System.Drawing.Color]::FromArgb(30, 150, 80)
    $msg.Text = "완성! [▶ 완성 영상 보기]를 눌러 보세요."
    $play.Enabled = $true
  }
}

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 2000
$timer.Add_Tick({ Read-Progress })
$timer.Start()
Read-Progress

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
  [System.IO.File]::WriteAllText($progressFile, "STEP=1`r`nMSG=시작했어요. 쿠팡 제품 페이지를 보는 중…`r`n", (New-Object System.Text.UTF8Encoding($false)))
  $play.Enabled = $false; $script:finalVideo = $null; $script:workDir = Join-Path $dir "projects"
  Read-Progress
  Start-Process -FilePath "cmd.exe" -WorkingDirectory $dir -ArgumentList '/k chcp 65001 >nul & title 쇼핑쇼츠 제작 중 & claude "요청.txt 에 적힌 제품 링크와 영상 길이로 쇼핑쇼츠 제작을 시작해"'
  $url.Text = ""
  })

[void]$form.ShowDialog()
