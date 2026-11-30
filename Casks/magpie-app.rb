cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5142"
  sha256 arm:   "ae53cd01779922e286e2782c9b630aa7e034529cff57846d3e2e7423ad764f21",
         intel: "83d81f197abf4c3e2959edcccc1c21cf3e1b091cd35e3489fc0a676ce7803189"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
