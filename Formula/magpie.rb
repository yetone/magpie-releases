class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5362/magpie-cli-darwin-arm64"
      sha256 "da3686dfc35ce5139efb0962762653c1a532fd9c2a20e21be195b25fa8c1b3f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5362/magpie-cli-darwin-amd64"
      sha256 "85251b6b455ee0728f005823f6cfa3013147b44eafe17af061ca197bc32dc5e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5362/magpie-cli-linux-arm64"
      sha256 "5f3d27b706c6036dd0ccb56bff4c4933cc2f244b8b8b9dde7d00a61a9607d93b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5362/magpie-cli-linux-amd64"
      sha256 "17698f2ba92680263503ebec99f71d0f526c324133732950921c023b68aec373"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
