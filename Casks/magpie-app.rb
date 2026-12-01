cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5282"
  sha256 arm:   "937085c9852bb7665444c228b3beb37761260072d17fd1ec7428e8101085c4c5",
         intel: "3037b4899a7fb67d7c4f85a5571a42cb8be48da9a842829979dedcecd8e8ec95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
