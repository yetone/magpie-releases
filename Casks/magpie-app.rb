cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5811"
  sha256 arm:   "ca795c261b1cb2df1ddfcdf47a7477d15da805a8013c932334e1c4db0efb8ec4",
         intel: "db1246f92e1cdfc2c3520f6e18da17699636e32d3455a1d7827548bc3c668c19"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
