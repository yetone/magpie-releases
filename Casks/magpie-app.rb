cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6114"
  sha256 arm:   "c71e6a6034169034bf6568b1f64b16e93231e24a11e20f0d5460053b4af1b557",
         intel: "fad904b7b5ad367cec3e7bca2d90ccc8db3ed0dab371cf52479351dc272605cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
