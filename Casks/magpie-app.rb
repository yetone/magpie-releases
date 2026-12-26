cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7753"
  sha256 arm:   "11ae913ef6f437b0dce460c61bc602fce144e23ee9ca56d750379ede3d86b056",
         intel: "2a1474d77e62e45c9b77ee96db899e94fbd296019f5d8473413bfebaaa4f5abf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
