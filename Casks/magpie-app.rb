cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5255"
  sha256 arm:   "0acf3a1126cfccf9ea2f7eff675e817268894bbddc361456ccb43b6b21d8ccc6",
         intel: "7bb7b30c75307da55154b23dbd2e4e2863ca4b07eab9e7ca2b2b784895354fef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
