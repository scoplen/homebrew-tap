# SPDX-License-Identifier: Apache-2.0
class Sssh < Formula
  desc "Use your Scoplen SSH workspace from a terminal"
  homepage "https://github.com/scoplen/sssh"
  version "0.1.1"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/scoplen/sssh/releases/download/v#{version}/sssh-v#{version}-darwin-arm64.tar.gz"
    sha256 "d944bbc184b2eaabd328feb4e4d2d744846ec10322a774c5db831a90cb68f891"
  end

  on_intel do
    url "https://github.com/scoplen/sssh/releases/download/v#{version}/sssh-v#{version}-darwin-amd64.tar.gz"
    sha256 "afbc802ec93dfbeed46f10cc2a252ed5ded2fd76a495b70bf2f07c580132bda6"
  end

  def install
    bin.install "sssh"
    doc.install "README.md"
  end

  test do
    ENV["SPL_DATA_DIR"] = testpath.to_s
    assert_equal "sssh #{version}", shell_output("#{bin}/sssh --version").strip
    assert_match "inventory_hosts", shell_output("#{bin}/sssh workspace list")
  end
end
