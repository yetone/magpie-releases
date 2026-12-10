cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6085"
  sha256 arm:   "415c183450d54a788c2a00514827c4ccf0867c2138989959763f38de09951a57",
         intel: "471328a694c87af25ca4625eab0a5132cf0d0665aa1826f152999e65e5d0f38f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
