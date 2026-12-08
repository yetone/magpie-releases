cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5922"
  sha256 arm:   "1cc2ecbb93fba9ee9933ca0e988b9ece55959e43df03e16b50b01ef79ea72937",
         intel: "157e4330dbe16576f9709a8321a8e620665b5b646621195587fe67ddfa7ced63"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
