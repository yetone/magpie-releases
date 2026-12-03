class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5555/magpie-cli-darwin-arm64"
      sha256 "9160cc6d1a11a6d8e0ca7a320d0f54f5387e4db02ade04c43f3815b1a8ed145a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5555/magpie-cli-darwin-amd64"
      sha256 "aec8be83e0f557556829bb8aacbf78f1bc423ea6145c5dee7ed14178ce66e416"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5555/magpie-cli-linux-arm64"
      sha256 "d3be60ccf9fe09d70862d8dc5a1d447f6191f9073887fd479780666fb64866d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5555/magpie-cli-linux-amd64"
      sha256 "e9c9eaed58adfda66c059f104082bb5024e6d3e1aee7148dcabd7f84f9d4f937"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
