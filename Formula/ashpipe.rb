class Ashpipe < Formula
  desc "Open SSH sessions from local workspace directories"
  homepage "https://github.com/KirisameLonnet/ashpipe"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.1/ashpipe_darwin_arm64.tar.gz"
      sha256 "c7d847b760f957549b35c88a3c20b6200a42db1cbcc3ed7e3831eb8075ff5388"
    else
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.1/ashpipe_darwin_amd64.tar.gz"
      sha256 "e739682435ce4fecf3c92f7242fdf679cf172438eeabeccf7c55333f629f1df4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.1/ashpipe_linux_arm64.tar.gz"
      sha256 "ac717811887775918bbedb6445ae69a7ae11092e6e399387cbf15c90b71d3a0a"
    else
      url "https://github.com/KirisameLonnet/ashpipe/releases/download/v0.3.1/ashpipe_linux_amd64.tar.gz"
      sha256 "b910ab1515140e56efdcdd71cbd226645294193fbc83c6fbf7375cb5b8b911a1"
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
