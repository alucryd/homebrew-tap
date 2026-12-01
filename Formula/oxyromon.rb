class Oxyromon < Formula
  desc "Rusty ROM OrgaNizer"
  homepage "https://github.com/alucryd/oxyromon"
  version "0.26.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/alucryd/oxyromon/releases/download/0.26.0/oxyromon.aarch64-apple-darwin.tar.xz"
      sha256 "1e5dc0184cb6e02348d88ec347bc98c8569a94e86486fb1fc98d50456d372b7e"
    end
    on_intel do
      url "https://github.com/alucryd/oxyromon/releases/download/0.26.0/oxyromon.x86_64-apple-darwin.tar.xz"
      sha256 "bf41d7275d4b91493af705cbe8ceab3956a0ee753792bea2f1fc0ff4894b7590"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alucryd/oxyromon/releases/download/0.26.0/oxyromon.aarch64-linux-musl.tar.xz"
      sha256 "9b6818db0b943dd2f998453df5e15dd1c52013592038ea84670d1c8be756a302"
    end
    on_intel do
      url "https://github.com/alucryd/oxyromon/releases/download/0.26.0/oxyromon.x86_64-linux-musl.tar.xz"
      sha256 "68ea944dd331ae87d20fb676835fb007b99c2e320775dc1d747b95435263364a"
    end
  end

  def install
    bin.install "oxyromon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxyromon --version")
  end
end
