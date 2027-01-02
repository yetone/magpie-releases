cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8285"
  sha256 arm:   "2f846fc4162f42e08906f27976b9c7c7700aea0755950b57d9153c42419fdf07",
         intel: "89bd66a5f93ab05e679b0b8598ce570eb838821ebf9e2e30538f67e52db6306a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
