Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040201193723.GB651@phunnypharm.org>
References: <3F89B84B.9070606@ict.tuwien.ac.at>
	 <1066322810.9964.4431.camel@stevek.sncorp.intranet.com>
	 <20040114141226.GD507@phunnypharm.org>
	 <1074098332.6574.287.camel@stevek.sncorp.intranet.com>
	 <20040114154412.GN507@phunnypharm.org>
	 <1074100987.6574.327.camel@stevek.sncorp.intranet.com>
	 <20040114172907.GA486@phunnypharm.org>
	 <1075062046.17529.16.camel@dell.kberg.us>
	 <20040125215639.GB585@phunnypharm.org>
	 <1075068210.17529.18.camel@dell.kberg.us>
	 <20040201193723.GB651@phunnypharm.org>
Message-Id: <1075737482.3964.29.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 08:00:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-02-01 at 11:37, Ben Collins wrote:
> I've committed things to svn now. Mind taking a look at the problem
> where unit-dirs aren't getting scanned? I traced nodemgr's scan and it
> is only seeing entries for CSR1212_KV_ID_VENDOR, CSR1212_KV_ID_VERSION,
> and CSR1212_KV_ID_DESCRIPTOR in csr1212_for_each_dir_entry().
> 
> Somehow the entries aren't in the list that csr1212 produces.

Strange, I tried an sbp2 drive last night with trunk revision 1118 and
it worked fine.  The sbp2 driver loaded automatically, and I could mount
the drive and peruse through the directories.  There is a problem
fw_attr_td() macro, however, so entries for vendor_name and model_name
don't appear in sysfs.





