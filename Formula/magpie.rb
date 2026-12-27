class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7883/magpie-cli-darwin-arm64"
      sha256 "40fb4a26c144620fc239111930adb2a49a08bb3798dc92e6ec91d1c9aebc851d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7883/magpie-cli-darwin-amd64"
      sha256 "7d7956b902c9e134f82bdd0eee76cbca41476dedab58feb63bfb6115ff81636d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7883/magpie-cli-linux-arm64"
      sha256 "2eec92d708896626268a7eff7648fe61874129d971fb4802759000f1e8ac5f32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7883/magpie-cli-linux-amd64"
      sha256 "debe9166be354f3f24acdd19caa93e3c8cd42c46cce36d7c2bb5b57ad9f75000"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
