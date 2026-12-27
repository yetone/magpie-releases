class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7852/magpie-cli-darwin-arm64"
      sha256 "aa6274c09d42b71853468eaf7f7078954fe3a1a61544362c1a4d16a78cbadfd2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7852/magpie-cli-darwin-amd64"
      sha256 "9ce2fd8aaeadacaed5f605d9aa8b14e8775bdce91fbda6b72662cd5adc73557f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7852/magpie-cli-linux-arm64"
      sha256 "4effe52b7ef6b4570cd72f822ac126b4cda7efc31947691f7c74bb59ab9971cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7852/magpie-cli-linux-amd64"
      sha256 "ab740404552a096d245d29bbaa7c299542916ca93c2cf119c8de0823fc904339"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
