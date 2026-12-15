class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6551/magpie-cli-darwin-arm64"
      sha256 "440382984ae2b0cf7e72ceb86ddb410419ae31a3caaf435ca38f17a2b3ad840f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6551/magpie-cli-darwin-amd64"
      sha256 "80a33ecf17676e8f513a46d699b419404bf31c4f0d4df9406595655c17353c8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6551/magpie-cli-linux-arm64"
      sha256 "b543e09a27af2bd62677a703905970ff3a9e909de967d40bcdedea046a7c87a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6551/magpie-cli-linux-amd64"
      sha256 "24de116911f550b198d77425d982cd09cc050f67ac9d28ca21f1d47891c4b11d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
