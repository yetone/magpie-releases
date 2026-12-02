cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5444"
  sha256 arm:   "fb3763c009d792220fd997e5fdd4186ccd2c1a806578ed19683c677f47a3a682",
         intel: "6777601adac038f2dec2b219d23548d96f724d73fafc3f48393dba1a99896f1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
