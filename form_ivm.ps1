Add-Type -AssemblyName system.windows.forms
Add-Type -AssemblyName system.drawing

$time = 12
$caminho = (Get-Location).Path 
$arq_icon = "desk.ico"
# $arq_fundo = "oracao.png"
$arq_fundo = "misericordia.png"
$i_fundo = Join-Path -Path $caminho -ChildPath $arq_fundo
$i_icon = Join-Path -Path $caminho -ChildPath $arq_icon
# Write-Host $i_fundo 

$form = New-Object System.Windows.Forms.Form
$form.Icon = New-Object System.Drawing.Icon($i_icon)
$form.Text = "Hora da Oracao!"
$form.BackColor = [System.Drawing.Color]::FromArgb(255, 128, 0)
$form.Size = New-Object System.Drawing.Size(270, 285)
# $form.Location = New-Object System.Drawing.Point(10, 20)
$label = New-Object System.Windows.Forms.Label
$label.Text = "Here is my message"
$label.Size = New-Object System.Drawing.Size(48, 48)
$label.ForeColor = [System.Drawing.Color]::White
$label.Location = New-Object System.Drawing.Point(195, 200)
$label.font = New-Object System.Drawing.Font("Arial", 24)
$form.Controls.Add($label)

$PictureBox = New-Object System.Windows.Forms.PictureBox
# $past = (Get-Location).Path -replace '\s', ''
$PictureBox.Image = [System.Drawing.Image]::FromFile($i_fundo)
$PictureBox.Size = New-Object System.Drawing.Size(1000, 1000)
$PictureBox.Location = New-Object System.Drawing.Point(15,10)
$form.Controls.Add($PictureBox)

$form.Show()
$form.Left = 700
$form.Top = 50
$form.Focus()
# Start-Sleep -Seconds 5
for ($i=$time; $i-gt 0; $i--) {
    # Write-Host "Contagem: $i"
    $label.Text = $i
    Start-Sleep -Seconds 1 
}
$form.Close()
