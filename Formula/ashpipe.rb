class Ashpipe < Formula
  desc "Open SSH sessions from local workspace directories"
  homepage "https://github.com/KirisameLonnet/ashpipe"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.2/ashpipe_darwin_arm64.tar.gz"
      sha256 "64dbbc380749c264c67ee54770f0d70e06a259186c9b312449713ea198ccab8f"
    else
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.2/ashpipe_darwin_amd64.tar.gz"
      sha256 "56a8980c067e53c463192791d6b3aea1ee27e548566c01db9f30020ab3dcc75e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.2/ashpipe_linux_arm64.tar.gz"
      sha256 "0239fc60b048e746cf4873b77f92a56719b564d0d318d4a797f461dd451a4f92"
    else
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.2/ashpipe_linux_amd64.tar.gz"
      sha256 "71c668733246d9e636bb381307b6c7d202a76a9bd4e0b51ddd45d62142e6ffd8"
    end
  end

  def install
    bin.install "ashpipe"
  end

  def caveats
    <<~EOS
      For SSHFS portal mounting on macOS, install macFUSE separately, then:
        brew install sshfs
    EOS
  end

  test do
    assert_match "ashpipe version #{version}", shell_output("#{bin}/ashpipe --version")
  end
end
