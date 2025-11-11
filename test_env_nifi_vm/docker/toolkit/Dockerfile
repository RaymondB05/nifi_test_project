FROM apache/nifi-toolkit:2.6.0

USER root

# Copier scripts utilitaires
COPY ./scripts/ /scripts

# Changer permissions
RUN chown -R nifi:nifi /scripts

USER nifi
