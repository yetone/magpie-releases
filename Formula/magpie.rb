class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6981/magpie-cli-darwin-arm64"
      sha256 "71fabdfd3582a4b843accaba258b8265754722dd380c84e637253703f28ab7cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6981/magpie-cli-darwin-amd64"
      sha256 "61e2efe732a039afa99f292b9431129b9d3ea7b0c553490fbb8299fcbc8eb0ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6981/magpie-cli-linux-arm64"
      sha256 "4f7f3317a88240e07b13218f6b08459414cfa2eff059a6713f2b5caa3da2a48c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6981/magpie-cli-linux-amd64"
      sha256 "b1b6986b0c5a16a1ba17c6a4fb8aa5251128a34c6770dcf79b4ce353659a035a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
