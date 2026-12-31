cask "teyrin" do
  arch arm: "arm64"

  version "0.10.35"
  sha256 "a8830b4937698fc02978088ef1087f115881594ebd0938452367685a3d0e6ce5"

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
