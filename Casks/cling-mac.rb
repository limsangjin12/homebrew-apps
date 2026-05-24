cask "cling-mac" do
  version "1.0.0"
  sha256 "22e9b7dd8324bedf89bbdc8a19302b92843f85278353479ed0098a2209c923d6"

  url "https://github.com/limsangjin12/cling-mac/releases/download/v#{version}/Cling-#{version}.zip"
  name "Cling"
  desc "Menu bar window manager"
  homepage "https://github.com/limsangjin12/cling-mac"

  depends_on macos: :sonoma

  app "Cling.app"

  postflight do
    lsregister = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    system_command lsregister, args: ["-f", "#{appdir}/Cling.app"]
  end

  uninstall quit: "com.jin.cling"

  zap trash: "~/Library/Preferences/com.jin.cling.plist"
end
