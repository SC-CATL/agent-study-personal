# Agent Study · AI Agent 全栈学习项目 启动器（Windows PowerShell 5.1 兼容）
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Proj = Join-Path $Root "agent-study"
$Py   = Join-Path $Proj ".venv\Scripts\python.exe"
$EnvFile = Join-Path $Proj ".env"
$EnvExample = Join-Path $Proj ".env.example"

try {
    [Console]::OutputEncoding = [Text.Encoding]::UTF8
} catch {}
$OutputEncoding = [Text.Encoding]::UTF8
$env:PYTHONUTF8 = "1"
$env:PYTHONIOENCODING = "utf-8"

function Pause-Key {
    Write-Host ""
    [void](Read-Host "按回车键返回主菜单")
}

function Open-Website {
    Write-Host "正在启动本地课程网站并打开浏览器..."
    Start-Process -FilePath $Py -ArgumentList @("`"$(Join-Path $Root 'serve_site.py')`"") -WorkingDirectory $Root -WindowStyle Minimized
    Start-Sleep -Milliseconds 1500
}

function Get-Chapters {
    $list = @()
    Get-ChildItem -LiteralPath $Proj -Directory -Filter "chapter_*" | Sort-Object Name | ForEach-Object {
        $dir = $_
        Get-ChildItem -LiteralPath $dir.FullName -Filter "*.py" | Sort-Object Name | ForEach-Object {
            $list += [pscustomobject]@{ Dir = $dir.Name; File = $_.FullName; Name = $_.BaseName }
        }
    }
    return $list
}

function Show-Chapters {
    $chapters = Get-Chapters
    Write-Host "可用章节（共 $($chapters.Count) 个可执行讲义）：" -ForegroundColor Cyan
    Write-Host ""
    foreach ($c in $chapters) {
        $num = ($c.Dir -split "_")[1]
        Write-Host ("  [{0}] {1}" -f $num, $c.Name)
    }
    Write-Host ""
    return $chapters
}

function Invoke-Chapter {
    while ($true) {
        Clear-Host
        $chapters = @(Show-Chapters)
        $inputText = (Read-Host "输入章节编号（如 0、8、14、36；输入 q 返回）").Trim()
        if ($inputText -eq "" ) { continue }
        if ($inputText -match '^[qQ]$') { return }
        if ($inputText -notmatch '^\d{1,2}$') {
            Write-Host "[提示] 请输入 0-36 的数字编号。" -ForegroundColor Yellow
            Pause-Key
            continue
        }
        $num = $inputText.PadLeft(2, "0")
        $target = $chapters | Where-Object { (($_.Dir -split "_")[1]) -eq $num } | Select-Object -First 1
        if (-not $target) {
            Write-Host "[提示] 没有找到编号为 $num 的章节。" -ForegroundColor Yellow
            Pause-Key
            continue
        }
        Write-Host ""
        Write-Host "正在运行: $($target.File)" -ForegroundColor Green
        Write-Host ("-" * 60)
        Push-Location -LiteralPath $Proj
        try {
            & $Py $target.File
            $code = $LASTEXITCODE
        } catch {
            Write-Host "[错误] $_" -ForegroundColor Red
            $code = 1
        } finally {
            Pop-Location
        }
        Write-Host ("-" * 60)
        Write-Host "章节运行结束，退出码: $code" -ForegroundColor Green
        Pause-Key
    }
}

function Edit-Env {
    if (-not (Test-Path -LiteralPath $EnvFile)) {
        if (Test-Path -LiteralPath $EnvExample) {
            Copy-Item -LiteralPath $EnvExample -Destination $EnvFile -Force
        } else {
            $template = @(
                "OPENAI_API_KEY=sk-your-api-key-here"
                "OPENAI_BASE_URL=https://api.openai.com/v1"
                "LLM_MODEL=gpt-5.6-terra"
            ) -join "`r`n"
            [IO.File]::WriteAllText($EnvFile, $template + "`r`n", [Text.UTF8Encoding]::new($false))
        }
        Write-Host "已根据模板创建 agent-study\.env，请填入你的 API Key 后保存。" -ForegroundColor Yellow
        Start-Sleep -Seconds 2
    }
    Start-Process -FilePath "notepad.exe" -ArgumentList @("`"$EnvFile`"") -Wait
}

function Invoke-SelfCheck {
    Clear-Host
    Write-Host "正在检查 Python 与依赖..." -ForegroundColor Cyan
    Write-Host ""
    & $Py --version
    & $Py -c "import openai, langchain, langgraph, fastapi, pydantic, dotenv, uvicorn, numpy; print('[OK] 核心依赖导入正常')"
    Write-Host ""
    Write-Host "正在运行项目自带测试..." -ForegroundColor Cyan
    Write-Host ("-" * 60)
    Push-Location -LiteralPath $Proj
    try {
        & $Py -m pytest
        $code = $LASTEXITCODE
    } finally {
        Pop-Location
    }
    Write-Host ("-" * 60)
    if ($code -eq 0) {
        Write-Host "环境自检通过，退出码: 0" -ForegroundColor Green
    } else {
        Write-Host "环境自检异常，退出码: $code" -ForegroundColor Red
    }
    Pause-Key
}

# ---------- 主程序 ----------
if (-not (Test-Path -LiteralPath $Py)) {
    Write-Host "[错误] 未找到虚拟环境: $Py" -ForegroundColor Red
    Write-Host "请确认 agent-study 文件夹完整。" -ForegroundColor Red
    [void](Read-Host "按回车退出")
    exit 1
}

try { $Host.UI.RawUI.WindowTitle = "Agent Study · AI Agent 全栈学习" } catch {}

while ($true) {
    Clear-Host
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host "            Agent Study · AI Agent 全栈学习项目" -ForegroundColor Cyan
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  [1] 打开课程网站 - 浏览器里学习 37 章图文讲义"
    Write-Host "  [2] 运行章节代码 - 选择章节，直接运行可执行讲义"
    Write-Host "  [3] 配置 API Key - 创建/编辑 agent-study\.env"
    Write-Host "  [4] 环境自检     - 检查依赖并运行项目测试"
    Write-Host "  [5] 打开项目文件夹"
    Write-Host "  [0] 退出"
    Write-Host ""
    $choice = (Read-Host "请输入序号后回车").Trim()

    switch ($choice) {
        "1" { Open-Website }
        "2" { Invoke-Chapter }
        "3" { Edit-Env }
        "4" { Invoke-SelfCheck }
        "5" { Start-Process -FilePath "explorer.exe" -ArgumentList @("`"$Proj`"") }
        "0" { break }
        default { }
    }
    if ($choice -eq "0") { break }
}

exit 0
