class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7532/magpie-cli-darwin-arm64"
      sha256 "ea7f69b40f1bb8df35bdc5b6f46f471af4263617659844a07450f1151ef7fa94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7532/magpie-cli-darwin-amd64"
      sha256 "b7a082a9dcd6e077c1b08c702dee9f24901abbcd23a6bbc33dea0fccc6de4ca8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7532/magpie-cli-linux-arm64"
      sha256 "6250ad33cb81178703510355b3ac2f4794da144a3dd5e303627e628f941ffc50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7532/magpie-cli-linux-amd64"
      sha256 "43ea1ca0ab9b02e291b47aa0038781d4178a7c5d15367c38feb585ab7c6e587c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
