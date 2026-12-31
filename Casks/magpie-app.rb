cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8104"
  sha256 arm:   "9db8ef43170511dce0a4869803038b715eb6b9a87c965c39bf9cfad9e3dbb84e",
         intel: "9e06247a285a0dd257fece4267341b4322883967946d7172abfb144426a24bdd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
