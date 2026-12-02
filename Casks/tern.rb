# Cask template: scripts/release.sh fills repo (from Cargo.toml's repository), version and sha256
# and writes the result to target/release/bundle/tern.rb. Copy that into the tap
# (<owner>/homebrew-tern, Casks/tern.rb); then `brew install --cask <owner>/tern/tern`.
cask "tern" do
  version "0.6.0"
  sha256 "243453b9af2fac721bdf66afcbee18aa30c76452ae033afdc48b41e1506847fc"

  url "https://github.com/itskamol/tern/releases/download/v#{version}/tern-#{version}-macos-arm64.zip"
  name "tern"
  desc "Fast, low-memory SSH terminal"
  homepage "https://github.com/itskamol/tern"

  livecheck do
    url :url
    strategy :github_latest
  end

  # tern downloads and installs its own updates (signed like the installed app), so Homebrew
  # does not race it.
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "tern.app"

  # Built and signed on its maintainer's Mac with a local certificate, not notarised: without
  # this, Gatekeeper refuses to open the downloaded app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/tern.app"]
  end

  zap trash: [
    "~/Library/Application Support/tern",
    "~/Library/Logs/tern",
  ]
end
