cask "teyrin" do
  version "0.10.12"
  sha256 "59d96617f6dfec6e3f5c8bccd073a75bc50740b7557ed3b4ef227ed8dbf12a8e"

  url "https://download.teyrin.app/Teyrin-#{version}-mac-arm64.dmg"
  name "Teyrin"
  desc "Apache-2.0 desktop AI workspace for documents, research and code"
  homepage "https://teyrin.app/"

  livecheck do
    url "https://download.teyrin.app/teyrin-mac-arm64.json"
    regex(/\\"version\\":\\"(\d+(?:\.\d+)+)\\"/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Teyrin.app"

  zap trash: [
    "~/Library/Application Support/Teyrin",
    "~/Library/Caches/com.teyrin.desktop",
    "~/Library/Preferences/com.teyrin.desktop.plist",
    "~/Library/Saved Application State/com.teyrin.desktop.savedState",
  ]
end
