cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6032"
  sha256 arm:   "ac6823ab30eb92d16cc2b51fe0af2945fd6d953d245f8d83e1430b3adbeaa6b0",
         intel: "5e8bb91ae1925c78c4f58bdcbad5748af3aed77ed124ba1eeb146d7e61e206a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
