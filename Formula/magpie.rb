class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7757/magpie-cli-darwin-arm64"
      sha256 "5e5727ea161980b22fa761615d7b4f2459707b0cc53dd6ac62411b925531bac0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7757/magpie-cli-darwin-amd64"
      sha256 "708c016ad34a56a17cdb274aa6e3dfbad469f4e5c9995b2b109b48f8c5c19d30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7757/magpie-cli-linux-arm64"
      sha256 "6ce9fa6878660e92eb54b8dceabbb65013990582aa565ac4a5aae39d07b2db83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7757/magpie-cli-linux-amd64"
      sha256 "edae388aa1e651f38e1449df74f90fe8438bc2809c8b13abe148dd33fd9b5ae7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
