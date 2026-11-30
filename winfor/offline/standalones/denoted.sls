# Name: Denoted
# Website: https://github.com/digitalsleuth/denoted
# Description: Windows 11 Notepad parser
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/denoted/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

# renovate: datasource=github-releases depName=digitalsleuth/Denoted
{% set version = '1.0.0' %}
{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set downloads = salt['pillar.get']('offline', 'C:\winfor-downloads') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}
{% set pkg = 'denoted-'~ version ~'.exe' %}
{% set exists = salt['file.file_exists'](downloads + '\\denoted\\' + pkg) %}

{% if exists %}

denoted-offline:
  file.managed:
    - name: '{{ inpath }}\denoted\denoted.exe'
    - source: '{{ downloads }}\denoted\{{ pkg }}'
    - skip_verify: True
    - makedirs: True
    - force: True

denoted-shortcut-offline:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\Denoted.lnk'
    - target: '{{ inpath }}\denoted\denoted.exe'
    - force: True
    - working_dir: '{{ inpath }}\denoted\'
    - makedirs: True
    - require:
      - file: denoted-offline

{% else %}
{{ pkg }} does not exist - not installing:
  test.nop
{% endif %}
