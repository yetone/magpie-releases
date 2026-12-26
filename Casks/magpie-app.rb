cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7720"
  sha256 arm:   "071b7ceda840bb6987939e6a253fa05f2d144d821176229a83f02d51be8c5b64",
         intel: "b1af5cec05b048f713b005c7ed695b1e99b9c28a7ebb219d5fb35e0c02254bfb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
