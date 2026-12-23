class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7172/magpie-cli-darwin-arm64"
      sha256 "6fadd080950f3afeac4fa2525453c7455529786a762cf109b2bbda6ec464bca2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7172/magpie-cli-darwin-amd64"
      sha256 "397fb245558417c41207082f107c7e09780e4b8ea07ef7d692f44c8f60f69b3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7172/magpie-cli-linux-arm64"
      sha256 "e92431e5208745bcf932f13df2ea98ebe3779ca135b95f928a4399290ef9cdbb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7172/magpie-cli-linux-amd64"
      sha256 "2f74b56fd22adcdfc85974664108082f136f5863e8e1d0c290409c1abf208742"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
