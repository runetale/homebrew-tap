# typed: false
# frozen_string_literal: true

# Written by runetale/sekisho's release workflow. Do not edit.
class Sekisho < Formula
  desc "Privileged access over the Runetale mesh, with credentials Runetale cannot read"
  homepage "https://runetale.com/"
  version "0.2.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.2/sekisho_0.2.2_darwin_arm64.tar.gz"
      sha256 "2eb77834deb26bec142efa42c226d09845341086ded0954b12b1ec45c62e3864"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.2/sekisho_0.2.2_darwin_amd64.tar.gz"
      sha256 "2ad31f4ff71f14a8cb59b1cfa43eb813b818b2344bfe66bc30c77986853b6338"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.2/sekisho_0.2.2_linux_arm64.tar.gz"
      sha256 "ce8295083a9cf8013c3fc4dfcd976e5ddb089339a58ee02d662fc73947fb4938"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runetale/sekisho-releases/releases/download/v0.2.2/sekisho_0.2.2_linux_amd64.tar.gz"
      sha256 "9979211402a856d8bd01ac8d74b47cd0a2fa50d13f7b23655cf41f88361adb96"
    end
  end

  def install
    bin.install "sekisho", "sekishod"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sekisho version")
  end
end
