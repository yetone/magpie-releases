class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5672/magpie-cli-darwin-arm64"
      sha256 "42e02920f5361f99bc7403a094b86e3e4790ae33f316d5ae29ff1f2cfb7ca263"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5672/magpie-cli-darwin-amd64"
      sha256 "563a4e18233ceea91b32ef788e4b89ab34fd01cdef1be17cfd632675d3fdb384"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5672/magpie-cli-linux-arm64"
      sha256 "64a7df8caa1725ec2e5032be73fe510c46aa67fc8b0cfd75ddb3a58714f56aa3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5672/magpie-cli-linux-amd64"
      sha256 "04b92da2430bff76e24c51a42b39818924129a8bd79d4e8edaa92f808390afbf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
