cask "teyrin" do
  arch arm: "arm64"

  version "0.10.13"
  sha256 "81f9ea92cf69423c695c43ee9f304e239e640700a6dfb05e8562301c8ffe24f0"

  url "https://download.teyrin.app/Teyrin-#{version}-mac-#{arch}.dmg",
      verified: "download.teyrin.app/"
  name "Teyrin"
  desc "Personal AI workspace for documents, research and code"
  homepage "https://teyrin.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Teyrin.app"

  zap trash: [
    "~/Library/Application Support/Teyrin",
    "~/Library/Caches/com.teyrin.desktop",
    "~/Library/Preferences/com.teyrin.desktop.plist",
    "~/Library/Saved Application State/com.teyrin.desktop.savedState",
  ]
end
