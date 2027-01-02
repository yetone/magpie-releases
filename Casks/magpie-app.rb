cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8255"
  sha256 arm:   "5ed15e1f8fac8dde9fabbd758c7fec0545a38fb73f7ab1ba2423d5605b75c85a",
         intel: "236bdfd3f141aca1cc213e6133eaa6423a644d26b3295a118657a7afe826f1a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
