cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6249"
  sha256 arm:   "6d8f55014888df0899a69c4f9ac3e789197db9a54238c1169122f908375613bf",
         intel: "62a52b4c92971e85ceda2477e8e058aba86923638db3757823261668517676f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
