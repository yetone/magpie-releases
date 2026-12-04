class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5578/magpie-cli-darwin-arm64"
      sha256 "470d6f985002a193a83235b7448e839050f3f2c1d85ecd17f132b2f5b21bd9f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5578/magpie-cli-darwin-amd64"
      sha256 "06acf4cd8bed5f89317fc025bf73d3f56aaca0a2949f2e5175acd7f37b6de025"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5578/magpie-cli-linux-arm64"
      sha256 "857b74a468aec711a1328f1be857ba65b0f1e25b76b5a0e993d3ba17394605e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5578/magpie-cli-linux-amd64"
      sha256 "d77755b54de0b4f1b3a1d4c0f44ce56f112a7edde7ca25541e83d6b7e2536adf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
