$filePath = "C:\Users\J501\.gemini\antigravity\scratch\zihui-resume\index.html"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

# 舊的專案回覆段落
$oldSnippet = @'
      // 2. 產業分析專案（重點引導跳轉）
      if (q.includes("專案") || q.includes("產業分析") || q.includes("機場") || q.includes("桃園機場") || q.includes("運量") || q.includes("chart")) {
        const extraBtnHtml = `
          <div class="project-cta-card">
            <div class="project-cta-header">
              <span>✈️ 桃園機場 2019-2024 營運與價值鏈研究</span>
            </div>
            <a href="${ZIHUI_KB.project.anchorId}" class="project-cta-btn" onclick="window.closeAiChatWindow()">
              👉 前往查看完整互動圖表與研究報告
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M5 12h14M12 5l7 7-7 7"/></svg>
            </a>
          </div>
        `;
        return {
          text: `【📊 重點專案成果：${ZIHUI_KB.project.title}】\n${ZIHUI_KB.project.subtitle}\n\n關鍵分析亮點：\n${ZIHUI_KB.project.highlights.join("\n")}\n\n本研究運用 Chart.js 動態繪製了雙軸趨勢圖與價值鏈結構環形圖，請點選下方按鈕直接跳轉至展示專區：`,
          html: extraBtnHtml
        };
      }
'@

# 新的雙專案回覆段落
$newSnippet = @'
      // 2. 產業與商業分析專案（雙專案引導）
      if (q.includes("專案") || q.includes("產業分析") || q.includes("機場") || q.includes("損益") || q.includes("試算") || q.includes("美妝") || q.includes("chart") || q.includes("作品")) {
        const extraBtnHtml = `
          <div class="project-cta-card">
            <div class="project-cta-header">
              <span>✈️ 專案一：桃園機場客貨運復甦趨勢分析</span>
            </div>
            <a href="#projects" class="project-cta-btn" onclick="window.closeAiChatWindow()">
              👉 前往網頁專案展示區 (圖表與報告)
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M5 12h14M12 5l7 7-7 7"/></svg>
            </a>
          </div>
          <div class="project-cta-card" style="margin-top:8px; border-color:rgba(217,119,54,0.4); background:rgba(217,119,54,0.15);">
            <div class="project-cta-header" style="color:#f6ad55;">
              <span>💄 專案二：電商美妝損益兩平動態試算機</span>
            </div>
            <a href="calculator.html" class="project-cta-btn" style="background:linear-gradient(135deg, #d97736, #b45309); border-color:#f6ad55;">
              🚀 開啟獨立動態試算工具 (calculator.html)
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6M15 3h6v6M10 14L21 3"/></svg>
            </a>
          </div>
        `;
        return {
          text: `【📊 馬紫慧的兩大核心企管數據專案成果】：\n\n1️⃣《機場運輸業產業分析與運量復甦趨勢報告》：以桃園機場為核心，運用 Chart.js 動態展示 2019-2024 年客運 4,490 萬人次復甦與價值鏈結構分析。\n\n2️⃣《電商美妝網拍商業損益兩平 X 獲利敏感度動態試算機》：結合 CVP 成本決策模型與 4 組即時滑桿，動態試算每月固定成本 12 萬、售價 150 元之安全邊際與獲利門檻！\n\n您可以點選下方按鈕直接前往瀏覽：`,
          html: extraBtnHtml
        };
      }
'@

if ($content.Contains($oldSnippet)) {
    $content = $content.Replace($oldSnippet, $newSnippet)
    [System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
    Write-Output "Successfully updated Chatbot dual-project response!"
} else {
    Write-Output "Snippet not found by exact string, checking line endings..."
    $oldSnippetClean = $oldSnippet.Replace("`r`n", "`n")
    $contentClean = $content.Replace("`r`n", "`n")
    $newSnippetClean = $newSnippet.Replace("`r`n", "`n")
    if ($contentClean.Contains($oldSnippetClean)) {
        $contentClean = $contentClean.Replace($oldSnippetClean, $newSnippetClean)
        [System.IO.File]::WriteAllText($filePath, $contentClean, [System.Text.Encoding]::UTF8)
        Write-Output "Successfully updated Chatbot dual-project response (clean)!"
    } else {
        Write-Output "Error: target not matched."
    }
}
