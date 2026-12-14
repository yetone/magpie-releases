cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6478"
  sha256 arm:   "a4919273d5aea9d4c1d3fb2c657058fc8aca7f07d944fe9dbfa17e56c70bec6c",
         intel: "17492b9acd406400cd1695ec1c34c4ea8c8050d742b6bb8c0bdad2fb1f608319"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
