class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8280/magpie-cli-darwin-arm64"
      sha256 "25b9ddc3a9ea87c30e85ce7f8ec331c654727bc453398a34597fae552e5070a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8280/magpie-cli-darwin-amd64"
      sha256 "f1f74c70192e3e09269e69a17ed1c1f83cbfb88fc42523bb87c326e5d5c8bcdc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8280/magpie-cli-linux-arm64"
      sha256 "5b0afd1c1f814ad3135286dd75e30a9644546fce89f919d384777bcaf168ba49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8280/magpie-cli-linux-amd64"
      sha256 "55f38d1787244abac53d74c3260b58d282ff1d4e2a139147cfeef450b0901465"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
