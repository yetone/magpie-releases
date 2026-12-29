class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7989/magpie-cli-darwin-arm64"
      sha256 "55057faf9dab92d910ce53d64393944b88121ae048f878444e8a728aab854f8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7989/magpie-cli-darwin-amd64"
      sha256 "cedfb9a21636b95c3b26429d3b7ce3f586d18b36650ffb1fc69dfacfba183a34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7989/magpie-cli-linux-arm64"
      sha256 "d49b2038979f6b4f30b15df85bb06b756d5a0be4e95548583b862978498991d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7989/magpie-cli-linux-amd64"
      sha256 "46c8c86a473a0c4f659e5b593f28ed9451f7f2ebe474f0908c809c41dfc36f19"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
