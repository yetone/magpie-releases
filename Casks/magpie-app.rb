cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7192"
  sha256 arm:   "c1ade110e5856e3fe1fe83297ead86516953a2c8e2643defcc968f315dc07cd5",
         intel: "603715a17932ddc839813c7828d2c251c98178f6f47291d17d3061638d455843"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
