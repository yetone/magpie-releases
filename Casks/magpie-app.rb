cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6007"
  sha256 arm:   "ea136090b75f7ffcec048457a22e7a192a043b5033c8bf474968472cbada3af1",
         intel: "9db869982d46111555c92520fd529614f1b1e2b45fa5d4c23f3c96c33778d11b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
