cask "simutil-desktop" do
  version "0.7.0"
  sha256 "5f172d2de9302b41db091526b586100214c572a3d49ddae7fc5ff643505a7471"

  url "https://github.com/dungngminh/simutil/releases/download/app-v#{version}/SimUtil-macos.dmg"
  name "SimUtil"
  desc "Stream and control Android emulators and iOS simulators side by side"
  homepage "https://github.com/dungngminh/simutil"

  # adb for Android devices, ffmpeg for recordings; scrcpy-server ships in
  # the app.
  depends_on cask: "android-platform-tools"
  depends_on formula: "ffmpeg"
  depends_on macos: :monterey

  app "SimUtil.app"

  # Unsigned builds carry no notarization ticket; without this Gatekeeper
  # reports the app as damaged. Drop once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SimUtil.app"]
  end

  zap trash: [
    "~/Library/Application Support/me.dungngminh.simutil",
    "~/Library/Caches/me.dungngminh.simutil",
    "~/Library/Preferences/me.dungngminh.simutil.plist",
  ]
end
