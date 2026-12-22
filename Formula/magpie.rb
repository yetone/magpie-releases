class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7087/magpie-cli-darwin-arm64"
      sha256 "2728543ffd680487b4ae13176be1e22776db8ee105e639512e3c15b3cdfa1966"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7087/magpie-cli-darwin-amd64"
      sha256 "81b478897ac9b8f93d4106d2f440c56236fecb3f296a2361455d47819ac3563d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7087/magpie-cli-linux-arm64"
      sha256 "58d3b21793218ecab790ff14ef60ff0b9cc8e637423e8b8bdace52883ed78427"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7087/magpie-cli-linux-amd64"
      sha256 "c641957f707675ccdf76cc1c3070c6ad285def6beddc12f0752ea851a95f02f2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
