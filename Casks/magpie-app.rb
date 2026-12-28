cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7920"
  sha256 arm:   "4e7a51338dcb1fae99335a67c21cca39608c8dd4a688d2bd2272c50b2926418d",
         intel: "f8578772ef14a02ceef63aec957809211e9f17ff7c2cda7f1c4732b4182009d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
