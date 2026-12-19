cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6736"
  sha256 arm:   "7005b1c2afbd4387b0a57da28d1844ffe6c7bfa96285090f53a134f482d86b54",
         intel: "f93a5e19eb14e877d7e0fd08b9808f618b51cc3d8b9ffdaa8d24a5dc7c861cc6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
