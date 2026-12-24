cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7341"
  sha256 arm:   "4bfa506c1f29183e497fcfdce8bc790c8488a6c049200f7a0f1b0ccc086b4637",
         intel: "a977f2ef74bc3205f63db86c54e3d222f61c2c627544a30734c202df8e655ac4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
