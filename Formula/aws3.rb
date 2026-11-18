class Aws3 < Formula
  desc 'Fast command compatible with aws s3'
  homepage 'https://github.com/itchyny/aws3'
  version '0.4.0'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.4.0/aws3-v0.4.0-aarch64-apple-darwin.zip'
      sha256 '99fee0219ed4c5cd095c3c89ffb53f599c699c9a228bf8733a09a45c98b0ee61'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.4.0/aws3-v0.4.0-x86_64-apple-darwin.zip'
      sha256 'b1737edb109c6b472fe491184d71a860a7d9a144c24267c283e1b4238fd78db8'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.4.0/aws3-v0.4.0-aarch64-unknown-linux-musl.zip'
      sha256 '8f6a84527317fac3e84704ede94f457d83c87e9208f2410266c15d2549b2194e'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.4.0/aws3-v0.4.0-x86_64-unknown-linux-musl.zip'
      sha256 'd38611728e9022c02a7d556bb5ff3dd2eb31df5fdfae865d4939595c29d03711'
    end
  end

  head do
    url 'https://github.com/itchyny/aws3.git', branch: 'main'
    depends_on 'rust' => :build
  end

  def install
    if build.head?
      system 'cargo', 'install', *std_cargo_args
      generate_completions_from_executable(bin/'aws3', 'completion')
    else
      bin.install 'aws3'
      bash_completion.install 'completions/aws3.bash' => 'aws3'
      zsh_completion.install 'completions/_aws3'
      fish_completion.install 'completions/aws3.fish'
    end
  end

  test do
    system "#{bin}/aws3", '--version'
  end
end
