cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6457"
  sha256 arm:   "9f296973a0a11b986719531d7d3ea5cc7df3946db07e1b991aa8d630b7715813",
         intel: "9e40a88c9652aa01b502adcfd5c903345dfddc978575fab193a752a2e1e13637"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
