cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7705"
  sha256 arm:   "7b6f4e2f2d46b23d9b47948c9a904bacc41cb711e51be7c85de2d5d3f0492dae",
         intel: "d762bbd67b709ca57125907c1e51171e20b116fafeb0030c2b1cb2de3ef0d018"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
