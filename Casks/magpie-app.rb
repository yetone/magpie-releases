cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6464"
  sha256 arm:   "08f3c795a25c893e0a7419a5efc1edb6b3df5c5eba7ae4ca4171ec0be0594bbd",
         intel: "14ab69c096d9acf18d413a19c11221028f12ec29ce3fa9743888ee3c8c4070dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
