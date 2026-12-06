class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5848/magpie-cli-darwin-arm64"
      sha256 "5cc6b10f83857b5383158b8ce126eee94c312d8593161908e0a747813308bd6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5848/magpie-cli-darwin-amd64"
      sha256 "6f0bb6ca0e36fafaec33279c66db9bf8cead49c9202e7c8b26601c769ef7dac3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5848/magpie-cli-linux-arm64"
      sha256 "a6842b297bef62df9d9965cea3290da8865e1f2fcd25e4a245c301e804a34176"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5848/magpie-cli-linux-amd64"
      sha256 "56907dcc07e5e932b22d749695510cb511e934da43980a5e0ce328ed20db3a7b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
