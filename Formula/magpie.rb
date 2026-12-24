class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7334/magpie-cli-darwin-arm64"
      sha256 "6a82cca3f5b24a4d09bad9a1c7648267900de4caca5073a9097d342c75b03616"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7334/magpie-cli-darwin-amd64"
      sha256 "c5e7350a8eb19a9a0a6bbb9afed7b93ee181ec6302cc2d9a15b90555ffd7132b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7334/magpie-cli-linux-arm64"
      sha256 "39cc6ebe72e5b68aba72fe6d10d1084f741a2e0821c6859b0a8982f485af228c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7334/magpie-cli-linux-amd64"
      sha256 "55cdf85c64a571fe0fb176ffa6e2d1eec99cf7e632ebd7afebc4021697546b22"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
