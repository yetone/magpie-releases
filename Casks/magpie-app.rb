cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6135"
  sha256 arm:   "1cdad4ebca1427cebdf5b9923ea76225c78ac036a6ca8f97c93aa41feecf3352",
         intel: "bc204e603936b4b21fd34ddf3a1b1b17a08efb16a6820f348e10298a659907f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
