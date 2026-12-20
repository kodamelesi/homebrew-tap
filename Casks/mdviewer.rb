cask "mdviewer" do
  version "0.11.3"
  sha256 "c0b651fc1f52e11696f9e45e3cdbdfd8bbed5e1420f316ef0c3cc021a521e83c"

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
