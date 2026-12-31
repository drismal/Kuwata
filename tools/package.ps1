$ErrorActionPreference = 'Stop'
Set-Location "$PSScriptRoot/.."
$version = '0.2.0-preview.1'
$target = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
$zip = Join-Path $PWD "Kuwata-$version-win-x64.zip"
dotnet test tests/Kuwata.Core.Tests -c Release
if ($LASTEXITCODE) { throw 'Tests failed' }
dotnet publish src/Kuwata.App -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true "-p:Version=$version" -o $target
if ($LASTEXITCODE) { throw 'Publish failed' }
$assets = Get-Content src/Kuwata.App/obj/project.assets.json -Raw | ConvertFrom-Json
$root = $assets.packageFolders.PSObject.Properties.Name | Select-Object -First 1
$deps = $assets.project.frameworks.PSObject.Properties.Value.downloadDependencies
$runtime = $deps | Where-Object name -eq 'Microsoft.NETCore.App.Runtime.win-x64' | Select-Object -First 1
if (!$runtime) { throw 'No Windows runtime in package restore' }
$rv = $runtime.version.TrimStart('[').Split(',')[0]
Copy-Item "$root/helixtoolkit.core.wpf/2.27.3/LICENSE" "$target/Helix-LICENSE.txt"
Copy-Item "$root/microsoft.netcore.app.runtime.win-x64/$rv/LICENSE.TXT" "$target/DotNet-LICENSE.txt"
Copy-Item "$root/microsoft.netcore.app.runtime.win-x64/$rv/THIRD-PARTY-NOTICES.TXT" "$target/DotNet-NOTICES.txt"
Copy-Item "$root/microsoft.windowsdesktop.app.runtime.win-x64/$rv/LICENSE" "$target/Desktop-LICENSE.txt"
Copy-Item LICENSE,START.md,CHANGELOG.md $target
Compress-Archive -Path "$target/*.exe","$target/*.dll","$target/*.txt","$target/*.md","$target/LICENSE" -DestinationPath $zip -Force
$hash = (Get-FileHash $zip).Hash.ToLowerInvariant()
"$hash  $(Split-Path $zip -Leaf)" | Set-Content "$zip.sha256" -Encoding ascii
