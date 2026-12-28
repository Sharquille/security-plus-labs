# The clock is right, but Edge can't know that: it is older than a year, and without the internet it
# can't ask what time it is. For an expired certificate it would then say "Your clock is ahead". So
# this writes down for Edge what it would have found.
$now = [double][DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
$file = 'C:\Users\lab\AppData\Local\Microsoft\Edge\User Data\Local State'
$known = Get-Content $file -Raw | ConvertFrom-Json
$ticks = [Diagnostics.Stopwatch]::GetTimestamp() / [Diagnostics.Stopwatch]::Frequency * 1e6
$check = @{ network_time_mapping = @{ local = $now; network = $now; ticks = $ticks; uncertainty = 1e6 } }
$known | Add-Member network_time $check -Force
[IO.File]::WriteAllText($file, ($known | ConvertTo-Json -Depth 100 -Compress))
