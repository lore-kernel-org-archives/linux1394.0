Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030604192901.GF10102@phunnypharm.org>
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
	<200306031407.31908.fgretief@sun.ac.za> <1054656328.5718.333.camel@stevek>
	<200306040845.29547.fgretief@sun.ac.za> <1054752086.6044.120.camel@stevek> 
	<20030604192901.GF10102@phunnypharm.org>
Message-Id: <1054765692.6044.301.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  4 15:41:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-06-04 at 12:29, Ben Collins wrote:
> > If nobody has any objections, I'll make branch this afternoon (based off
> > 2.4 because that's easier for me to work with) and put these files in
> > there with the name csr1212.[ch].  If someone has a better name
> > suggestion, I am open.
> 
> To make it easier to forward port this, try to keep the changes to the
> rest of the tree minimal. I'll take on keeping a -2.5 branch in sync if
> you want to create it.

Ok, I've created a branch called config-rom-2.4 and added 2 files called
csr1212.c and csr1212.h.  None of the core files have been altered yet. 
csr1212.c is essentially Francois's cfrom.c file with the names
changed.  csr1212.h contains some data structures that I thought of last
night and Francois's cfrom.h file (again with the names changed).

As to changes to the rest of the 1394 code, I expect that eventually,
csr.[ch] and nodemgr.[ch] may get a few changes (hopefully, it'll just
mean simplifying those modules).  ohci1394.c and pcilynx.c will probably
need to be modified as well since they seem to have code that creates a
base config rom.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




