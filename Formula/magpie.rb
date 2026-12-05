class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5703/magpie-cli-darwin-arm64"
      sha256 "74f136d333d1c4b2f311cbe462ec566bd5a908a4534288038493872aaa5bb396"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5703/magpie-cli-darwin-amd64"
      sha256 "64468ba6891473e430fb7e51f2e50035f437da7b748c9a6014352aa43f127ac8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5703/magpie-cli-linux-arm64"
      sha256 "2ac82c3f106335067ed97886e51c2d65364cd75f6630963a7a28a0eda8707ea8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5703/magpie-cli-linux-amd64"
      sha256 "893c7019816aa0ba5439e9f72cfeaf886c7141b479aaec852ada23cc8b9ac4cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
