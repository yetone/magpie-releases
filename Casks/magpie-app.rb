cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5254"
  sha256 arm:   "e9d364d0ee0fd57a009a433222f6b5e8f0ad52992868b2a69f471beea4e25918",
         intel: "f72d98606f6e7ab01fc3158c9515792e9a333a811665b57d22a509afa5386ff9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
