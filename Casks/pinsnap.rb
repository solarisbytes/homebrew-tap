cask "pinsnap" do
  version "0.2.0"
  sha256 "d51a31dbc04fa6b05735d8b635bea506c390ade677f0b8418fa3d4a97b38567c"

  url "https://github.com/solarisbytes/PinSnap/releases/download/v#{version}/PinSnap-#{version}.zip"
  name "PinSnap"
  desc "Lightweight native macOS screenshot and pinning tool"
  homepage "https://github.com/solarisbytes/PinSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "PinSnap.app"

  uninstall quit: "io.github.solarisbytes.PinSnap"

  caveats <<~EOS
    PinSnap is currently ad hoc signed and not notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/PinSnap.app"
    or right-click PinSnap.app and choose Open.
  EOS
end
