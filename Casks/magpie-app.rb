cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7556"
  sha256 arm:   "1fe1d5dfeefdb9467dd8ba7ef6fad65c395d9e1ff28c6ca260d53206dbd07ffe",
         intel: "17da0ae42f111217cc66f25e3bee8847520bbeece81aefecc9d558998fb3f663"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
