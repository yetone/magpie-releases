cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6441"
  sha256 arm:   "95a6360fefcbd1da8c3cfd96109e276952f4922e492d4a1ac47a59ce008250af",
         intel: "80eabd7699d0a0060ddc17aad4a3f0f469fc4342f38a55773dead20cc77cebbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
