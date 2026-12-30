cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8085"
  sha256 arm:   "d595224195dd7777b553c9c9b80b63d206667c9853dc739869eadae2cdf49b1e",
         intel: "428e42d60ab02ba8dac503246497e91e886eb70ad71d60b9ed21189e365fa269"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
