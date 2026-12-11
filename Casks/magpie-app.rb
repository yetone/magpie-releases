cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6225"
  sha256 arm:   "ce38e5b9bdc5f34e87f4959ea569323008b21be8f649a495c8a0e65a6ea6ca98",
         intel: "cca3a572c3d41e72f6c72caf99a363fc4e65fb77ae2df3a6f75e62a6fdb52426"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
