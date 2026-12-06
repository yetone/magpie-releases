cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5843"
  sha256 arm:   "51bbf1d458154d7765290dcbd8abe945910c2c14be4ced40730631144c3cfb18",
         intel: "da6367b70e0f068b31408ac5bef106e62d502b6a0b2d637f88e6755a8f0cd31d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
