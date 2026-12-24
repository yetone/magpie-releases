class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7318/magpie-cli-darwin-arm64"
      sha256 "e7993f84214a724438f6c6dc61408bd9bc2a3db999cc70b54228072a2f815f93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7318/magpie-cli-darwin-amd64"
      sha256 "18d4c65a918a1218095cc926a82751e2e4764d4efe012cf9d14d546bdc1e1888"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7318/magpie-cli-linux-arm64"
      sha256 "f768152788ec29562ccc8242aa45a4fb645fe8ba268486ebe7c92bbbfd01ab54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7318/magpie-cli-linux-amd64"
      sha256 "70964ac440c822df3e8a936d5f57ee93b8ef585efbf96468d79079a5b76b6459"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
