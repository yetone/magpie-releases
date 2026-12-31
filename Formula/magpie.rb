class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8140/magpie-cli-darwin-arm64"
      sha256 "969c3908b403b8f1e0c8e0d150b6b1a5a0875162097c19b73808b2307c58bd27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8140/magpie-cli-darwin-amd64"
      sha256 "2b84433bf44489d0a9c0301754aaf4fe06be715ea07536e3e98078881ed78c20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8140/magpie-cli-linux-arm64"
      sha256 "8c143b41476da2780671d60d234edb7fac5d7ae02159c9ba72fc49c919f79f1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8140/magpie-cli-linux-amd64"
      sha256 "f02c63b1f03620241b245c671d54b08f599d0a445f07d3c8dd660597589e2f0a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
