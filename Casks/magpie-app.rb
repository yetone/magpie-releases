cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8106"
  sha256 arm:   "880b803fd5257f3c1329641223abbd268849fd22ecd8bbf9168d65390364d465",
         intel: "ffb20c11045207fdf4f49303ea0b8da7aef3145e6410c175b98c8cf8db590b98"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
