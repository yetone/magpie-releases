cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7326"
  sha256 arm:   "c4b575610c873e7273b636704170460ed8cf601b756dba13b34679670a89274b",
         intel: "fa7a24db6e40e76f05197b3276b70088b06cb6bfff61cfc50a276afe8edfa977"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
