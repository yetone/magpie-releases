cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8115"
  sha256 arm:   "7011bd65eb5ae3bb4b4a6c4f8c7056b9d09e2934217c687a2a76778e40ec5dff",
         intel: "25a357f75767db3a3660fae406a5bdc75d48fdc6f62f3ecf62a23cd2d5f52e41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
