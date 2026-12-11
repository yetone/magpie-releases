cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6159"
  sha256 arm:   "86ebd76089482d5d20cc05cfe00b84728f3859a935d0ad3cf919670c61f11d72",
         intel: "20f2c36ae12f3f994d87a9a9bf78d05cf8248ae4b6fad64349dde4bc7439b608"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
