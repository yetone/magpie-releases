class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6950/magpie-cli-darwin-arm64"
      sha256 "18e210d94014ee76c1642cff93a3ffe997d3b1b5e326c0c24765eccbc2302ebf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6950/magpie-cli-darwin-amd64"
      sha256 "b5d984750a441bce1516d15568ecf1196684612402a203e17b851840c5f9a972"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6950/magpie-cli-linux-arm64"
      sha256 "acd75b643353ce7ab75455a8e3a5a4dd4da108ad1d3234f8cdd641883343c9b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6950/magpie-cli-linux-amd64"
      sha256 "52f66a2ef7e2f398fd5c6d66ef4a4f4a21a19f7402dedb27e21c9df8f22c1015"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
