class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7230/magpie-cli-darwin-arm64"
      sha256 "ac09e836284c5c37560c749a609c1c6d7f001640a7bada0d50b4588bd302938a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7230/magpie-cli-darwin-amd64"
      sha256 "742d6bbe25218328a1941ddcd1f26ac8a2f4740ffbbbbbd4a0a0914d23b9b09f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7230/magpie-cli-linux-arm64"
      sha256 "2640f02bb4d0799209aae2339b5e574a956213e4eb433220578ad2d0a6005ac9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7230/magpie-cli-linux-amd64"
      sha256 "4b6359d5b9486d725db11bda3bd167296a40d90270efc3f02bb261f22385951e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
