cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7626"
  sha256 arm:   "901d6034e3787bf733a2158b58a873525058816c2f919d836c21a62e799ef72a",
         intel: "39853c927fdd30872fa8f6221af17214118db27fdc01b2619e7db7e66f02ccf9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
