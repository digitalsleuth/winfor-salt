# Name: TeamSleuth
# Website: https://github.com/digitalsleuth/TeamSleuth
# Description: Parser for Microsoft Teams (new Teams, WebView2, browsers)
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/TeamSleuth/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set downloads = salt['pillar.get']('downloads', 'C:\winfor-downloads') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('teamsleuth') %}

teamsleuth-download-only:
  file.managed:
    - name: '{{ downloads }}\teamsleuth\teamsleuth-{{ version }}.exe'
    - source: https://github.com/digitalsleuth/TeamSleuth/releases/download/v{{ version }}/TeamSleuth.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True
