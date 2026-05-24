cask "cling-mac" do
  version "1.0.0"
  sha256 "523a5f364f41690ee45dfb8d212dbd5a3b5483e8cada2bf784abe8160e7a2171"

  url "https://github.com/limsangjin12/cling-mac/releases/download/v#{version}/Cling-#{version}.zip"
  name "Cling"
  desc "Menu bar window manager"
  homepage "https://github.com/limsangjin12/cling-mac"

  depends_on macos: :sonoma

  app "Cling.app"

  postflight do
    lsregister = "/System/Library/Frameworks/CoreServices.framework/Frameworks/" \
                 "LaunchServices.framework/Support/lsregister"
    system_command lsregister, args: ["-f", "#{appdir}/Cling.app"]
  end

  uninstall quit: "com.jin.cling"

  zap trash: "~/Library/Preferences/com.jin.cling.plist"
end
