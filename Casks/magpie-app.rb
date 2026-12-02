cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5446"
  sha256 arm:   "dda5677c33fdacf47e2537b93996dc3b864e858ac2407e516dd6897c79335fd3",
         intel: "2674e2860e31bafcd57d6ae8b84e3229ef676fcbe23a09fadcc44806aa500551"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
