class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5776/magpie-cli-darwin-arm64"
      sha256 "0b2549eb51a672aa5346a1d0e98ea5ed778dbcb84bf40dfb4883460d0599071e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5776/magpie-cli-darwin-amd64"
      sha256 "5b62f6e8e682f03955500d210d64f78592ff5b88b568da70c0a82cc9aef79bd1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5776/magpie-cli-linux-arm64"
      sha256 "7daa24214fe65898719f3baecbb1c7f87551b887db1e647c04760812548c5450"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5776/magpie-cli-linux-amd64"
      sha256 "8495783f7a1457acbb10cf7f7e708dc4495fc1ad67a970bcd776ffdb549eb77f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
