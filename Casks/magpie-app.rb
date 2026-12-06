cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5821"
  sha256 arm:   "ef640ec8458cf4e63875381cf4c9f8268c8c7b7446f088238122fdde95101a36",
         intel: "922ff27eceaf73e90eacbb40ff57f6b630ae411d91d6420234bce46c18d0638c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
