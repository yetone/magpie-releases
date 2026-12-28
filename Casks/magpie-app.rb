cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7937"
  sha256 arm:   "25e67b2068c57b8f27322e19299926026ff095d3901f2affa60876e1cde61d4f",
         intel: "f377da43ffacc8b3c6af40481fad22a3121c68a2c8af1fad96a0ac77f5c0bf4e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
