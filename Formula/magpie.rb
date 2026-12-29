class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7951/magpie-cli-darwin-arm64"
      sha256 "dfd66c39cdf204a994cb5b455a5411f73b4ae77dba21a825533c14ddf1cf2d57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7951/magpie-cli-darwin-amd64"
      sha256 "07ce2b5b047634cdcc12d68ab23eca6c560bca5b0e35e2278b5cd9c0e9408971"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7951/magpie-cli-linux-arm64"
      sha256 "d384ae51e2dc458838207bd0274fa85dc80f5a303b17f647bf7d9c6b6820e24e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7951/magpie-cli-linux-amd64"
      sha256 "72804815bb1f7c025587a960c52997e7207150eef58053693b56a8f7cde0fa82"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
