# Name: Denoted
# Website: https://github.com/digitalsleuth/denoted
# Description: Windows 11 Notepad parser
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/denoted/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('denoted') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}

denoted-download:
  file.managed:
    - name: '{{ inpath }}\denoted\denoted.exe'
    - source: https://github.com/digitalsleuth/denoted/releases/download/v{{ version }}/Denoted.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True

denoted-shortcut:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\Denoted.lnk'
    - target: '{{ inpath }}\denoted\denoted.exe'
    - force: True
    - working_dir: '{{ inpath }}\denoted\'
    - makedirs: True
    - require:
      - file: denoted-download
