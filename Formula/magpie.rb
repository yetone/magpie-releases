class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7420/magpie-cli-darwin-arm64"
      sha256 "e1a055789c77ab384724a6aeebb17515193204ad0ab5c7be00636270f8491a62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7420/magpie-cli-darwin-amd64"
      sha256 "d284a18c42a82b3fff54aa083aa8aac8896c1863f305669a3d1be25822a4a2ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7420/magpie-cli-linux-arm64"
      sha256 "90ed16310cb1735e06d40b67c2c7fba533a353ff1eb1cfc0373c3ea2bfc59e62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7420/magpie-cli-linux-amd64"
      sha256 "5b4f614ea54260fb887aa81e0c5faa3e551302f996fc62843fc4fd86ae550f75"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
