cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6171"
  sha256 arm:   "462a61939de382d3c80454398adeafe2e553b4fc970b564c8355f48d72253967",
         intel: "a99c7238bea247743dbf16d52c893f6e9747dda1c8c86ee0a749dfaa1bc8d765"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
