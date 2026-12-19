cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6730"
  sha256 arm:   "cd0623f36da7f32966d2fbd0285de3d76e9b9db8793a4a76f676ab16ad1775cf",
         intel: "3e54b19a93bbc633a1e9816d0904357e464e8bfa768e8774873f7ec48a30a51a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
