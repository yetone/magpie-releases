cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6713"
  sha256 arm:   "f67c836e293038d1f2edc6591e16495178f109d1cd211fd75f10112e1e6eaf94",
         intel: "8c15b70d17652c1cb767d090f5735d120949421994f10e99025559bea9d29da4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
