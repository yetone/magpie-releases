class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5460/magpie-cli-darwin-arm64"
      sha256 "77c38172ca665e1a1f3150af3544bf9880af029dff266ea8bd4a98ac951b15c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5460/magpie-cli-darwin-amd64"
      sha256 "34c8bc97d49daff62da94f1d56c20cadb790a7e7a0fe98c8204134f9c6696155"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5460/magpie-cli-linux-arm64"
      sha256 "a0f21f0b6148391dfc9c0fe8936e36a374fe0ca1fb61cab56f19487b48d6804a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5460/magpie-cli-linux-amd64"
      sha256 "51517f5c101ad8ad1f31c262e7c019277c954783329fa2d23dab54f8e061abfe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
