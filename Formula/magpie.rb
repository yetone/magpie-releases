class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7658/magpie-cli-darwin-arm64"
      sha256 "ed0723aa4aad9b0f37cc6c7a4060cd1958e455a0c682d4cabb0c1a65fa9e9e5e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7658/magpie-cli-darwin-amd64"
      sha256 "d61f09c71ce080bfc5fff81f5c56b515ba6aa0df9c3acb834e7427bea99aa446"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7658/magpie-cli-linux-arm64"
      sha256 "aa1c29f0066dad1f04ee8cb81e4910239528dae572d8b9a9407ad8a4e9cd55dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7658/magpie-cli-linux-amd64"
      sha256 "28768bcbb1dba919089758aec6410795ec21c2f39c830ef1ad956e874a09f28b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
