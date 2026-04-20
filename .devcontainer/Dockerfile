FROM --platform=linux/amd64 ubuntu:25.10

RUN env DEBIAN_FRONTEND=noninteractive apt-get update
RUN env DEBIAN_FRONTEND=noninteractive apt-get upgrade -y
RUN env DEBIAN_FRONTEND=noninteractive apt-get install -y curl build-essential valgrind zsh libpcre3-dev pkg-config
RUN env DEBIAN_FRONTEND=noninteractive apt-get install -y opam
RUN useradd -m ocaml -s /bin/zsh
USER ocaml
RUN opam init -a --disable-sandboxing
RUN opam upgrade -y ocaml
RUN opam install -y camelsnakekebab cmdliner fmt jingoo logs
ENTRYPOINT /bin/zsh
