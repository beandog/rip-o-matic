all:
	gcc -o dvd_bounce dvd_bounce.c

install:
	for x in bluray_encode_script confcat drip dvd_bounce dvd_encode_script ffjson genwatch lsencodes lshb lsservices lsports lssync lsinstalled lsudev mount_d mount_e tout volname fixperms; do doas ln -sf `realpath $$x` /usr/local/bin/; done
	# doas cp 70-persistent-cd.rules /usr/lib/udev/rules.d
