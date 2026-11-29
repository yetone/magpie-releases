class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5075/magpie-cli-darwin-arm64"
      sha256 "96fb1a00629d5f4fe783047ae59ccfc2a4166a3ef1b77ef16608e8f5b0186b94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5075/magpie-cli-darwin-amd64"
      sha256 "b79059b47635cdddc9cd09505caa5c0a01682a49f84db70f75ac11c056342f96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5075/magpie-cli-linux-arm64"
      sha256 "5c4e5133c23531eb8146eec262c281cb344b34218196b176f83886bc58bebde3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5075/magpie-cli-linux-amd64"
      sha256 "bf99a932912b61be451e2feb48b833da63896e2e4d7cd1e9afe228418d1334f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
