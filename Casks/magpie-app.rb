cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7589"
  sha256 arm:   "dcb597cc892181f1e5a11aed0902f1568c10ab6bfe1997535f12f6ab207f6883",
         intel: "af55114fb03ff4dfacaccddd592922ee706e16b30b68abf2b68703a6864dc303"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
