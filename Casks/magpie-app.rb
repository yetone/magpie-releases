cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5121"
  sha256 arm:   "80bcf015620320cd074cc4d697b75de135809f235e0142bd586c2899e044d754",
         intel: "dcbff85dc4bdef8ad6a41f3d39fa36e86c3112d6b47583142360aa7786836fd9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
