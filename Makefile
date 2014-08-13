define REFRESH_LINKS

BEGIN {
	ignore = 0
}

/Getting Started/ {
	ignore = 1
}

!ignore

/Frequently Asked Questions/ {
	ignore = 0
	system("sed 1d _Sidebar.md")
}

endef

export REFRESH_LINKS

Home.md: _Sidebar.md
	cat $@ | awk "$$REFRESH_LINKS" > $@.new
	mv $@.new $@
