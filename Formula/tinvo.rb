class Tinvo < Formula
  desc "Keyboard-driven terminal digital audio workstation"
  homepage "https://github.com/IACBI/tinvo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.34.0/tinvo-0.34.0-macos-universal.tar.gz"
      sha256 "356b43e5c29a8af98c91cdef02210f1cd72376e5754c2f103d7643e41b1d8ec0"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.34.0/tinvo-0.34.0-macos-universal.tar.gz"
      sha256 "356b43e5c29a8af98c91cdef02210f1cd72376e5754c2f103d7643e41b1d8ec0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IACBI/tinvo/releases/download/v0.34.0/tinvo-0.34.0-linux-arm64.tar.gz"
      sha256 "52f73acc92145f91f1c4aabdc2d77a1a8f457e861755628d69ab28a507cdbb53"
    end
    on_intel do
      url "https://github.com/IACBI/tinvo/releases/download/v0.34.0/tinvo-0.34.0-linux-x86_64.tar.gz"
      sha256 "4ff41d9dcfe329d378d7a8493117fdf9d2ece4d760734dff5de7ce9e1cf90a4c"
    end
  end

  def install
    bin.install "tinvo"
    pkgshare.install "examples"
  end

  def caveats
    on_linux do
      <<~EOS
        TINVO plays through the system's ALSA library, which desktop
        distributions already have. If it is missing, install libasound2
        (libasound2t64 on newer Debian and Ubuntu) or alsa-lib (Fedora, Arch).
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinvo --version")
    system bin/"tinvo", "demo", "demo.tvo"
    system bin/"tinvo", "render", "demo.tvo", "demo.wav", "--loops", "1"
    assert_path_exists testpath/"demo.wav"
  end
end
