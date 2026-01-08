<#
.SYNOPSIS
    System Health Report
.DESCRIPTION
    Collects basic system information, disk usage, and top CPU processes.
#>

$reportPath = Join-Path $PSScriptRoot ("SystemHealthReport_" + (Get-Date -Format "MMddyyyy") + ".txt")

# Get computer information
$computer = Get-ComputerInfo |
    Select-Object CsName, WindowsVersion, OsArchitecture

# Get disk information (portable, no admin required)
$disks = Get-PSDrive -PSProvider FileSystem |
    Select-Object Name, Free, Used

# Get top CPU processes
$topCPU = Get-Process |
    Sort-Object CPU -Descending |
    Select-Object -First 5 |
    Select-Object Name, CPU, Id


# writing to report
"System Health Report" | Out-File $reportPath
"Generated: $(Get-Date)" | Out-File $reportPath -Append
"======================" | Out-File $reportPath -Append

"System Information" | Out-File $reportPath -Append
$computer | Out-File $reportPath -Append

"Disk Information" | Out-File $reportPath -Append
$disks | Out-File $reportPath -Append

"Top CPU Processes" | Out-File $reportPath -Append
$topCPU | Out-File $reportPath -Append

# Output to screen
"System Information"
$computer

"Disk Information"
$disks | Format-Table -AutoSize

"Top CPU Processes"
$topCPU | Format-Table -AutoSize