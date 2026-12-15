cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6544"
  sha256 arm:   "1c38f9cabcc7e9ac450d0a9a0930db6800b88ffc2497d6f63c92860d20aa9f19",
         intel: "268c15390e91b35950174479ad0b9db58c461c410bfb522fc3acdabb20866e5c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
