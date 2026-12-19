class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6728/magpie-cli-darwin-arm64"
      sha256 "622f4513de7cbce982a6d3f8a04aed1e898e648b1598ed9910a4321091f7005d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6728/magpie-cli-darwin-amd64"
      sha256 "d0552d386d39f29486939845aa7672050082e7277919397c75dcecf0e07c4e04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6728/magpie-cli-linux-arm64"
      sha256 "2ed4d26531edcf0db032919aee7d3fd24551bfd4e09e1ab4c282c3729cb5b5f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6728/magpie-cli-linux-amd64"
      sha256 "618fd8555aac6100dde2fc3570f0fcec9ffdb4ebe4ecc187508eb85d867cda22"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
