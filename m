Message-ID: <009001c2cbf1$9fe46ee0$f688d8c0@shawn>
From: "Shawn Ramsey" <shawn@cpl.net>
References: <20030204012821.GA9396@ca-server1.us.oracle.com>
Subject: can't compile newest drivers
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 18:12:10 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

If I update the ieee1394 drivers (svn or download a tarball from the
website), I am getting this :

make[4]: Leaving directory `/usr/src/linux-2.4.19/drivers/ide'
make -C ieee1394 fastdep
make[4]: Entering directory `/usr/src/linux-2.4.19/drivers/ieee1394'
make[4]: *** No rule to make target `fastdep'.  Stop.
make[4]: Leaving directory `/usr/src/linux-2.4.19/drivers/ieee1394'
make[3]: *** [_sfdep_ieee1394] Error 2
make[3]: Leaving directory `/usr/src/linux-2.4.19/drivers'
make[2]: *** [fastdep] Error 2
make[2]: Leaving directory `/usr/src/linux-2.4.19/drivers'
make[1]: *** [_sfdep_drivers] Error 2
make[1]: Leaving directory `/usr/src/linux-2.4.19'
make: *** [dep-files] Error 2
[root@news linux-2.4.19]# cd /usr/src/linux-2.4.19/drivers/ieee1394


If I go back to the standard drivers (ones from the kernel release) they
compile fine.. I've never had this problem before, i've always just updated
the drivers, and do a make dep && make modules and it compiles fine. Is
there something else I need to do? This is for kernel 2.4.19. Any idea?

Thanks.








