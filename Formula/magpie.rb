class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5992/magpie-cli-darwin-arm64"
      sha256 "f5312a7b9d7bb91da709c835da6522dce6c69db6268dc4c770a2d4c0d785945d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5992/magpie-cli-darwin-amd64"
      sha256 "68a0b203c69c5aaefa4ea4b9dd1c7036a5e1cfd5f8200424772f1a488d3944d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5992/magpie-cli-linux-arm64"
      sha256 "72391eda41731a00d1911fe8a23686b4469a5e26b3ac2f21ff94d0b4ab1c003a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5992/magpie-cli-linux-amd64"
      sha256 "4fe04d60ed71cdf9090f539fc0a4467a043338c2d6d0f8cac6baef22971b67a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
