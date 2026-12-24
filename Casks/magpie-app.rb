cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7469"
  sha256 arm:   "ee1076f353af59a97b8f43b5e42cbabf7386e5cd41b39456086a0dd499c6f050",
         intel: "e6a623f5ff742bc78dd00abe58790a5e71461b281089908530d50aa7dc48b1ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
