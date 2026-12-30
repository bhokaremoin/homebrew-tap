cask "devutility" do
  version "1.2.0"
  sha256 "cbb1bf8335e2485e34272a5898ad7823f14c3de06a42ee3a4e7d083a272d7d90"

  url "https://github.com/bhokaremoin/DevUtility/releases/download/v#{version}/DevUtility-#{version}.dmg"
  name "DevUtility"
  desc "Utility toolkit for developers on macOS"
  homepage "https://github.com/bhokaremoin/DevUtility"

  depends_on :macos

  app "DevUtility.app"

  uninstall quit: "org.reactjs.native.DevUtility"
end
