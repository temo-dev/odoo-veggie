FROM odoo:18.0

# Cho phép pip cài gói vào Python hệ thống (PEP 668)
ENV PIP_BREAK_SYSTEM_PACKAGES=1

USER root
RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

ENV ADDONS_DIR=/mnt/extra-addons
RUN mkdir -p ${ADDONS_DIR} && chown -R odoo:odoo ${ADDONS_DIR}

# Cài deps cho addons (requirements.txt có thể để trống)
COPY requirements.txt /tmp/requirements.txt
RUN if [ -s /tmp/requirements.txt ]; then \
    pip3 install --no-cache-dir -r /tmp/requirements.txt; \
    else \
    echo "No extra Python requirements"; \
    fi

# Copy addons + config + entrypoint
COPY addons/ ${ADDONS_DIR}/
COPY config/odoo.conf /etc/odoo/odoo.conf
COPY docker/entrypoint.sh /entrypoint.sh

RUN chown -R odoo:odoo ${ADDONS_DIR} /etc/odoo/odoo.conf /entrypoint.sh \
    && chmod +x /entrypoint.sh

EXPOSE 8069 8072
USER odoo

ENTRYPOINT ["/entrypoint.sh"]
CMD ["odoo", "-c", "/etc/odoo/odoo.conf"]
