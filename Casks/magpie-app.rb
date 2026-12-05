cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5696"
  sha256 arm:   "12e7592a217240f205514b3f009fbd27a342b1d6245a88ed2ac2d15cc8af6b1d",
         intel: "da83c23687a28b8d0bdcdf42e9e0fa83a34ee0be6b7a84b4b0ec7c5dbfdfde5c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
