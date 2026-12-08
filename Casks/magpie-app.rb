cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5976"
  sha256 arm:   "bd1451dcefddd214d7c55e413229bef69ac8af5c1819eb2849127cdb9eacd51e",
         intel: "3f052e918f456af99a10bf33ac96319f7d8677b03facba2be7a24d20a5709801"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
