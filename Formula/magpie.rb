class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5498/magpie-cli-darwin-arm64"
      sha256 "d35e17f7570624a820beee26504d69736c23dd48a3cb8d5ef33cbde4397abfea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5498/magpie-cli-darwin-amd64"
      sha256 "29953973409800a5d7501f951b4745293eae854e37c8c6de9967d6d9e70c91d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5498/magpie-cli-linux-arm64"
      sha256 "a789cbbdd533a11cf313fa0690084edd0abe49f0aaf6103429df95f57b5056ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5498/magpie-cli-linux-amd64"
      sha256 "1d4a66c460470d8520978c1be7d76bc938a76df4c878fe64d67b539d551246ca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
