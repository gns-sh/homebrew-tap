cask "genius" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.7"
  sha256 arm:   "7af49bc05626f2151f4ce648ace4d790c1ade3a9c7b511047318c302e539f0d0",
         intel: "4d4cd711e4e129a41f5dd6d9f30febd86caea22980602962c2c56bdda1bf09da"

  url "https://s3.gns.sh/releases/v#{version}/genius-#{version}-macos-#{arch}.dmg",
      verified: "s3.gns.sh/releases/"
  name "Genius"
  desc "Local-first GPU-accelerated Markdown editor"
  homepage "https://gns.sh"

  livecheck do
    url "https://s3.gns.sh/channels/stable/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # LSMinimumSystemVersion in the bundle is 11.0.
  depends_on macos: ">= :big_sur"

  app "Genius.app"

  caveats <<~EOS
    If Genius is currently ad-hoc signed, install with --no-quarantine to avoid
    macOS Gatekeeper warnings:
      brew install --cask --no-quarantine gns-sh/tap/genius

    Or clear the quarantine attribute after installation:
      xattr -dr com.apple.quarantine /Applications/Genius.app
  EOS

  # Notes live in folders the user picks; nothing to remove. The seeded
  # default space stays under ~/.local/share/genius and is user data.
  zap trash: [
    "~/.config/genius",
    "~/.local/state/genius",
  ]
end
