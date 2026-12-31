cask "teyrin" do
  arch arm: "arm64"

  version "0.10.34"
  sha256 "5ea8eb98dc725056422b8709dce23eb42230d0f634e3deb095049abf87fa35f2"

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
