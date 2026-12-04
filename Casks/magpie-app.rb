cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5593"
  sha256 arm:   "79c1daf6a4ef9dda6eb48112fc35dc38f48d2e02e41775b08a20951f33784620",
         intel: "8f48205f2d836fc34348b202c7f7ab96cddad4ebf6b5458811e4e067ca46ba4d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
