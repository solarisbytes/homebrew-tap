cask "pinsnap" do
  version "0.3.1"
  sha256 "6468caa491081f125d1e38837085b66db7e3a5b8c78427f604b425291abcacb7"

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
