Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030227142808.B25222@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>
	 <1046317914.1894.57.camel@kino.dennedy.org>
	 <20030226231219.A23542@morpheus>
	 <1046319887.1894.88.camel@kino.dennedy.org>
	 <20030227142808.B25222@morpheus>
Message-Id: <1046375380.2322.48.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:51:30 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mark Knecht <markknecht@attbi.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 14:28, Dan Maas wrote:

> We should also think about dynamic additions to the ConfigROM -
> e.g. if we're receiving DV or MPEG we should indicate that capability
> in the ConfigROM directory.

Yes, it is important for AV/C target at least. librom1394 CVS is able to
add directory entries and textual leaves at the moment but not remove
them.





