Date: Fri, 26 Jan 2007 10:29:08 -0500
From: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@localhost.localdomain>
Subject: [PATCH 0/10] New patch series
Message-ID: <20070126152908.GA2677@dinky.bitplanet.net>
Mime-Version: 1.0
Sender: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@dinky.bitplanet.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi,

Here's a new patch series.  I went through the old patches and tidied
them up a bit - I moved the typo fixes and similar into the patch
introducing the typo and folded Stefans 3 patches (compress table,
extra braces and set bib_bmc) into the series.  I added code to detect
what kind of topology we're looking at (a/b/mixed) and only do gap
count optimization if we're in an a-only topology.

I ended up just changing the send phy config code to

	q = phy_identifier(PHY_PACKET_CONFIG) |
		phy_config_root_id(node_id) |
		phy_config_gap_count(gap_count);

since now the BM code always set both root node and gap count.  We
don't ever want to do a bus reset where we don't set both first, since
we might end up with a wrong gap count or a wrong root and will just
have to do another reset then.  Hopefully I haven't introduced more
phy_id/node_id confusion.  The patches are on the 'for-stefan' branch
in the git://people.freedeskop.org/~krh/linux-2.6.git repo.

Kristian



