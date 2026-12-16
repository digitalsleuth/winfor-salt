# Name: TeamSleuth
# Website: https://github.com/digitalsleuth/TeamSleuth
# Description: Parser for Microsoft Teams (new Teams, WebView2, browsers)
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/TeamSleuth/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('teamsleuth') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}

teamsleuth-download:
  file.managed:
    - name: '{{ inpath }}\teamsleuth\teamsleuth.exe'
    - source: https://github.com/digitalsleuth/TeamSleuth/releases/download/v{{ version }}/TeamSleuth.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True

teamsleuth-shortcut:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\TeamSleuth.lnk'
    - target: '{{ inpath }}\teamsleuth\teamsleuth.exe'
    - force: True
    - working_dir: '{{ inpath }}\teamsleuth\'
    - makedirs: True
    - require:
      - file: teamsleuth-download
