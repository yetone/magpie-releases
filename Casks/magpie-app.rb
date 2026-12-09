cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6034"
  sha256 arm:   "040a41c07595ae7f649da654b1fe68a834ea7f28a92825d3701ad2797f925a10",
         intel: "3ab67eb11cf1a80455579d46ec9cb955c1cff662069dab9ba35213e2b3174fd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
