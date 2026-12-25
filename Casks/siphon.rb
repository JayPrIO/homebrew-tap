cask "siphon" do
  version "0.1.0"
  sha256 "5e10aa8810ba2dbaeb25088684e2f42e52b85390783f803931a777c424a6fa72"

  url "https://github.com/KaiHiwatari8/homebrew-tap/releases/download/siphon-#{version}/Siphon-#{version}.dmg",
      verified: "github.com/KaiHiwatari8/homebrew-tap/"
  name "Siphon"
  desc "Removes apps with the files they leave behind, and clears safe caches"
  homepage "https://siphon.docs.jaypr.io/"

  livecheck do
    url :url
    regex(/^siphon[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sequoia

  app "Siphon.app"

  uninstall quit: "io.jaypr.siphon"

  zap trash: [
    "~/Library/Application Support/io.jaypr.siphon",
    "~/Library/Caches/io.jaypr.siphon",
    "~/Library/HTTPStorages/io.jaypr.siphon",
    "~/Library/Preferences/io.jaypr.siphon.plist",
    "~/Library/Saved Application State/io.jaypr.siphon.savedState",
  ]

  caveats <<~EOS
    This version is not notarised by Apple, so macOS blocks it the first time.
    To allow it, try to open Siphon once, then go to
    System Settings > Privacy & Security and choose Open Anyway.

    More: https://siphon.docs.jaypr.io/install/#first-open
  EOS
end
