FROM apache/nifi-registry:2.6.0

USER root

# Copier backups ou flows si nécessaire
COPY ./backups/ /backups/

# Changer les permissions
RUN chown -R nifi:nifi /opt/nifi-registry/nifi-registry-current

USER nifi
