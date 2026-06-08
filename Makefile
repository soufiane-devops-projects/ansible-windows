vm-up:
	vagrant up

vm-destroy:
	vagrant destroy -f

ping:
	ansible windows -i inventory.ini -m win_ping

deploy:
	ansible-playbook -i inventory.ini playbook.yml
