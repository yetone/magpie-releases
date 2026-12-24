class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7422/magpie-cli-darwin-arm64"
      sha256 "8474ab2673d129794c61c6c3b286424d3c9352f8107dcc6d6e797fa8810c17e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7422/magpie-cli-darwin-amd64"
      sha256 "c79e71fd7d6b4a79131c506c05c09efbedc3669add99a124f0867efa29902bb4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7422/magpie-cli-linux-arm64"
      sha256 "8ac761e2430bebc38a3ba876511acc6b08c52f93832331dad792cb44559b39b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7422/magpie-cli-linux-amd64"
      sha256 "6bdb4d4747519da5d19fa12ac0c16fbb4c236029adbc86cd731c3634c78eb16c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
