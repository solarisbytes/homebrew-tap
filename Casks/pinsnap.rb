cask "pinsnap" do
  version "0.3.2"
  sha256 "4fb72f7b396c6b9ee833278f525bc8ebd874e2841a2ae30b3fb96ca9386790bd"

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
