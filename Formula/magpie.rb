class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5658/magpie-cli-darwin-arm64"
      sha256 "97adcdd2b7b4aae5b7abe9297916325ddc991f788b5cdbf63942891369b402d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5658/magpie-cli-darwin-amd64"
      sha256 "2ebda8cfe7224152e822292f969c4a3f75f36cb7dff040e77304319fb46e50ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5658/magpie-cli-linux-arm64"
      sha256 "14ead4a452c1b49a19b3a05ec8ed0ebdd28dba2db4c50f4f854fd975cea28aba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5658/magpie-cli-linux-amd64"
      sha256 "d01246ba6cccb135f8f2b95697c52e3710e0bc29b06fbbe192c71258b04f8f3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
