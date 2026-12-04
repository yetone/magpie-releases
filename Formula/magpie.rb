class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5567/magpie-cli-darwin-arm64"
      sha256 "e0f9818ddb4d9b1a8b523621297d91534903ceed20df1276a76542421a35747d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5567/magpie-cli-darwin-amd64"
      sha256 "3208e81001b804bb208255e92b3dd0a7bf20e3e04354bed612b115b7841bc981"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5567/magpie-cli-linux-arm64"
      sha256 "f40b3748245b7f309786fea829425d426d30aa7bff0ddd2de91344430284abe7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5567/magpie-cli-linux-amd64"
      sha256 "a990179725fd7af076ba0cabcde08a3522fab48b7700a82f4b14fb37413a7af6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
