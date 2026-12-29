cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8008"
  sha256 arm:   "9a91741851f7614a14ccce664f765ab3667d189496e7618cb2cbe76fc6ed290d",
         intel: "2513c97a874b6ee7a63adf2dadafa1114ce3a99b849e193efbb9f70000161519"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
