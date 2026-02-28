class Grabchars < Formula
  desc "Get keystrokes directly from user - interactive terminal input for shell scripts"
  homepage "https://github.com/DanielSmith/grabchars"
  version "2.0.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-apple-darwin.tar.gz"
      sha256 "a060181862e41545db932075d262b2dfbacd6d081bb7f790295bfc8e1d7b2479"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-apple-darwin.tar.gz"
      sha256 "b423c4bdf42906c83c9a333a2eea9711eda4be753c1f309304e1f18e87b54119"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8be33210502654d1709f1165643505316772fc78e5235b388bfe38246b32f977"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "659e4f75e3d0427869f6293359ed172d0ec4832e0323ef222ac33c421f0f6826"
    end
  end

  def install
    bin.install "grabchars"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grabchars --version 2>&1")
  end
end
