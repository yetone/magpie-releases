cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7212"
  sha256 arm:   "6103b25ce1ba23511c2f1689fcb5df2bbebaf112fc4bded31f68f50b70e135aa",
         intel: "967346d647a6a97bd928620fac6653b16fc05db93cf5ff93135cac70c21826e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
