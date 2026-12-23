cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7229"
  sha256 arm:   "161e35cca8b8f34611aa92944e1451bb5978772e0099cb5442e53fac898901ee",
         intel: "e42e37aed1dc8db30067c31234471366e857c22941fc27179049b4c7e6fdafeb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
