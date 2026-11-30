$filePath = "C:\Users\J501\.gemini\antigravity\scratch\zihui-resume\index.html"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

# 1. 準備專案成果 02 的 HTML 卡片
$project2Card = @'
    <!-- 專案二：電商美妝網拍商業經營損益兩平 X 獲利敏感度動態試算機 -->
    <article class="project-card" style="margin-top:28px;">
      <div class="project-header">
        <div>
          <span class="project-badge" style="background:#d97736;">專案成果 02</span>
          <h3 class="project-title">電商美妝網拍商業經營損益兩平 (Break-Even) X 獲利敏感度動態試算機</h3>
          <p class="project-subtitle">結合理論財務公式與美妝網拍實務：售價、變動成本、每月固定營運支出與安全邊際即時敏感度分析模型</p>
        </div>
        <div class="project-tags">
          <span class="chip">企管財務分析</span>
          <span class="chip">CVP 損益兩平模型</span>
          <span class="chip">獲利敏感度試算</span>
          <span class="chip">互動式 Web 工具</span>
        </div>
      </div>

      <p class="project-intro">
        結合萬能科技大學企管系之財務管理決策理論與個人在時尚造型、美妝產業的背景，針對<strong>電商美妝網拍創業者</strong>打造專屬的動態損益兩平分析工具。使用者可即時調節商品平均售價（P）、單位變動成本（VC）、每月固定開銷（FC）與預估銷量（Q），系統即時連動計算<strong>損益兩平銷售量</strong>、<strong>門檻營業額</strong>、<strong>安全邊際率 (MoS)</strong>，並透過 Chart.js 繪製即時交叉折線圖與提供 AI 經營診斷建議。
      </p>

      <!-- 核心關鍵指標 (KPI) 預設值 -->
      <div class="kpi-grid">
        <div class="kpi-card">
          <div class="kpi-num">1,334 件</div>
          <div class="kpi-label">損益兩平銷售量 (BEP)</div>
          <div class="kpi-sub">售價 150 元 / 變動成本 60 元</div>
        </div>
        <div class="kpi-card">
          <div class="kpi-num">NT$ 200,000</div>
          <div class="kpi-label">損益兩平營業額 (月)</div>
          <div class="kpi-sub">邊際貢獻率 (CMR) 達 60%</div>
        </div>
        <div class="kpi-card">
          <div class="kpi-num" style="color:#10b981;">+NT$ 60,000</div>
          <div class="kpi-label">預估月淨利潤 (銷量 2,000 件)</div>
          <div class="kpi-sub">安全邊際率達 33.3%（營運穩健）</div>
        </div>
        <div class="kpi-card">
          <div class="kpi-num">NT$ 120,000</div>
          <div class="kpi-label">每月固定營運成本</div>
          <div class="kpi-sub">門市/倉儲租金、人事薪資、水電雜費</div>
        </div>
      </div>

      <!-- 開啟獨立工具按鈕與功能說明 -->
      <div style="background:var(--pale); border-radius:16px; padding:24px; border:1px solid var(--line); display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px;">
        <div>
          <h4 style="margin:0 0 6px; font-size:1.1rem; color:var(--ink);">🚀 即時互動試算機工具已上線！</h4>
          <p style="margin:0; color:var(--muted); font-size:0.92rem;">提供 4 組雙向連動滑桿、動態 Chart.js 損益交叉折線圖，以及 AI 經營診斷建議摘要。</p>
        </div>
        <a href="calculator.html" class="btn primary" style="background:#d97736; border-color:#d97736; font-size:0.95rem; padding:12px 22px; display:inline-flex; align-items:center; gap:8px;">
          <span>開啟動態試算機工具</span>
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="9 18 15 12 9 6"></polyline></svg>
        </a>
      </div>
    </article>
'@

# 替換第 1 個專案結尾處
$targetEndArticle = '      </div>' + "`r`n" + '    </article>' + "`r`n" + '  </div>' + "`r`n" + '</section>'
$replacement = '      </div>' + "`r`n" + '    </article>' + "`r`n`r`n" + $project2Card + "`r`n" + '  </div>' + "`r`n" + '</section>'

if ($content.Contains($targetEndArticle)) {
    $content = $content.Replace($targetEndArticle, $replacement)
    Write-Output "Successfully added Project 2 card into HTML markup."
} else {
    # 支援只有 `n 的情況
    $targetEndArticleUnix = "      </div>`n    </article>`n  </div>`n</section>"
    $replacementUnix = "      </div>`n    </article>`n`n" + $project2Card + "`n  </div>`n</section>"
    $content = $content.Replace($targetEndArticleUnix, $replacementUnix)
    Write-Output "Successfully added Project 2 card into HTML markup (unix style)."
}

[System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
Write-Output "File saved: $(Get-Item $filePath).Length bytes."
