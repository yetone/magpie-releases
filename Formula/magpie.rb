class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7036/magpie-cli-darwin-arm64"
      sha256 "5a96512f6958b11031e7846344bcf86f3a31dbc582b55c2f11dabb601b8dfcf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7036/magpie-cli-darwin-amd64"
      sha256 "da0ebf56e835353943f2e786313aca89f6237d0ca3f02105b0b4b00fab61419a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7036/magpie-cli-linux-arm64"
      sha256 "8d1fc55ca48fa6ace31b1b2b5cfc85e79c53f3d0e03727b0436bfe06cb0594a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7036/magpie-cli-linux-amd64"
      sha256 "863b1fd30dd423e509409db954a10178feece9a1378bae6eaf7b703f091c4f97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
