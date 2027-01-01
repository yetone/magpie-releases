cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8178"
  sha256 arm:   "405b5503e172101927b7865418c49104aeb39ad0cf920552e5ff402d1f84bbd4",
         intel: "fc293c37802a2033607090ce71a7ec47d43a5161ce865646274548b3d296529c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
