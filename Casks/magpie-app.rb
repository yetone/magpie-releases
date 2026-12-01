cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5237"
  sha256 arm:   "77610bfc6476dd53ff437ceb468e163f0fcceefbffcf1248d7af6e3e262692a6",
         intel: "022906f6c2988709981f407bfeead2cffbddda05e757f272c7326b250b7a8c37"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
