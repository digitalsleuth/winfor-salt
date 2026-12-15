# Name: Active Disk Editor
# Website: https://www.disk-editor.org
# Description: File / Disk Editor and Template Manager
# Category: Acquisition and Analysis
# Author: LSoft Technologies
# License: https://www.lsoft.net/terms/
# Version: 27.0.0
# Notes: 

{% set version = '27.0.0' %}
{% set downloads = salt['pillar.get']('offline', 'C:\winfor-downloads') %}
{% set pkg = 'active-disk-editor-'~ version ~'.exe' %}
{% set downloads = salt['pillar.get']('offline', 'C:\winfor-downloads') %}
{% set exists = salt['file.file_exists'](downloads + '\\active-disk-editor\\' + pkg) %}

{% if exists %}
active-disk-editor-offline:
  cmd.run:
    - name: '{{ pkg }} /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
    - shell: cmd
    - cwd: '{{ downloads }}\active-disk-editor'
{% else %}
{{ pkg }} does not exist - not installing:
  test.nop
{% endif %}
