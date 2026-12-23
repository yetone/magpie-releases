cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7183"
  sha256 arm:   "2b4453e3bb3032404d22896d7af0dbdafae7ebe2797ce9246787fa39b8235d23",
         intel: "3e8cbba3652099ceb944d083d1e4fbe9154b33069e0e188af06b385c3e2cd7f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
