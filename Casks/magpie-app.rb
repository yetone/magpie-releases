cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7872"
  sha256 arm:   "df782f947b05dd8790e9021a5266fbdc407dea4874d712c3a746d21fe65bffbf",
         intel: "411808cced3f6f1a5c23693a93344b985733f25f2df24d0b16eb8813cd716781"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
