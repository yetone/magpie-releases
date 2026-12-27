class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7837/magpie-cli-darwin-arm64"
      sha256 "a6fc47e81d07c15da47fd0ef170bad3e0c1c1d1909e28c9e734350a248ba6b0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7837/magpie-cli-darwin-amd64"
      sha256 "22b71cb00a569dcf5da5e96c27afb16b6d166c42fe7d7b57fae92ea5665dd3a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7837/magpie-cli-linux-arm64"
      sha256 "2b617bff00013fd224860cdfedb7a9ee40e0062c274874a85d22fbac18edae22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7837/magpie-cli-linux-amd64"
      sha256 "b15d865941e4948c1917dff523f13d5092ab10e94ad4c5e8be7f353dd5a0282e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
