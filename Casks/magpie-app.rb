cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7961"
  sha256 arm:   "fd038db5ca7cdd427e76ab7d096f768ed8ddfceedfcc18b48f9472ef1a037cd6",
         intel: "31ca4f0a44ce35c9897f0ede9d7c25389f04c63078ba22ebc7f51dc924582ff0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
