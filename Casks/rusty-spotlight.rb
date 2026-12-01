# The Homebrew cask. scripts/release.sh fills in the version and checksum and
# puts the result in github.com/blackkspydo/homebrew-tap as Casks/rusty-spotlight.rb.
cask "rusty-spotlight" do
  version "0.3.0"
  sha256 "f0351f46d5c45a32ee2b147793a0133db4aba00f6c0ffd8d34e19b823d1eb6c2"

  url "https://github.com/blackkspydo/rusty-spotlight/releases/download/v#{version}/Rusty-Spotlight-#{version}.zip"
  name "Rusty Spotlight"
  desc "Spotlight replacement written in Rust"
  homepage "https://blackkspydo.github.io/rusty-spotlight/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Rusty Spotlight.app"

  uninstall quit: "io.github.blackkspydo.rusty-spotlight"

  zap trash: [
    "~/.config/rusty-spotlight",
    "~/Library/Application Support/rusty-spotlight",
    "~/Library/Logs/rusty-spotlight",
  ]

  caveats <<~EOS
    This build targets macOS 14 and later. Runtime testing on Sonoma is pending.

    Open Rusty Spotlight once from Applications; it then opens at login.
    Option-Space opens it until you choose another shortcut in Settings.

    If you installed an earlier copy from source, remove it first with
    scripts/uninstall.sh, so the shortcut isn't taken twice.
  EOS
end
