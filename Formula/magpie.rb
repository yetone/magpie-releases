class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6608/magpie-cli-darwin-arm64"
      sha256 "efaaf8c60d35c2b5343309945edd5efbde4dc8944528c7915cecbfa47f7beeb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6608/magpie-cli-darwin-amd64"
      sha256 "57f379dd00558935e533d1b3463c509abab624c9618fd893eacee669ed516df3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6608/magpie-cli-linux-arm64"
      sha256 "7f894a85823e823c5f2dd7164965832bd3217a144a66a0300e82cd56479680cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6608/magpie-cli-linux-amd64"
      sha256 "d7e9ed7f63c4de7441480355df3a54738b98cf62dfd1b64a99de27f324a0f582"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
