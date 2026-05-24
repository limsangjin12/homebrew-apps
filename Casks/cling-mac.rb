cask "cling-mac" do
  version "1.0.0"
  sha256 "8331437da765b57a198b409eb188cf12aeb3a4db4afa43bcb4e522c1214df966"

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
