cask "teyrin" do
  arch arm: "arm64"

  version "0.10.33"
  sha256 "89d606a77e75769205ee47204fc5c59002779f1d35be75b8ed53b6d5d6230134"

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
