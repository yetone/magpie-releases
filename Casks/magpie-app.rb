cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7487"
  sha256 arm:   "b0a0bef9c44d778eb5fb7df35c0215a6480261c8d339f3a235c3281387c8ec58",
         intel: "008614a78bf53330fe55bbf45fccf7f17c7306401e97db061118b11d604cf06d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
