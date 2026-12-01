class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5287/magpie-cli-darwin-arm64"
      sha256 "3f250bee216461127fb065af6bf82de468b5e4dac092338caeb622748e5a2ebb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5287/magpie-cli-darwin-amd64"
      sha256 "b31ab5a6b0532d8f4ea457ec10a651b2f9b3d86295b23a1e739080ee2dd8cc82"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5287/magpie-cli-linux-arm64"
      sha256 "51f443d436ed02e6ac98a006a9b6e617d09282d047a4eeaa56e215cd2d0108d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5287/magpie-cli-linux-amd64"
      sha256 "7a530c586578f7aed2a73aa4082af80384ebb552f670b4e3c891ace70395153d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
