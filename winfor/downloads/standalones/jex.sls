# Name: jEx
# Website: https://github.com/digitalsleuth/jEx
# Description: JSON Expander for CSV files from Unified Audit Logs
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/jEx/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set downloads = salt['pillar.get']('downloads', 'C:\winfor-downloads') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('jex') %}

jex-download-only:
  file.managed:
    - name: '{{ downloads }}\jex\jex-{{ version }}.exe'
    - source: https://github.com/digitalsleuth/jEx/releases/download/v{{ version }}/jEx.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True
