cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7968"
  sha256 arm:   "1a9878fb49f2d7931a50684df0c34b692e472ea970ee0e1589b4bef91b9e8ab6",
         intel: "8234036ced6a90f55900730d24210631e96a652268aa678bd1f334c23fbcf88d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
