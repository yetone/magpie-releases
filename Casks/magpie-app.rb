cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6523"
  sha256 arm:   "3da813232b3e23ede54e4bdbf778a5acb4614371d2c9843a1e284729b8c3f064",
         intel: "edc43ca2004aeeb953f6cba5ef21a37c40cfa24de554b9c3f5d465b375f36436"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
