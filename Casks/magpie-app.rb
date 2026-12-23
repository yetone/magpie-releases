cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7215"
  sha256 arm:   "1ad9c73ad2ac8805245c82f020070483cbbb4e0ec78ca65791cb1661dca9be2d",
         intel: "84e3d36a58ec2526ce081f3f2cd908c5616c9bdeace0f5808d03236d45493d2c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
