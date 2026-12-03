cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5469"
  sha256 arm:   "5b5926fcc1c3b50fda114dc38496e3543efbdd02d91c4b74637b17fca9d3bff4",
         intel: "e924688bcb85b1d9782411881b3105b740ef4583d3e5d2a4f0589053fafe232c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
