cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7216"
  sha256 arm:   "d5098a197d1e5e2bcb42208dfdec137672be91729bfea308954d16b533a53a5a",
         intel: "d1657683825538ba1114216c868bc415e87fb951eba6fab9c8123a0302e2d9a3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
