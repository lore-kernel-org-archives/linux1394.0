From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030620003513.GO542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek> <20030619025352.GZ542@hopper.phunnypharm.org> <1055997099.1363.110.camel@dell> <20030619122925.GA542@hopper.phunnypharm.org> <1056041774.6045.7118.camel@stevek> <20030619155611.GE542@hopper.phunnypharm.org> <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056070958.9714.7169.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 18:45:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

> The bus_read() callback uses the EUI because the node id isn't passed to
> any part of csr1212 (maybe should consider changing that for parsing).

Also, for parsing, it may be wise to let the caller of the parser pass
an opaque object that gets set in the csr struct, and is passed to all
the callbacks. For example, the nodemgr could pass the *ne pointer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



