cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7147"
  sha256 arm:   "96215f4d376ebfe090adf35720d11b59881b8385a2fba38b1b6d96a0c681dda0",
         intel: "89e9187293969fa3d6adba385d92974116112c1efc66fc45ddbd26d3dcd61dfa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
