class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5294/magpie-cli-darwin-arm64"
      sha256 "56819906ef77c1dd191cba1e6162861e13fb7f20f47e11f3903460f45511895a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5294/magpie-cli-darwin-amd64"
      sha256 "7961551a1632ff75894d02fb35d9cd07acf446ebf4c9969fdc21803560570ea1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5294/magpie-cli-linux-arm64"
      sha256 "480c14aa9b07082dbb085f85472534c07490d7975e6951eacf64e077ae8fd406"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5294/magpie-cli-linux-amd64"
      sha256 "503fea114eee5380df72fb40d5dc0fb86cc884349eb3d59209185d06eeb6fade"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
