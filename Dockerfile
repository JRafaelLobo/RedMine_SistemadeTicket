FROM debian:trixie

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    git curl nano build-essential libyaml-dev \
    ruby-full zlib1g-dev default-libmysqlclient-dev \
    nodejs npm \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/redmine

# Copiamos SOLO el código de Redmine
COPY redmine/ /opt/redmine/

# Configuración
COPY config/database.yml config/database.yml
COPY plugins/ plugins/

RUN gem install bundler
RUN bundle install

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
