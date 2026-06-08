vagrant cloud search windows-server

# Ansible Windows Setup Checklist (macOS M1 / M2)

Guide rapide pour configurer **Ansible avec gestion de machines Windows** sur macOS (Apple Silicon) en utilisant **pyenv**, **virtualenv** et **WinRM**.

---

# 1. Prérequis

Installer les dépendances nécessaires :

```bash
brew install pyenv pyenv-virtualenv

# Ajouter pyenv au shell (~/.zshrc) :

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"

eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# Recharger la configuration :

source ~/.zshrc

# 2. Installer Python pour Ansible

# Installer une version compatible :

pyenv install 3.11.9

# Créer un environnement virtuel :

pyenv virtualenv 3.11.9 ansible311

# Activer l'environnement :

pyenv activate ansible311

# 3. Installer Ansible et WinRM

# Installer les dépendances nécessaires :

pip install ansible pywinrm requests requests-ntlm

# Vérifier :

python -c "import winrm"

# 4. Vérifier la version utilisée

# S'assurer que Ansible utilise le bon Python :

ansible --version

# Résultat attendu :

python version = ~/.pyenv/versions/ansible311/bin/python

# Vérifier également :

which ansible

# Doit pointer vers :

~/.pyenv/versions/ansible311/bin/ansible

# 5. Configuration inventory Windows

# Créer inventory.ini :
```
```ìni
[windows]
win ansible_host=127.0.0.1

[windows:vars]
ansible_user=vagrant
ansible_password=vagrant
ansible_port=5985
ansible_connection=winrm
ansible_winrm_transport=basic
ansible_winrm_server_cert_validation=ignore
```
```bash
# 6. Tester la connexion

# Tester la communication WinRM :

ansible windows -i inventory.ini -m win_ping

# Résultat attendu :

win | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
# 7. Vérifier la configuration WinRM de la VM

# Avec Vagrant :

vagrant winrm-config

# Tester l'accès :

vagrant winrm -c "hostname"
# 8. Commandes utiles
# Désactiver le virtualenv
pyenv deactivate
# Lister les versions Python
pyenv versions
# Lister les virtualenv
pyenv virtualenvs
# 9. Problèmes fréquents
# Erreur
# winrm or requests is not installed

# Solution :

pip install pywinrm requests
# Erreur
# A worker was found in a dead state

# Cause fréquente :

# Python incompatible

# conflit entre plusieurs installations d'Ansible

# Solution :

# utiliser Ansible dans un virtualenv

# éviter l'installation via Homebrew

# 10. Bonnes pratiques

# Toujours utiliser pyenv + virtualenv

# Éviter d'utiliser Python système macOS

# Installer Ansible dans l'environnement virtuel

# Vérifier régulièrement :

ansible --version
# Structure recommandée du projet
ansible/
│
├─ inventory.ini
├─ playbook.yml
├─ roles/
│
└─ files/
#Test rapide complet
pyenv activate ansible311
ansible windows -i inventory.ini -m win_ping
#Résultat attendu
win | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
```