cask "everyai" do
  version "0.2.0"
  sha256 "26f669a828b7caff60040f0c0222c8d0c0362e2a4b7b3430f744603afa09908f"

  url "https://github.com/xuckless/everyai-mono/releases/download/v#{version}/EveryAI-#{version}.dmg"
  name "EveryAI"
  desc "Every coding agent, one workspace"
  homepage "https://github.com/xuckless/everyai-mono"

  livecheck do
    url :url
    strategy :github_releases
  end

  # The app updates itself (Sparkle); brew upgrade --greedy still works.
  auto_updates true
  depends_on macos: ">= :sequoia"

  app "EveryAI.app"

  zap trash: [
    "~/Library/Application Support/dev.alidirect.everyai",
    "~/Library/Caches/dev.alidirect.everyai",
    "~/Library/Preferences/dev.alidirect.everyai.plist",
    "~/Library/Saved Application State/dev.alidirect.everyai.savedState",
  ]
end
