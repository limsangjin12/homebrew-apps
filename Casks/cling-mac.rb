cask "cling-mac" do
  version "1.0.0"
  sha256 :no_check

  url "https://github.com/limsangjin12/cling-mac/releases/download/v#{version}/Cling-#{version}.zip"
  name "Cling"
  desc "Menu bar window manager for macOS"
  homepage "https://github.com/limsangjin12/cling-mac"

  app "Cling.app"

  zap trash: [
    "~/Library/Preferences/com.jin.cling.plist",
  ]
end
