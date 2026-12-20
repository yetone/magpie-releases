cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6978"
  sha256 arm:   "d70027988dd70809d8977e5b2d5af17e68ba270d92abbd4a53b6a8d39895bc97",
         intel: "6540ba4536a64552fa07146199cb21e2a7e5298de599038fb4f8fce2deea130f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
