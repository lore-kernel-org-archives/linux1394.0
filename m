From: Andre Eisenbach <andre@eisenbach.com>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <200406211659.24495.andre@eisenbach.com> <20040621230451.GA29103@phunnypharm.org>
In-Reply-To: <20040621230451.GA29103@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200406211702.14960.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 17:04:08 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

Am Montag 21 Juni 2004 16:04 schrieb Ben Collins:
> I'm pretty sure this is an issue in ieee1394, but for the sake of
> argument, can you try 2.6.3, but replace drivers/ieee1394 with the one
> from 2.6.4? The ieee1394 changes between 2.6.3 and 2.6.4 are fairly
> large, so if you could test like 2.6.3-test1... aswell, that would also
> be helpful.

I remopiled 2.6.3 with the drivers/ieee1394 directory from 2.6.4 but I get:
FATAL: Error inserting sbp2 
(/lib/modules/2.6.3/kernel/drivers/ieee1394/sbp2.ko): Invalid module format
when I try to insert the sbp2 module.

Where can I find 2.6.3-test1?

Thanks,
  Andre



