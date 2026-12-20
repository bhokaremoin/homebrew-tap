cask "devutility" do
  version "1.0.1"
  sha256 "6e38a283facbf03a318d8626ea312699dacecee40e845e7cbce12d866e5fc581"

  url "https://github.com/bhokaremoin/DevUtility/releases/download/v#{version}/DevUtility-#{version}.dmg"
  name "DevUtility"
  desc "Utility toolkit for developers on macOS"
  homepage "https://github.com/bhokaremoin/DevUtility"

  depends_on :macos

  app "DevUtility.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DevUtility.app"],
                   sudo: false
  end

  uninstall quit: "org.reactjs.native.DevUtility"

  caveats <<~EOS
    DevUtility is an unsigned, open-source application.

    macOS Gatekeeper may block it on first launch.
    To open it: right-click (or Control-click) the app icon
    in your Applications folder and select "Open", then confirm.

    Alternatively, run:
      xattr -d com.apple.quarantine /Applications/DevUtility.app
  EOS
end
