# aws-ddns

A basic AWS DDNS client in bash, with a systemd `@.service` file, and a basic
installation script.

---

## Prerequisites

- System tools required are `bash`, `curl`, `dig`;
- Also, `aws-cli` installed and configured, either for root or a user.

## Installation

- Clone the repo first, of course.

	```bash
	git clone https://github.com/justinnamilee/aws-ddns.git && cd aws-ddns
	```

### The Install Script

This install script assumes that `aws-cli` is configured on the `root` account
of your system.  It installs the bash script in `/usr/local/sbin`, and the service
in `/etc/systemd/system`.  It looks for configurations in `/etc/default`.

- Create at least one config,

	```bash
	cp aws-ddns@example aws-ddns@sys2use1
	vim aws-ddns@sys2use1
	```

- Then run the helper script,

	```bash
	make install  # or: bash bin/install.bash
	```

- Done!

### Manually

If you'd like this installed and running as a specific user, or with specific
paths (or whatever), then you can use the steps below as a starting point.

- Copy the script to some executable path for your user (or system),

	```bash
	mkdir -p ~/.local/bin  # or: whichever path
	cp sbin/aws-ddns ~/.local/bin
	chmod +x ~/.local/bin/aws-ddns
	```

- Copy a config to a secure folder,

	```bash
	mkdir -p ~/.config/aws-ddns # or: whichever path
	vim ~/.config/aws-ddns/aws-ddns@user2use1
	chmod 600 ~/.config/aws-ddns/aws-ddns@user2use1
	```

- Copy the service to an acceptable systemd folder,

	```bash
	mkdir -p ~/.config/systemd/user
	cp service aws-ddns@.service ~/.config/systemd/user

	# IMPORTANT: Adjust the 'config=', and 'ExecStart' to match your path choices;
	# if installing as a user, then 'WantedBy' should be "default.target" as well.
	vim ~/.config/systemd/user/aws-ddns@.service
	```

- Start the service,

	```bash
	systemctl --user daemon-reload
	systemctl --user enable --now aws-ddns@user2use1

	# IMPORTANT: If running as a user and you want it to start with the system then enable
	# linger for the user, otherwise it will only run reliably when that user is logged in.
	sudo loginctl enable-linger "$USER"  # or: a specific user
	```

- Done!
