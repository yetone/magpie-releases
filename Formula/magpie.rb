class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7008/magpie-cli-darwin-arm64"
      sha256 "e679704d20147ec0a1f3a1675318dde2a43df8b95a15a7dd8a363ebfdc78eb69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7008/magpie-cli-darwin-amd64"
      sha256 "8a762cfdacc6dbbfa64c13c42ca8c9c6b6696dd58dffebc4899af3e3a1a6b4a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7008/magpie-cli-linux-arm64"
      sha256 "92fb8fe46ecadfb1e4cc829fb89c1b7642e53c80950521f0a732f5b19c3cdcf1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7008/magpie-cli-linux-amd64"
      sha256 "1b165ec5aedf833fb4ea704aa8fe95f6027e39b89c22877467414e9397eddae3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
