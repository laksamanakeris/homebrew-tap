cask "bloodlens" do
  version "0.3.0"
  sha256 "d4424328a5d4bf286980bcbc9f356755afcdae7a73da4265a94d79ba3146b9af"

  url "https://github.com/laksamanakeris/bloodlens/releases/download/v#{version}/Bloodlens-macos-arm64.zip"
  name "Bloodlens"
  desc "Native user interface for Kubernetes clusters"
  homepage "https://github.com/laksamanakeris/bloodlens"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "kubernetes-cli"
  depends_on macos: :sequoia

  app "Bloodlens.app"

  zap trash: "~/Library/Application Support/Bloodlens"

  caveats <<~EOS
    Bloodlens has no Apple Developer signature, so macOS blocks its first start.
    Open it once, and click Done. Then open System Settings > Privacy & Security,
    and click Open Anyway. Each step:
      https://github.com/laksamanakeris/bloodlens/blob/main/docs/first-start.md

    The Helm pages need helm: brew install helm
  EOS
end
