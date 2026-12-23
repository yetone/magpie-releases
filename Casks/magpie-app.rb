cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7155"
  sha256 arm:   "7d91a8d56e3bd2452a3b2d498e56b671155f90d9e06cf694ca007f0fd740b9fd",
         intel: "2bc7b29a7ae198b8b3b7da57a50eccc38d94ea02a40a95e98fbd273031ce6954"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
