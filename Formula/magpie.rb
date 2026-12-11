class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6242/magpie-cli-darwin-arm64"
      sha256 "7e55cb498c79a1938a1739cbcbcd5f15aecf70fb655f1f435e96b34985fca67b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6242/magpie-cli-darwin-amd64"
      sha256 "425a7b03c923868572a2c7318bd9a5f075b3382085569f0bcc6a4a561b358e98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6242/magpie-cli-linux-arm64"
      sha256 "cb3380fbe7b70a8769e6deb18ad54e6c2d34b28882bfd3a8f3fee4f634e056cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6242/magpie-cli-linux-amd64"
      sha256 "d76d06c01599399f4ab72adb0ff2707a5a758089881fe319bb974139c374adc4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
