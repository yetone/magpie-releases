class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8175/magpie-cli-darwin-arm64"
      sha256 "2b858600c931f439ede5be499d8f4d3d5298ba9b4ff68615063f22df41fc9f23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8175/magpie-cli-darwin-amd64"
      sha256 "7afbf10b595a9379a1db37c678daaf5b7e2cf0bf85b7c020aa8423f1487486ed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8175/magpie-cli-linux-arm64"
      sha256 "1e42ea4f5b03a00c35e6c22c7a9ebe0d72ab598eca799a850009bea9afc0e884"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8175/magpie-cli-linux-amd64"
      sha256 "2cfcf5d14ae43d7eb23079c8b4bc29cf940abbaaf0f7b3ffd1bf5c514d828f43"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
