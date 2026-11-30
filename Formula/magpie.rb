class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5211/magpie-cli-darwin-arm64"
      sha256 "eafa01bf77f4799c34d07533d966c3fd412cedcf9d814cbd931a5f5f400952a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5211/magpie-cli-darwin-amd64"
      sha256 "b0529d3944149e50c6a40665f1c6c55421eb9ea260d5ca7c319d956bc57c2bb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5211/magpie-cli-linux-arm64"
      sha256 "8191b990d88128dc5cc2296b61c73ffe0b6f5b42ab731de3c860030d7ec9f6b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5211/magpie-cli-linux-amd64"
      sha256 "15188048d1e0fb05148a4726af58f9a10e8895b8b87e7f92d0332f4eab804f1d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
