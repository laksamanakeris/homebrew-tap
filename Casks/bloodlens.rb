cask "bloodlens" do
  version "0.4.0"
  sha256 "e34bc2728fd6fa704ca31020e526af1014bbf2d0a55d63ad2d3be6fca3434941"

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
