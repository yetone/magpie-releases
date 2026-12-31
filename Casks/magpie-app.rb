cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8164"
  sha256 arm:   "7236369a213083a8d35eb6792b1a9a2dc23d05d75bc2b86f7fef144ec158e783",
         intel: "7ebb942f5abd2d43a34689fa45ed83574a2b5cda58545c5e093e9ee5c263ba52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
