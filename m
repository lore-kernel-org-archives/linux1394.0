Subject: Re: [SVN-Commits] rev 1174 - trunk
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040229032252.GB11537@phunnypharm.org>
References: <E1AxGve-00063N-5C@bristol.phunnypharm.org>
	 <20040229032252.GB11537@phunnypharm.org>
Message-Id: <1078027116.16817.158.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 20:17:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux 1394 Devel <linux1394-devel@lists.sf.net>

On Sat, 2004-02-28 at 19:22, Ben Collins wrote:
> On Sat, Feb 28, 2004 at 09:43:42PM -0500, SVN User wrote:
> > Author: kberg
> > Date: 2004-02-28 21:43:39 -0500 (Sat, 28 Feb 2004)
> > New Revision: 1174
> > 
> > Modified:
> >    trunk/csr1212.c
> > Log:
> > Fixed a problem parsing directories with null entries.
> 
> So I assume this fixes the problem that people were seeing?

It fixes one reported problem.  The hard drive had a unit directory with
15 entries and the last 3 were 0x0.  Before, the csr1212 code would
return a fail code from csr1212_parse_keyval() for the unit directory,
which would prevent it from being attached to the parsed keyval tree. 
Now entries that are 0x0 are simply ignored.

-- 
Steve Kinneberg


