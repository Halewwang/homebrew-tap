cask "prism" do
  version "1.15.12"
  sha256 "8a90cb98240670d238235cf9641cff52626f872214ea3744caf68e56d502c8b8"

  url "https://github.com/Halewwang/Prism/releases/download/v#{version}/Prism-#{version}-universal-test.dmg",
      verified: "github.com/Halewwang/Prism/"
  name "Prism"
  desc "Native macOS browser router with URL rules, source-app routing, and link preview"
  homepage "https://prismlink.cc/"

  livecheck do
    url "https://github.com/Halewwang/Prism/releases"
    regex(/Prism[._-]v?(\d+(?:\.\d+)+)-universal-test\.dmg/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on macos: ">= :sequoia"

  app "Prism.app"

  zap trash: [
    "~/Library/Application Support/Prism",
    "~/Library/Caches/com.prism.app",
    "~/Library/HTTPStorages/com.prism.app",
    "~/Library/Preferences/com.prism.app.plist",
    "~/Library/Saved Application State/com.prism.app.savedState",
    "~/Library/WebKit/com.prism.app",
  ]

  caveats <<~EOS
    Prism Public Test is currently ad hoc signed (not yet Apple notarized).
    Install with `--no-quarantine` to bypass the first-open Gatekeeper prompt:
      brew install --cask --no-quarantine halewwang/tap/prism
    Or clear quarantine after installing:
      xattr -dr com.apple.quarantine /Applications/Prism.app
  EOS
end
