cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5250"
  sha256 arm:   "b41d1ae22cf027bc54ffa737096b679295b2749e798a74e649bbfafebb51d5ab",
         intel: "972059162589bfc42594f0737383051f238641c8886f19f43c51709a922030ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
