class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5144/magpie-cli-darwin-arm64"
      sha256 "0c015069b01a17aa39bc907634bf1e05e1efe9847d80a4f04ecff113dbebccd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5144/magpie-cli-darwin-amd64"
      sha256 "1fba4a01f83879bfa3d1e1d643f3cdc0a9ffab6b7a2bff3d84783d6413d85300"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5144/magpie-cli-linux-arm64"
      sha256 "aae8c05651bd65b515061c8035dda47146fa8e6a6245d77583f4462dba89467c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5144/magpie-cli-linux-amd64"
      sha256 "bb3ddb813d373fc25fad45d83a35d39953f9cae72232d79c41764e25629d441d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
