@echo off
PowerShell -ExecutionPolicy Bypass -NoExit -Command ^
"Add-Type -AssemblyName System.Windows.Forms; ^
$form = New-Object Windows.Forms.Form; ^
$form.WindowState = 'Maximized'; ^
$form.FormBorderStyle = 'None'; ^
$form.BackColor = 'Black'; ^
$form.TopMost = $true; ^
$label = New-Object Windows.Forms.Label; ^
$label.Text = '!!! VOUS AURIEZ DU ETRE PLUS PRUDENT, VOS FICHIERS ONT ETE CHIFFRES !!!`n`nToutes vos donnees personnelles ont ete verrouillees par nos soins.`nNous vous contacterons prochainement afin de les recuperer contre une rancon.`n`nNe contactez pas vos services securite ou la police ou nous detruirons l''ensemble de vos donnees.'; ^
$label.ForeColor = 'Red'; ^
$label.Font = New-Object Drawing.Font('Arial', 19, [Drawing.FontStyle]::Bold); ^
$label.AutoSize = $true; ^
$label.TextAlign = 'MiddleCenter'; ^
$label.Dock = 'Fill'; ^
$form.Controls.Add($label); ^
$timer = New-Object Windows.Forms.Timer; ^
$timer.Interval = 15000; ^
$timer.Add_Tick({ $form.Close() }); ^
$timer.Start(); ^
$form.ShowDialog();"
