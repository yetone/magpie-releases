cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7284"
  sha256 arm:   "ced345aeccab89792cb2e6069838c7555fe68e6f618db8c0f582cf94dbb08b2d",
         intel: "24040fcca78eb2ede091c573d197db72e4495329634b5305d40a28dcf7c65c45"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
