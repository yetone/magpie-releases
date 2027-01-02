class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8268/magpie-cli-darwin-arm64"
      sha256 "3abd96afd0c23f3deafb351bb13f4becb20f6133f2baf467e587705bf09f63bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8268/magpie-cli-darwin-amd64"
      sha256 "c3798f32dc9b898781dfdb5ebf19cda3a969d30d7c8ac6c36081f3cc7fd57a1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8268/magpie-cli-linux-arm64"
      sha256 "002ca827f193023e07e3529e1c829bd4e9dccfbbf4e8e9b7ef842b9581a9d4a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8268/magpie-cli-linux-amd64"
      sha256 "063f6bd50f9805e927ae81dc7b534e72b4cbfd67afab15bcaf895e01d7cdaf36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
