cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5242"
  sha256 arm:   "70b30e694663ab386b2446894cd51cb424e5bf21fe33356521eb6b55bf8cec88",
         intel: "1444123281c3f8f523c6ecc2efa5a2be1fc7d362f2ada1d6e753c53ae25b7c03"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
