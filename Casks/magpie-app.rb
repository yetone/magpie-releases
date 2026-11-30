cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5160"
  sha256 arm:   "61ea5940b92cbf567087012322fda3713d3aec743d817678374e3d9dc09bc5fd",
         intel: "f11b1709683e8bfa8b063d8cc91946659183b2637d112753f93c096798d7c3fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
