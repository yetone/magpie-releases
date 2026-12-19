class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6832/magpie-cli-darwin-arm64"
      sha256 "25f13fe172b89f1c87eb1edf2cba8ec07fb24620c66b5cc857b6a954b675a47a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6832/magpie-cli-darwin-amd64"
      sha256 "164c87762868cd97eb4afaac1249640b19a41ece81dcf207055d8740ee69d02c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6832/magpie-cli-linux-arm64"
      sha256 "7e458bb78d16370e5a5bac663e82a571a5fd7f351dbf8b884e98642c2efe5c24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6832/magpie-cli-linux-amd64"
      sha256 "cb531eae215fe84f16e8d96464acc97dfcc0657f00c7b536f33209e314821e0a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
