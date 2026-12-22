class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7088/magpie-cli-darwin-arm64"
      sha256 "5a794f95c2826171cf395f1bfa6dde95629de75fc2f9ea8e5822207cbda65871"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7088/magpie-cli-darwin-amd64"
      sha256 "dc94f811dcb988b5854074b99c7eb4a1b710b3b7b7074856710d3117df6def53"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7088/magpie-cli-linux-arm64"
      sha256 "711d62890a87ea5cfd8773e1310381569dd20d208327bddca1f8b78e76008d15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7088/magpie-cli-linux-amd64"
      sha256 "32171c95c57027a86ab5b4b06b25fec0cf5e322ebf6391b9cb91f7cbeb244098"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
