From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: nodemgr in linux-2.4 = broken
Message-ID: <20030326185349.A28899@morpheus>
References: <NDBBLGIKBJENLAMOLFHGMEEIBLAB.mknecht@controlnet.com> <1048713396.9511.13.camel@localhost> <"from dan"@dennedy.org> <20030326175631.A28537@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030326175631.A28537@morpheus>; from dmaas@maasdigital.com on Wed, Mar 26, 2003 at 05:56:31PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 15:54:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

* Dan Maas (dmaas@maasdigital.com) wrote:
> I am going to test the bus-reset patch that Jim Radford recently
> posted to see if it helps.

It does help somewhat. I still get crashes with the patch, but they
are less frequent. It looks like Jim's patch narrows the window of a
race condition.

BTW svn.linux1394.org seems to be down right now :(...

Regards,
Dan



