cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6718"
  sha256 arm:   "43d583d3aa62f30cdd3fd7c7102378408d178ff37af677dac160a20f70da0649",
         intel: "5efd29b197af60709741fe4e86182a95ae91e50ff26d0e97ad00411b7a7acf0a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
