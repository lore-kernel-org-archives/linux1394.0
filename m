Subject: Re: vandalism at wiki.linux1394.org
From: Ben Collins <ben.collins@ubuntu.com>
In-Reply-To: <476CFDDE.1000504@s5r6.in-berlin.de>
References: <4743FFD7.3090200@s5r6.in-berlin.de>
	<476CFDDE.1000504@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 09:57:46 -0500
Message-Id: <1198335466.6062.152.camel@cunning>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Stefan. Busy on the holidays, but I'll probably get some time
this evening or tomorrow to look over the information you sent.

On Sat, 2007-12-22 at 13:06 +0100, Stefan Richter wrote:
> Hi Ben,
> 
> we need tighter antispam measures at wiki.linux1394.org.
> 
> The first and foremost problem is that pages with link spam are added on
> an almost hourly basis.  Have a look at
> http://wiki.linux1394.org/RecentChanges for what's going on there.  Most
> of this could probably be prevented if the server would filter by
> expressions stored in the BadContent and LocalBadContent pages.  There
> should be a configuration item somewhere which lets the server reject
> any page edits (and page additions) which match a line in these pages.
> Currently the wiki ignores these pages.
> 
> Furthermore, BadContents should be automatically updated from the master
> moinmoin wiki.  Compare http://wiki.linux1394.org/BadContent?action=info
> with e.g. http://linux-mm.org/BadContent?action=info .
> 
> A secondary problem is that few pages (basically one page) are
> frequently overwritten by a spambot:
> http://wiki.linux1394.org/Links/Specifications?action=info
> This could perhaps be prevented if there was an ACL (user group) to
> which we could add known bad usernames.
> 
> It would also be desirable to generally block usernames which consist
> only of numbers, as is the case with the bot which overwrites
> Links/Specifications.  But I don't know if moinmoin has any options to
> enforce or deny patterns of user names.
> 
> However, before trying any username blacklisting, we should try how well
> the BadContent and LocalBadContent filetring works out.  This might also
> solve the issue on Links/Specifications.
> 
> BTW, there are some additional antispam features planned for moinmoin
> v1.6 (see http://moinmo.in/TextCha) which would be good to have at
> wiki.linux1394.org.  They recently released what they consider their
> last release candidate, so v1.6 should be out soon.
> 
> Thanks,
-- 
Ubuntu   : http://www.ubuntu.com/
Linux1394: http://wiki.linux1394.org/
SwissDisk: http://www.swissdisk.com/




