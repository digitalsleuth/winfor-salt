# Name: jEx
# Website: https://github.com/digitalsleuth/jEx
# Description: JSON Expander for CSV files from Unified Audit Logs
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/jEx/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set version = '1.0.0' %}
{% from 'winfor/_macros/hashes.jinja' import get_hash %}
{% set hash = get_hash('jex') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}

jex-download:
  file.managed:
    - name: '{{ inpath }}\jex\jex.exe'
    - source: https://github.com/digitalsleuth/jEx/releases/download/v{{ version }}/jEx.v{{ version }}.exe
    - source_hash: sha256={{ hash }}
    - makedirs: True

jex-shortcut:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\jEx.lnk'
    - target: '{{ inpath }}\jex\jex.exe'
    - force: True
    - working_dir: '{{ inpath }}\jex\'
    - makedirs: True
    - require:
      - file: jex-download
