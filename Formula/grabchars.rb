class Grabchars < Formula
  desc "Get keystrokes directly from user - interactive terminal input for shell scripts"
  homepage "https://github.com/DanielSmith/grabchars"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-apple-darwin.tar.gz"
      sha256 "d99092f386fa797751ad60be0bbf04f0cefbaffae35daf12c5b6e04b118c2086"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-apple-darwin.tar.gz"
      sha256 "23fee4e91fb269ce1c1adb34797a8c2fea01a2501d8f7ba5926b3f6a9bfaa434"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "160068be71deaba073dd3232c923094943ac41a4c7114d59acaac382944da278"
    end
    on_arm do
      url "https://github.com/DanielSmith/grabchars/releases/download/v#{version}/grabchars-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1aa5b1a34bbf52a322ce3aabbbfe6287826e7f44c55201c37c5fd70c456a0012"
    end
  end

  def install
    bin.install "grabchars"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grabchars --version 2>&1")
  end
end
