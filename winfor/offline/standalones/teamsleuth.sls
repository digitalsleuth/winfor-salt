# Name: TeamSleuth
# Website: https://github.com/digitalsleuth/TeamSleuth
# Description: Parser for Microsoft Teams (new Teams, WebView2, browsers)
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/TeamSleuth/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

# renovate: datasource=github-releases depName=digitalsleuth/TeamSleuth
{% set version = '1.0.0' %}
{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set downloads = salt['pillar.get']('offline', 'C:\winfor-downloads') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}
{% set pkg = 'teamsleuth-'~ version ~'.exe' %}
{% set exists = salt['file.file_exists'](downloads + '\\teamsleuth\\' + pkg) %}

{% if exists %}

teamsleuth-offline:
  file.managed:
    - name: '{{ inpath }}\teamsleuth\teamsleuth.exe'
    - source: '{{ downloads }}\teamsleuth\{{ pkg }}'
    - skip_verify: True
    - makedirs: True
    - force: True

teamsleuth-shortcut-offline:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\TeamSleuth.lnk'
    - target: '{{ inpath }}\teamsleuth\teamsleuth.exe'
    - force: True
    - working_dir: '{{ inpath }}\teamsleuth\'
    - makedirs: True
    - require:
      - file: teamsleuth-offline

{% else %}
{{ pkg }} does not exist - not installing:
  test.nop
{% endif %}
