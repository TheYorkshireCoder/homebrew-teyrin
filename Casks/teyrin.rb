cask "teyrin" do
  arch arm: "arm64"

  version "0.10.16"
  sha256 "65f44b624f1a5eac57463189883cb02046225dd73916cdf2d6f78422d0b07410"

  url "https://download.teyrin.app/Teyrin-#{version}-mac-#{arch}.dmg"
  name "Teyrin"
  desc "Personal AI workspace for documents, research and code"
  homepage "https://teyrin.app/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Teyrin.app"

  zap trash: [
    "~/Library/Application Support/Teyrin",
    "~/Library/Caches/com.teyrin.desktop",
    "~/Library/Preferences/com.teyrin.desktop.plist",
    "~/Library/Saved Application State/com.teyrin.desktop.savedState",
  ]
end
