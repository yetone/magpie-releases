cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6798"
  sha256 arm:   "9e3e30c0928dfc77711bba88aeff05739000ad9a610780b637fe6e236c7a9ac5",
         intel: "9d3b6bb77b64793396eae1ffa2512e3a287d124bc2c8df3436d65c21a6f65cae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
