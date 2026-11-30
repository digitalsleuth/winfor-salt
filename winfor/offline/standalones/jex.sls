# Name: jEx
# Website: https://github.com/digitalsleuth/jEx
# Description: JSON Expander for CSV files from Unified Audit Logs
# Category: Windows Analysis
# Author: Corey Forman
# License: MIT License (https://github.com/digitalsleuth/jEx/blob/main/LICENSE)
# Version: 1.0.0
# Notes:

# renovate: datasource=github-releases depName=digitalsleuth/jEx
{% set version = '1.0.0' %}
{% set inpath = salt['pillar.get']('inpath', 'C:\standalone') %}
{% set downloads = salt['pillar.get']('offline', 'C:\winfor-downloads') %}
{% set PROGRAMDATA = salt['environ.get']('PROGRAMDATA') %}
{% set pkg = 'jex-'~ version ~'.exe' %}
{% set exists = salt['file.file_exists'](downloads + '\\jex\\' + pkg) %}

{% if exists %}

jex-offline:
  file.managed:
    - name: '{{ inpath }}\jex\jex.exe'
    - source: '{{ downloads }}\jex\{{ pkg }}'
    - skip_verify: True
    - makedirs: True
    - force: True

jex-shortcut-offline:
  file.shortcut:
    - name: '{{ PROGRAMDATA }}\Microsoft\Windows\Start Menu\Programs\jEx.lnk'
    - target: '{{ inpath }}\jex\jex.exe'
    - force: True
    - working_dir: '{{ inpath }}\jex\'
    - makedirs: True
    - require:
      - file: jex-offline

{% else %}
{{ pkg }} does not exist - not installing:
  test.nop
{% endif %}
