cask "tatami" do
  # 兩個值都由上游的 Scripts/release.sh 跑完之後直接印在螢幕上。
  version "0.1.6"
  sha256 "ec77c51c68f7d9767abadce01edb33023240ac97e78b314020de004c12fb1d64"

  url "https://github.com/Mikimoto/homebrew-tatami/releases/download/v#{version}/tatami-#{version}.dmg"
  name "tatami"
  desc "Window manager with a layout per space, a grid panel, and drag snapping"
  homepage "https://github.com/Mikimoto/homebrew-tatami"

  # dmg 裡只有 arm64（release.sh 沒有建 universal），Intel 裝了打不開。
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tatami.app"
  # CLI 與 .app 是**同一個執行檔**，所以 binary 指進 bundle：一個產物、一個版本、
  # 永遠同步。裸打 `tatami` 印用法字串而不是開第二個選單列圖示——那件事由
  # LaunchContext 判斷（看 __CFBundleIdentifier 等不等於自己的 bundle id）。
  binary "#{appdir}/Tatami.app/Contents/MacOS/Tatami", target: "tatami"

  zap trash: "~/.config/tatami"

  caveats do
    <<~EOS
      tatami 需要「輔助使用」權限才能移動視窗：

        系統設定 → 隱私權與安全性 → 輔助使用 → 打開 Tatami

      撥開之後要重開一次 app——TCC 不會套用到已經在跑的行程。

      設定住在 ~/.config/tatami/。範本在
      https://github.com/Mikimoto/homebrew-tatami/blob/master/examples/layout.json
    EOS
  end
end
