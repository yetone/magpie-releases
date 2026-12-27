cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7805"
  sha256 arm:   "3c4f070cd0d526e91fb293124735108a59b3b3d0f051732daaa8ccc731ee4fab",
         intel: "8cdf5bddd4edba80aa4006e8a90b008eb788de4a953ab019a1e84e304a96386e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
