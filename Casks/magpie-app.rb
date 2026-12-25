cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7664"
  sha256 arm:   "b049c7a10a5bbf40a5ff58c0e26464b6401113f3ac8895cfae341039e4ef197c",
         intel: "4055f638f4c229f8e51baab33678d204f816949f66b24725c77329e4cca87b56"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
