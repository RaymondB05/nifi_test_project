FROM apache/nifi:2.6.0

USER root

# Copier configuration si nécessaire
COPY ./conf/ /opt/nifi/nifi-current/conf/

# Changer les permissions
RUN chown -R nifi:nifi /opt/nifi/nifi-current

USER nifi
