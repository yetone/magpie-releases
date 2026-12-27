cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7862"
  sha256 arm:   "b44d951eb86752b0170303ddf735e1176d3d9bb5b936e2be4223d8c0e67c1f74",
         intel: "725ebe3bf89564e5221f6b29458b9178b4940659d5a01077900dae058275b1e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
