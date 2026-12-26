cask "teyrin" do
  version "0.10.11"
  sha256 "b1a432f9865e1fdbcb8aae06e029d56ac63c9d4ec69007c4b75f02cf224d4eca"

  url "https://download.teyrin.app/Teyrin-#{version}-mac-arm64.dmg",
      verified: "download.teyrin.app/"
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
