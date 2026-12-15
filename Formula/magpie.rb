class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6525/magpie-cli-darwin-arm64"
      sha256 "fb376484e8f0805f0016ba3f8457bee88cccfc63dca6f429b1d21a7930600589"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6525/magpie-cli-darwin-amd64"
      sha256 "c9f0673babf0db4e16052e328e190c99586ff541ad827003a98a8554750a99e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6525/magpie-cli-linux-arm64"
      sha256 "199c27800be3a849028ba9877215bdf092c0d5ebfc5cdaf487c0cd7fa5ec9fdc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6525/magpie-cli-linux-amd64"
      sha256 "afc22e39bd0dd0a17f5e86e3cdbccac6e898053e167db7ff0d728e98a8bda6d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
