cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7108"
  sha256 arm:   "78acc9939f74cee36a47615848f830fa2f041c43d726a3480d0514032c50a8e0",
         intel: "f17e8db50c2a42e8cb1004d0c208a471faccb7f20e42595a9fc98d3e14da24e1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
