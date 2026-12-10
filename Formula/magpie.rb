class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6118/magpie-cli-darwin-arm64"
      sha256 "48216422fbb8fed1ab332ed5ec919a1470bf775fdd88774e81daafe11ac1928a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6118/magpie-cli-darwin-amd64"
      sha256 "7902903e5cec9de41ea094e91df2b8647a7b02118019f6508aacd2d4404507ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6118/magpie-cli-linux-arm64"
      sha256 "8ea416afe7918e93a251072b5e5d55cfc09c6806e47062fc8e8ee591db8da829"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6118/magpie-cli-linux-amd64"
      sha256 "42018375400c95e4eef827d76c50a7d3e1224079dc92ebaafb9dad7f5b023b73"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
