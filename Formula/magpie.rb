class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6674/magpie-cli-darwin-arm64"
      sha256 "73bde042eccc6e87a1165f0352c873934b3e3170dc6c2a1326e3e35263b93d6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6674/magpie-cli-darwin-amd64"
      sha256 "916f8fc8d1c6d1c69c4ed16de999e8365e1cbbef97f7a8447e60f054165ddc2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6674/magpie-cli-linux-arm64"
      sha256 "f664d13d959ea1ae8dc00d8b9403825a814ebdf14d2d5c89be4c7943735098ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6674/magpie-cli-linux-amd64"
      sha256 "14be0bff08539e817775536f42895fb78b3948763362a1ea09173e7479907239"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
