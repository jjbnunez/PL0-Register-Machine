FROM alpine:latest

# Set locale so Unicode characters render correctly in locale-aware tools (e.g. tmux)
ENV LANG=C.UTF-8

# Set up lua user
#ARG UID=1000
#ARG GID=1000
#RUN addgroup -g ${GID} lua \
#	&& adduser -u ${UID} -G lua -s /bin/bash -D lua

RUN addgroup -g 1000 lua \
	&& adduser -u 1000 -G lua -s /bin/bash -D lua

RUN apk add --no-cache \
	# Provides entrypoint utility
	su-exec \
	# Provides shell
	bash \
	# Provides build deps for text editor
    # LINK: https://neovim.io/doc/build/#build-prerequisites
	linux-headers build-base cmake coreutils curl gettext-tiny-dev git \
	# Provides Lua interpreter
	lua5.5 \
	# Provides Lua language server
	lua-language-server \
	# Provides fzf command
	fzf \
	# Provides grep command
	grep \
	# Provides ripgrep command
	ripgrep \
	# Provides find command
	findutils \
	# Provides tree-sitter command
	tree-sitter-cli

WORKDIR /src

RUN git clone https://github.com/neovim/neovim \
    && cd neovim \
    && git checkout stable \
    && make CMAKE_BUILD_TYPE=RelWithDebInfo \
    && make install

# Set up entrypoint for mounted volume file permissions
COPY .container/container-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/container-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/container-entrypoint.sh"]

WORKDIR /workspace

CMD ["sleep", "infinity"]
