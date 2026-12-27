cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7859"
  sha256 arm:   "f4d81a5825c737fd0a596151bbfffd5f4798aaefcb50300756fac0023775c2f8",
         intel: "a59d4b50c7e45152a86ab96ecee7a495ae385a226c9a2b9824fdd5371b3dea26"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
