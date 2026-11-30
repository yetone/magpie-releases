cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5184"
  sha256 arm:   "cf5a5ff27f057438e7ee9e554ad1e05f1648382a781063e696df1e71f7b50816",
         intel: "2b11fe73518840710600dc17fdd7b497f182295c9f57d9737eca4e075337046f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
