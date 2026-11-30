andrewrothstein.rstudio_server
=========
![Build Status](https://github.com/andrewrothstein/ansible-rstudio_server/actions/workflows/build.yml/badge.svg)

Installs [RStudio Server](https://posit.co/products/open-source/rstudio-server/) from the packages Posit publishes.

Upstream publishes `x86_64` packages only: one deb for Debian and Ubuntu, and rpms for the RHEL family.

Requirements
------------

See [meta/main.yml](meta/main.yml)

This role installs RStudio Server only. R itself is not installed; provide it separately
(a distribution package or another role) before starting the service.

Role Variables
--------------

See [defaults/main.yml](defaults/main.yml)

Dependencies
------------

See [meta/main.yml](meta/main.yml)

Example Playbook
----------------

```yml
- hosts: servers
  roles:
    - andrewrothstein.rstudio_server
```

License
-------

MIT

Author Information
------------------

Andrew Rothstein <andrew.rothstein@gmail.com>
