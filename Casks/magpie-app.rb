cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5872"
  sha256 arm:   "2317694ab42f35241466ea694e1eaad973d2eec418f75f2051abb9e13929ae86",
         intel: "d922edb5298e7a811057093faed8470af2c325aad69f5421afb19fa8e77db540"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
