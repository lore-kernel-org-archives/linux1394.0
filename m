From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: [PATCH] allow ieee1394 kernel thread to be killed
Message-Id: <20040426102030.6877d489.rddunlap@osdl.org>
In-Reply-To: <20040426110425.GJ3647@phunnypharm.org>
References: <20040425224944.1178359f.rddunlap@osdl.org>
	<20040426110425.GJ3647@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 10:28:01 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 26 Apr 2004 07:04:25 -0400 Ben Collins wrote:

| On Sun, Apr 25, 2004 at 10:49:44PM -0700, Randy.Dunlap wrote:
| > 
| > 'rmmod ieee1394' hangs in 2.6.6-rc2.
| > Here's one working solution for it.
| 
| Already have this fixed. We can't do the SIGTERM.

so is the patch (only) in the subversion repo?

I didn't use SIGTERM.

--
~Randy
(Again.  Sometimes I think ln -s /usr/src/linux/.config .signature) -- akpm



