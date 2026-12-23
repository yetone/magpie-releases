class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7130/magpie-cli-darwin-arm64"
      sha256 "a167fac9a9f6f469f5b16be11c311fa517401cf26917577628cf658998ceb4a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7130/magpie-cli-darwin-amd64"
      sha256 "f0695ee28b95bdd78205eab68e29ba7a93c0a25f289b16d75ba64627327a88f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7130/magpie-cli-linux-arm64"
      sha256 "e0ff9aec1cce4b8fdd421dfcde9c4438f5b61a63c82044b5f632dc69e87be609"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7130/magpie-cli-linux-amd64"
      sha256 "804403faa6853f7f87378127f1a405793162c6345b939a880fb1eeea20c4ede1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
