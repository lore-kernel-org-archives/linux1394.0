From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 config rom update patches - take 2
Message-ID: <20040201193723.GB651@phunnypharm.org>
References: <3F89B84B.9070606@ict.tuwien.ac.at> <1066322810.9964.4431.camel@stevek.sncorp.intranet.com> <20040114141226.GD507@phunnypharm.org> <1074098332.6574.287.camel@stevek.sncorp.intranet.com> <20040114154412.GN507@phunnypharm.org> <1074100987.6574.327.camel@stevek.sncorp.intranet.com> <20040114172907.GA486@phunnypharm.org> <1075062046.17529.16.camel@dell.kberg.us> <20040125215639.GB585@phunnypharm.org> <1075068210.17529.18.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1075068210.17529.18.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 11:46:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I've committed things to svn now. Mind taking a look at the problem
where unit-dirs aren't getting scanned? I traced nodemgr's scan and it
is only seeing entries for CSR1212_KV_ID_VENDOR, CSR1212_KV_ID_VERSION,
and CSR1212_KV_ID_DESCRIPTOR in csr1212_for_each_dir_entry().

Somehow the entries aren't in the list that csr1212 produces.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



