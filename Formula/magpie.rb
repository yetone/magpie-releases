class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7100/magpie-cli-darwin-arm64"
      sha256 "37755ff23a5e0fd6e4e6609faba426db86bd96c2ea06ae1173f45348df990876"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7100/magpie-cli-darwin-amd64"
      sha256 "c29760749e02c03d421638b1dd03860fee5261a21f1f42378ecd226c5240a16a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7100/magpie-cli-linux-arm64"
      sha256 "fa51a14bd1d8b387bb0c2dcc093c2d880e7987af222e2b11fe93cf859da85601"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7100/magpie-cli-linux-amd64"
      sha256 "1000dc7e16bbb8af6ca92c40b38b9c6d4f507e566e7060f1e43b9ebdad9f2c5c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
