class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8073/magpie-cli-darwin-arm64"
      sha256 "c0645d86c0c40d5d075164c2989457ed6cbce7458fad17bafe2fffb7029f9bb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8073/magpie-cli-darwin-amd64"
      sha256 "5c93c48e8e7e6b4ac06d71034d8591d652548080f79672353807789c689d592c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8073/magpie-cli-linux-arm64"
      sha256 "e04603a327e6d2870a217dafa0dd0c27e32cce832f6a704ce32f183679bc8c05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8073/magpie-cli-linux-amd64"
      sha256 "98826355cc099463a4e443499c36fda794bfac28128da942b8be7d173180c42c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
