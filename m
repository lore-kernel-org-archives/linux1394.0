Subject: Re: csr1212 status
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030620003513.GO542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	 <1055961041.6044.7069.camel@stevek>
	 <20030619025352.GZ542@hopper.phunnypharm.org>
	 <1055997099.1363.110.camel@dell>
	 <20030619122925.GA542@hopper.phunnypharm.org>
	 <1056041774.6045.7118.camel@stevek>
	 <20030619155611.GE542@hopper.phunnypharm.org>
	 <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	 <20030620003513.GO542@hopper.phunnypharm.org>
Message-Id: <1056076964.1363.177.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 19:52:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-19 at 17:35, Ben Collins wrote:
> > The bus_read() callback uses the EUI because the node id isn't passed to
> > any part of csr1212 (maybe should consider changing that for parsing).
> 
> Also, for parsing, it may be wise to let the caller of the parser pass
> an opaque object that gets set in the csr struct, and is passed to all
> the callbacks. For example, the nodemgr could pass the *ne pointer.

I was kind of thinking of the same thing.  Maybe add something along the
lines of "void *bus_private" to struct csr1212_csr.  It could be used
for the local Config ROM as well as the parsed remote Config ROMs. Or
were you suggesting an opaque object in struct csr1212_keyval?





