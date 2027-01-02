cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8267"
  sha256 arm:   "3f3576e7c4ff7057453a53dfb3cea9b3ffebed77b8ce558cf35429b96235dff8",
         intel: "b95a141ae4f38841ca287bfb0b0a2fbd42e6c67a6a94ee464045a2f2e35a15e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
