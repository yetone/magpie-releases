cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5672"
  sha256 arm:   "1c0cb763a29da6734420145533880ff5e50745ed1d8c1760f0552bce378cf1d5",
         intel: "c3af4807816356d93dabab2d17fefdbe98f925d84fddee68201b81c11ab82861"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
