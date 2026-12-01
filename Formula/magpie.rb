class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5301/magpie-cli-darwin-arm64"
      sha256 "36065d6eb69569e44e4190a578d2517b4ebfb1b046657c68875caee125debf3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5301/magpie-cli-darwin-amd64"
      sha256 "e2de3cd70a0fb326e2811e97f920cfdda9cb92bd3d0df8351bd6e50d57f8e36a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5301/magpie-cli-linux-arm64"
      sha256 "3746f65f21b5bc98fd7fe442ee6689aedb40ec9f22868b32b55d767c839894a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5301/magpie-cli-linux-amd64"
      sha256 "4ed3e085296efd6da3e16fb026f3af736b410d5e8e0c2e8caff7b7de5509de18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
