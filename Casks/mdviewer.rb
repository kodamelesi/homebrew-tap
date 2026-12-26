cask "mdviewer" do
  version "0.11.5"
  sha256 "ddb1ec07d58b4c7fa76ec5685a8c00c1b3d892f8b123c2affc23ec01b6b58392"

  url "https://github.com/kodamelesi/mdV/releases/download/v#{version}/MDViewer_#{version}_macos-universal.dmg"
  name "MDViewer"
  desc "Markdown viewer and editor for notes kept in plain files"
  homepage "https://github.com/kodamelesi/mdV"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :catalina"

  app "MDViewer.app"

  # The app is not signed with an Apple Developer ID. Without this macOS
  # refuses to open it until it is allowed in System Settings.
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/MDViewer.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/local.mdviewer.desktop",
    "~/Library/Caches/local.mdviewer.desktop",
    "~/Library/WebKit/local.mdviewer.desktop",
  ]
end
