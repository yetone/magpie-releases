cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7394"
  sha256 arm:   "5f972b4522bce8d76b5fe18155fb99f7f7e3e61af124cb2f5158aaa8baa5f71a",
         intel: "dfae1a74febf6ef321aca3ea973f9c93f6a4adcc9a39ba19001bad1283b2fa08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
