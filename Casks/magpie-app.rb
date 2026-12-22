cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7089"
  sha256 arm:   "c67e141a8592bbc44c86ab75f731500f96fc8d8ad194c0a4a2cc48ec0e0b9707",
         intel: "f27a8c0578e8052e251c9548f05a90af2747fcf57e3d376d90d6391d37d854e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
