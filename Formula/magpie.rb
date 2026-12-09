class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6038/magpie-cli-darwin-arm64"
      sha256 "6eb970bd605c151de4599694274328662561628491fca47ef2dbc0fec661c2ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6038/magpie-cli-darwin-amd64"
      sha256 "5f22c547fda9e07748eb3e559cbc8b8cfa671ed38cc9796172379f95743859f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6038/magpie-cli-linux-arm64"
      sha256 "76265c39093ada4b2ae16a78b9f67a0b246d3d5228cc4b2737e435f962dc8c1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6038/magpie-cli-linux-amd64"
      sha256 "423dc0e7fedd47108cfeb8f4d5e547a2391477db21c807eb0c6fc66a464dba44"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
