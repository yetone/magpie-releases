cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5458"
  sha256 arm:   "41d2c550b8c298c6a9e867065e4ccc146a062f51c1a371ee7d114f90fa75ba94",
         intel: "0d8fbb2ec4876d981df424cd0b6370313cad8441f7554f8cefb7f140984bdfb9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
