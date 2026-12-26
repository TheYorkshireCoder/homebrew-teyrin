cask "teyrin" do
  version "0.10.10"
  sha256 "b92259aaa47ceccbde8bebc706e7f6b5395ede7c6549891b8918ece554c7a01f"

  url "https://download.teyrin.app/Teyrin-#{version}-mac-arm64.dmg"
  name "Teyrin"
  desc "Apache-2.0 desktop AI workspace for documents, research and code"
  homepage "https://teyrin.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Teyrin.app"

  zap trash: [
    "~/Library/Application Support/Teyrin",
    "~/Library/Caches/com.teyrin.desktop",
    "~/Library/Logs/Teyrin",
    "~/Library/Preferences/com.teyrin.desktop.plist",
  ]
end
