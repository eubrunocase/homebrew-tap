class Galileu < Formula
  desc "Proxy de seguranca e governanca para ferramentas de AI"
  homepage "https://github.com/eubrunocase/GalileuCLI"
  license "Apache-2.0"
  version "1.0.1"

  on_macos do
    on_arm do
      url "https://github.com/eubrunocase/GalileuCLI/releases/download/v1.0.1/galileu-darwin-arm64"
      sha256 "dcb02659fafff638078a797f582beaefa3696e1b201de8d4170afe38c4357ae9"
    end

    on_intel do
      url "https://github.com/eubrunocase/GalileuCLI/releases/download/v1.0.1/galileu-darwin-amd64"
      sha256 "aedd0e10fd0a7d5e433ba13491df9ecf7054879ba42146514f484c645fe91eb6"
    end
  end

  on_linux do
    url "https://github.com/eubrunocase/GalileuCLI/releases/download/v1.0.1/galileu-linux-amd64"
    sha256 "1d0aceea974e60b30571e17120a67e793f9041b7af228c1b7acb4c6546c4f9fa"
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "galileu-darwin-arm64" : "galileu-darwin-amd64"
    else
      "galileu-linux-amd64"
    end

    bin.install binary_name => "galileu"
  end

  def caveats
    <<~EOS
      No macOS, a primeira execucao pode solicitar a senha do usuario para confiar no certificado CA local.

      Se o binario for executado sem configuracao adicional, ele cria/usa o arquivo galileu.yml no diretorio atual.
      Para validar a instalacao, rode:

        galileu version
        galileu doctor
    EOS
  end
end