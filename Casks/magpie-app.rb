cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6805"
  sha256 arm:   "025ad50c11be9c3075dbbcaa91a7a865f3132405c57361a278a54106ac50b2f5",
         intel: "504d28036ea5e24014fedd0fd9cc2cb0c3b9d136da1c0cf22702517214ec4770"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
