class Grabchars < Formula
  desc "Get keystrokes directly from user - interactive terminal input for shell scripts"
  homepage "https://github.com/DanielSmith/grabchars"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-apple-darwin.tar.gz"
      sha256 "820f0c67b9d327ace82d28cb6008a9612d539045854dd13a1a5499dae003b36b"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-apple-darwin.tar.gz"
      sha256 "7d10146c554daa514c219ed3b35dff86ee130d1afbc2895b19a90a08a873fb46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e679170e7fbce34d2c31d50e9912a2995fd4ad8aa7d7d609a168d6fe7a1ad755"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7dc3632adc05d1e8b48dba647da2911cbbb839da1c6a342a314d310e5f98b903"
    end
  end

  def install
    bin.install "grabchars"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grabchars --version 2>&1")
  end
end
