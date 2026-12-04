cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5654"
  sha256 arm:   "0c762db53ac41177776ff35fde90620101c9e0107aba3e69211f4c44d3c446a8",
         intel: "1db1e7f5785cafb5a2b690d1607bcc734804aff7526ac639d869e17a2cac68dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
