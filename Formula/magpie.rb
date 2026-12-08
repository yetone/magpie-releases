class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5963/magpie-cli-darwin-arm64"
      sha256 "1c6a5d666472b3a058e8758849a853492e219f9f96bcadb8de2bab7bcd70734c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5963/magpie-cli-darwin-amd64"
      sha256 "ff70a8e2784abea9faa06bcb1ca3a65153660e0e39ea688cd86d006943a9d97f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5963/magpie-cli-linux-arm64"
      sha256 "f18697833f381550fb411469b23242a0870bb2ccd6d18a90a3405efdb28e3b82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5963/magpie-cli-linux-amd64"
      sha256 "dc5645d3abe5b9a67cf0710aebe5536cb552ef2f269fe0925adc0f96e1c7927b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
