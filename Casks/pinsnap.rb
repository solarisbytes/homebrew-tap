cask "pinsnap" do
  version "0.4.0"
  sha256 "19f362e8694418d368ad93f20413b80a964796e1bfa46ba9cb46f8e502532b04"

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

  preflight do
    installed = appdir/"PinSnap.app"
    if installed.directory?
      result = system_command("/usr/bin/codesign",
                              args: ["-dv", "--verbose=4", installed],
                              must_succeed: false, print_stderr: false)
      cdhash = (result.stdout + result.stderr)[/^CDHash=(.+)$/, 1].to_s.strip
      (staged_path/".pinsnap-old-cdhash").write(cdhash) unless cdhash.empty?
    end
  end

  postflight do
    old_hash_path = staged_path/".pinsnap-old-cdhash"
    if old_hash_path.file?
      old_hash = old_hash_path.read.strip
      old_hash_path.delete
      installed = appdir/"PinSnap.app"
      result = system_command("/usr/bin/codesign",
                              args: ["-dv", "--verbose=4", installed],
                              must_succeed: false, print_stderr: false)
      new_hash = (result.stdout + result.stderr)[/^CDHash=(.+)$/, 1].to_s.strip
      if !new_hash.empty? && new_hash != old_hash
        system_command("/usr/bin/tccutil",
                       args: ["reset", "ScreenCapture", "io.github.solarisbytes.PinSnap"],
                       must_succeed: false, print_stderr: false)
      end
    end
  end

  caveats <<~EOS
    PinSnap is currently ad hoc signed and not notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/PinSnap.app"
    or right-click PinSnap.app and choose Open.
    Because ad hoc signatures change on every release, upgrades clear the stale
    Screen Recording permission entry. After launching the new version, PinSnap
    registers again; grant Screen Recording permission in System Settings and
    relaunch PinSnap. If it still fails, remove the old PinSnap entry in System
    Settings -> Privacy & Security -> Screen Recording, then open System Settings
    from PinSnap's permission alert and grant it again.
  EOS
end
