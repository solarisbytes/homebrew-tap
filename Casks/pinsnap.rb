cask "pinsnap" do
  version "0.1.1"
  sha256 "55ba59f463fa2848b53f599fe03a5270390f8a520128063a7162224b6941803d"

  url "https://github.com/solarisbytes/PinSnap/releases/download/v#{version}/PinSnap-#{version}.zip"
  name "PinSnap"
  desc "Lightweight native macOS screenshot and pinning tool"
  homepage "https://github.com/solarisbytes/PinSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "PinSnap.app"

  uninstall quit: "io.github.solarisbytes.PinSnap"

  caveats <<~EOS
    PinSnap is currently ad hoc signed and not notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/PinSnap.app"
    or right-click PinSnap.app and choose Open.
  EOS
end
