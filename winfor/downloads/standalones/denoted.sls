# Name: Denoted
# Website: https://github.com/digitalsleuth/denoted
# Description: Windows 11 Notepad parser
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/denoted/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set downloads = salt['pillar.get']('downloads', 'C:\winfor-downloads') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('denoted') %}

denoted-download-only:
  file.managed:
    - name: '{{ downloads }}\denoted\denoted-{{ version }}.exe'
    - source: https://github.com/digitalsleuth/denoted/releases/download/v{{ version }}/Denoted.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True
