class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6711/magpie-cli-darwin-arm64"
      sha256 "ca5e1813c0a95812886b7fc8183597a04326e13ea86a11a9952bc6ecf1e7d492"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6711/magpie-cli-darwin-amd64"
      sha256 "469033cc062084fbaae89550042f7c385fbc6f3d792c156fdee2cab5e4f542c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6711/magpie-cli-linux-arm64"
      sha256 "fdc0c56bd641c4b82715db8a9b183bcd81629c6ce9267052d348fc5dec75cdcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6711/magpie-cli-linux-amd64"
      sha256 "b0c714df93b239699e2f15afb2a5299d3fd8e3358671be8f31ea131735e4209f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
