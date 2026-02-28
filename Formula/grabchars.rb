class Grabchars < Formula
  desc "Get keystrokes directly from user - interactive terminal input for shell scripts"
  homepage "https://github.com/DanielSmith/grabchars"
  url "https://github.com/DanielSmith/grabchars/archive/refs/tags/v2.0.1.tar.gz"
  sha256 "c4717b938be29e986cceaef07b466828901d1f062d416227eb72e6077f0381a8"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grabchars --version")
  end
end
