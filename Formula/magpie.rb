class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8022/magpie-cli-darwin-arm64"
      sha256 "060b6cfba14d94141c854a5a4b2f76ffc313297624adda7ca44f77b04b634048"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8022/magpie-cli-darwin-amd64"
      sha256 "021c094bb6b83c835e1624fc0c1a8654eb46151cbd1e807bcfc047762bb4014b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8022/magpie-cli-linux-arm64"
      sha256 "e74f5970afa0d41654ad4ce90e9b1b730e257336dc59e8d6cb22cf4930d27aee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8022/magpie-cli-linux-amd64"
      sha256 "f52b0caa724c97bbf675a063dd8bb34cf2fb28abd7bbbc197006f5eefa48b3d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
