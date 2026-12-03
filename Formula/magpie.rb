class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5518/magpie-cli-darwin-arm64"
      sha256 "570ff4f6867aa292fcd3ed07abe9577c21647c7c091f1c26859fa14660ada0c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5518/magpie-cli-darwin-amd64"
      sha256 "f22fd5b3248d0b3bbed7d04206f0f99ec5f5fa70edd8a44341141739af89413b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5518/magpie-cli-linux-arm64"
      sha256 "4eb6242ba9e132c0334643a4722ab360a3c1e05e1687e08237e7ea8f1b8facf9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5518/magpie-cli-linux-amd64"
      sha256 "97c5f05b3b421ef739e3990cc9eeb720730d8e9a4e0f8fdd295968948126c476"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
