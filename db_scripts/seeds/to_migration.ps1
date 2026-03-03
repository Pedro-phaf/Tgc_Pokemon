#PEGAR DIRETORIO ATUAL

$scriptDirectory = Split-Path -Path $MyInvocation.Mycommand.Definition -Parent

#arquivo de saida

$outputFile = Join-Path $scriptDirectory -ChildPath "migration.sql"

#verifica se ja existe, se existir ja deleta

if (Test-Path $outputFile){
    Remove-Item $outputFile
    
}
#pegar o conteudo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name

#Concatena Arquivos
foreach($file in $sqlFiles){
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath $outputFile

}
Write-host "Todos os arquivos foram combinados em $outputFile"
