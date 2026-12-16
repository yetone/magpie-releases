cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6615"
  sha256 arm:   "1105b7a6f8f6fe67d8c66d226b4e17997203b3086ebcbd69882b624271aa10ab",
         intel: "649b94faa81cb58658024437fdc7b00def34cd5fed8d0edf18eecd58405b3996"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
