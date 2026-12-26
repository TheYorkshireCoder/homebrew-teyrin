cask "teyrin" do
  arch arm: "arm64"

  version "0.10.15"
  sha256 "20d264daff0098329780375adc5f280d2e9065714b6e9740915a67edb51de999"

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
