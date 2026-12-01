class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5324/magpie-cli-darwin-arm64"
      sha256 "4171c4e54cfa466920f8bbe787a60c29182207f0bd15946b15de61c90b962aa1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5324/magpie-cli-darwin-amd64"
      sha256 "c4954d982c44eb3952eabbc6754545b43863860a878073c3ca6193efae6ca40f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5324/magpie-cli-linux-arm64"
      sha256 "92ee558a69f9ada9b2bda885c025a06af7551d9d8eb5924d1f84428f5588be6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5324/magpie-cli-linux-amd64"
      sha256 "107ce910169836c297fd6fe195ecefa94edeaf6752ce374973a661a1cf56e302"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
