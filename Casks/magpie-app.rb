cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7043"
  sha256 arm:   "566bc2cac0eb2060ece32385949771702975bc8caf973aeb96b7561994595c35",
         intel: "f3e87eb9ee5144632d56913ee0980cef7980905d46268c2ec97becf7c1951ab5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
