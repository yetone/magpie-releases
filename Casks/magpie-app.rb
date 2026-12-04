cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5637"
  sha256 arm:   "5d0598dae599fd508305d0fcead5fd05d4a0015ec4ece00069c39ddf5e4dfe80",
         intel: "ae1cc47145af015d452034cf74c4b9ed2f9b9b3fd0dda9350902178903e142e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
