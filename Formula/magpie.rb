class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7509/magpie-cli-darwin-arm64"
      sha256 "687860df1452fa5c284810e5f854717210be4547549730822bc11ae65e19af29"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7509/magpie-cli-darwin-amd64"
      sha256 "8af6f9c0bde6cb813f2c1f51289cfbd7bc9b6b07f63e686ab95c4d10ea21a950"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7509/magpie-cli-linux-arm64"
      sha256 "449f65aaa45bf8b570f957ea9f205948dd7d7a44283fa8c27dcaa196fb070b5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7509/magpie-cli-linux-amd64"
      sha256 "58592d49b87ffe1b67274c3efcfd3905d9152cd42476606ae148f4bca0c357d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
