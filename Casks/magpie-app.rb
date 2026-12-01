cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5273"
  sha256 arm:   "0e5e494b38176da8657d30b78e5fbf94c788e09f78a5e76fe5f9408883b4ce07",
         intel: "02c373b20c96eab2a0cee5ae68f217f8c058b7abe58a9a5909dd657d57b93c84"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
