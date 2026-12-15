cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6595"
  sha256 arm:   "a9a6436e48b329da41aaa1c0b94b47a0bb2626e26cbb6d48e9c4613fe4b38ce2",
         intel: "af72067a00a175c5cb7a49e2f2187b8eaacfec5ce1150e5071065255ae0f30e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
